# Runbook — extend an LVM logical volume with an XFS filesystem

The procedure executed in this lab, with checks added. Device and mount names are from this VM; substitute your own after verifying them.

## Prerequisites

- Root or sudo access.
- An XFS filesystem on an LV, currently mounted (`xfs_growfs` operates on a mounted filesystem).
- Free capacity in the VG, or a new disk to add.
- A current backup of important data. Growing is low risk, but it is not guaranteed.

## 1. Verify devices and state

```bash
lsblk -f
findmnt /mnt/lvm-training          # confirm target and fstype=xfs
sudo vgs                           # VFree must cover the increase
sudo lvs
df -hT /mnt/lvm-training
```

Stop if the mount point is not the expected LV, or the filesystem is not XFS.

If the VG lacks free space, add a disk. **`pvcreate` destroys existing data on the device.** An empty `FSTYPE` field in `lsblk -f` does **not** prove a disk is unused: it can hold a partition table, raw data, a database, or signatures that `lsblk` does not display. Run these read-only checks first:

```bash
lsblk -f /dev/vdX                  # no partitions, mountpoints or holders
sudo wipefs -n /dev/vdX            # -n = dry run: lists signatures, erases nothing
sudo pvs                           # device must not already be a PV
sudo blkid /dev/vdX                # no filesystem or LVM signature
```

Then confirm the device is the one you intend (size and serial or hypervisor disk assignment) and that it is not used by anything else. If any check shows existing data or signatures, stop and investigate. Only then:

```bash
sudo pvcreate /dev/vdX
sudo vgextend vg_training /dev/vdX
```

## 2. Execute

```bash
sudo lvextend -L 18G /dev/vg_training/lv_data    # or -L +3G
sudo lvs                                         # LV shows the new size
df -hT /mnt/lvm-training                         # unchanged: expected
sudo xfs_growfs /mnt/lvm-training
```

## 3. Validate

```bash
sudo vgs                           # VFree reduced by the increase
sudo lvs                           # LV at target size
df -hT /mnt/lvm-training           # filesystem at target size
```

Success: LV size and `df` size agree (in this lab, 18.00g and 18G).

## 4. Failure handling

| Symptom | Action |
| --- | --- |
| `lvextend` reports insufficient free extents | Nothing was changed. Add a PV (step 1) or choose a smaller size. |
| `xfs_growfs` errors or is not a valid mount point | Check `findmnt`; pass the mount point, not the device. Do not retry blindly. |
| `df` unchanged after `lvextend` | Expected until `xfs_growfs` runs. |
| Unexpected errors in `dmesg` or `journalctl` | Stop, keep the evidence, restore from backup if data is affected. |

Details in [troubleshooting.md](troubleshooting.md).

## 5. Safety considerations

- **XFS cannot shrink.** Do not use `lvreduce` as a rollback; it corrupts or destroys XFS data. A reduction means backing up, creating a smaller LV, and restoring.
- `pvcreate` and `mkfs.xfs` destroy existing data. Never run them on a device you have not verified.
- Extend by a deliberate amount; the change is effectively one-way.
- Reboot persistence after a resize was not tested in this lab. `/etc/fstab` entries refer to the LV, so they are not expected to change, but confirm with `sudo findmnt --verify` if you need that assurance.
