# Troubleshooting

**Scope:** Section 3 was observed in this lab. All other sections are **theoretical scenarios** based on standard LVM/XFS behaviour; they were not reproduced here.

## 1. Filesystem capacity exhaustion (theoretical)

Symptom: writes fail with "No space left on device"; `df -hT` shows ~100% use.

```bash
df -hT /mnt/lvm-training
sudo du -xh --max-depth=1 /mnt/lvm-training | sort -hr
sudo lsof +L1 /mnt/lvm-training    # deleted files still held open
```

Fix: remove data, or extend (see [runbook.md](runbook.md)). Space held by deleted-but-open files is freed when the process closes them.

## 2. Insufficient VG capacity (theoretical)

Symptom: `lvextend` refuses because the VG lacks free extents. Check `sudo vgs` (`VFree`). Fix: add a PV with `vgextend`, or request a smaller size. Verify the new device first; `pvcreate` is destructive.

## 3. LV extended without filesystem extension (observed)

Observed in this lab: after `lvextend` to 18G, `lvs` showed 18.00g while `df -hT` still showed 15G. `xfs_growfs /mnt/lvm-training` then raised the XFS data blocks from 3932160 to 4718592 and `df -hT` showed 18G.

Diagnose by comparing `lvs` (or `lsblk`) with `df -hT`. Fix: run `xfs_growfs` on the mount point.

## 4. Incorrect mount point (theoretical)

Symptom: `xfs_growfs` fails, or `df` shows a different filesystem than expected (for example the root filesystem, if the LV is not mounted).

```bash
findmnt /mnt/lvm-training
findmnt -S /dev/vg_training/lv_data
```

Run `xfs_growfs` only against the mount point of the intended XFS filesystem.

## 5. Persistent mount problems (theoretical)

Symptom: the mount is missing after reboot, or boot drops to emergency mode.

```bash
sudo findmnt --verify
grep lvm-training /etc/fstab
sudo systemctl daemon-reload
sudo mount -a                      # test before rebooting
```

Common causes: typo in device path or mount point, wrong filesystem type, missing mount directory. A UUID from `blkid` is more robust than a device name. Consider `nofail` for non-critical data volumes so a bad entry does not block boot.

## 6. `lsblk` vs `df` vs `du`

| Tool | Reports | Use for |
| --- | --- | --- |
| `lsblk` | Block device sizes and layout | Whether the LV/disk grew |
| `df` | Filesystem size and used/free space | Whether the filesystem has the capacity |
| `du` | Space used by files under a path | Which directories consume space |

They differ because they measure different layers. `lsblk` can show 18G while `df` shows 15G (LV grown, filesystem not). `du` can total less than `df` because of deleted-but-open files and filesystem metadata.
