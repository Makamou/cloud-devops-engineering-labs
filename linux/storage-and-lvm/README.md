# Linux Lab 001 — LVM expansion and persistent mounting

**Environment:** Rocky Linux 9.8 virtual machine (QEMU/UTM)

**Status:** Physical and logical volume extension recorded; final XFS filesystem-size confirmation still pending.

## Objective

Create and manage LVM storage, make a filesystem mount persistent, expand a volume group using another virtual disk, and distinguish logical-volume growth from filesystem growth.

## Architecture

```text
/dev/vdb  (10 GiB) ── PV ──┐
                          ├── VG: vg_training (approx. 19.99 GiB)
/dev/vdc  (10 GiB) ── PV ──┘             │
                                        └── LV: lv_data (15 GiB)
                                            └── XFS at /mnt/lvm-training
```

The diagram represents the recorded final *logical volume* allocation. The filesystem's final size has not yet been confirmed with a post-expansion `df` result.

## Recorded work

1. Initialized `/dev/vdb` as an LVM physical volume and created `vg_training`.
2. Created `lv_data`, formatted it as XFS, and mounted it at `/mnt/lvm-training`.
3. Configured persistent mounting through `/etc/fstab`, checked the configuration, and tested persistence across a reboot.
4. Expanded `lv_data` from an earlier 8 GiB allocation by adding `/dev/vdc` to the volume group.
5. Extended `lv_data` to 15 GiB. Recorded `vgs` output showed about 4.99 GiB free in `vg_training` afterward.

## Commands and mental model

**Initial provisioning example (from the training sequence):**

```bash
sudo pvcreate /dev/vdb
sudo vgcreate vg_training /dev/vdb
sudo lvcreate -L 5G -n lv_data vg_training
sudo mkfs.xfs /dev/vg_training/lv_data
sudo mkdir -p /mnt/lvm-training
sudo mount /dev/vg_training/lv_data /mnt/lvm-training
```

**Subsequent expansion (performed later, after the LV was already 8 GiB):**

```bash
sudo pvcreate /dev/vdc
sudo vgextend vg_training /dev/vdc
sudo lvextend -L 15G /dev/vg_training/lv_data
```

**Filesystem growth and verification commands:**

```bash
# Run only after confirming the logical volume and mount point are correct.
sudo xfs_growfs /mnt/lvm-training
lsblk -f
sudo lvs
sudo vgs
df -hT /mnt/lvm-training
findmnt /mnt/lvm-training
sudo findmnt --verify
```

`lvextend` allocates logical-volume capacity. `xfs_growfs` enlarges a mounted XFS filesystem to use available capacity. A larger logical volume does not automatically mean that `df` reports more space.

> **Evidence boundary:** A prior filesystem-growth command was recorded for an earlier size, but the post-15-GiB `xfs_growfs` result and final `df` output have not been captured here. Do not claim the XFS filesystem is 15 GiB until confirmed.

## Safe validation checklist

- [x] Two physical volumes recorded in `vg_training` (`/dev/vdb`, `/dev/vdc`)
- [x] `lv_data` extended to 15 GiB
- [x] Approximately 4.99 GiB free volume-group capacity recorded
- [x] Persistent mount configuration and reboot test performed earlier
- [ ] Post-expansion XFS growth to 15 GiB confirmed
- [ ] Redacted terminal output and screenshots added

## Retention notes

- **PV (Physical Volume):** Device prepared for LVM.
- **VG (Volume Group):** Pool of capacity from one or more PVs.
- **LV (Logical Volume):** Allocated portion of a VG, on which a filesystem can reside.
- **Persistent mounting:** Configure `/etc/fstab`, then validate with `findmnt --verify`.
- **Common mistake:** Extending an LV and assuming the filesystem grew too.

**Recall questions**

1. Why do `lsblk` and `df -hT` sometimes show different sizes after `lvextend`?
2. What is the difference between `vgextend` and `lvextend`?
3. Which configuration file preserves mounts after reboot?
4. How do you check that an XFS filesystem has grown successfully?

## Caution

Device names in this write-up reflect one specific lab VM. **Never run disk-initialization or filesystem-formatting commands against an unverified device.** `pvcreate` and `mkfs.xfs` can destroy existing data.
