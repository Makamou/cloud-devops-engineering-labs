# Linux Lab 001 — LVM expansion, XFS growth and persistent mounting

**Environment:** Rocky Linux 9.8 virtual machine (QEMU/UTM) · **Program:** CDEM-001 v2.0 · **Completed:** 2026-12-09

**Status:** Complete. The online expansion of `lv_data` from 15 GiB to 18 GiB and the matching XFS growth were executed and verified with `vgs`, `lvs` and `df -hT`.

## Objective

Provision LVM storage, make the mount persistent, extend a volume group with a second virtual disk, and show that growing a logical volume (`lvextend`) and growing its filesystem (`xfs_growfs`) are two separate steps.

## Final state

| Item | Value |
| --- | --- |
| Physical volumes | `/dev/vdb`, `/dev/vdc` |
| Volume group | `vg_training` (19.99 GiB total) |
| Logical volume | `lv_data`, 18 GiB |
| Filesystem / mount | XFS at `/mnt/lvm-training` |
| Free VG capacity | 1.99 GiB |
| `df -hT` | 18G size, 162M used, 18G available, 1% used |

See [architecture.md](architecture.md) for the diagram.

## Timeline

1. **Provisioning (earlier session).** Initialised `/dev/vdb` as a PV, created `vg_training`, created `lv_data`, formatted it as XFS and mounted it at `/mnt/lvm-training`.
2. **Persistent mount (earlier session).** Configured `/etc/fstab`, checked it, and tested persistence across a reboot. This result is preserved from the earlier work.
3. **VG and LV expansion (earlier session).** Added `/dev/vdc` to `vg_training` and extended `lv_data` from an earlier 8 GiB allocation to 15 GiB, leaving about 4.99 GiB free.
4. **Final expansion (2026-12-09).** Extended `lv_data` from 15 GiB to 18 GiB, then grew the XFS filesystem to match.

### Commands

Provisioning and first expansion, as recorded in the training sequence (the `5G` initial size is the example from the training notes; the later recorded starting size was 8 GiB):

```bash
sudo pvcreate /dev/vdb
sudo vgcreate vg_training /dev/vdb
sudo lvcreate -L 5G -n lv_data vg_training
sudo mkfs.xfs /dev/vg_training/lv_data
sudo mkdir -p /mnt/lvm-training
sudo mount /dev/vg_training/lv_data /mnt/lvm-training

sudo pvcreate /dev/vdc
sudo vgextend vg_training /dev/vdc
sudo lvextend -L 15G /dev/vg_training/lv_data
```

Final expansion (executed and verified):

```bash
sudo vgs
sudo lvs
df -hT /mnt/lvm-training
sudo lvextend -L 18G /dev/vg_training/lv_data
sudo lvs
df -hT /mnt/lvm-training        # still 15G: the filesystem has not grown yet
sudo xfs_growfs /mnt/lvm-training
sudo vgs
sudo lvs
df -hT /mnt/lvm-training
```

## Verified results

| Measure | Before | After |
| --- | --- | --- |
| `lv_data` size | 15.00 GiB (3840 extents) | 18.00 GiB (4608 extents) |
| `df -hT` immediately after `lvextend` | 15G | — |
| XFS data blocks | 3932160 | 4718592 |
| VG free capacity | 4.99 GiB | 1.99 GiB |
| Filesystem size (`df -hT`) | 15G | 18G |

The LV and filesystem grew by 3 GiB (+20%). The key observation is that `df -hT` kept reporting 15G after `lvextend` and changed only after `xfs_growfs`.

Evidence is in [evidence/](evidence/README.md): selected, authentic terminal excerpts (not a full transcript) for the initial state, `lvextend`, `xfs_growfs` and final validation.

## What was not tested

- File integrity or contents of the filesystem before and after the resize.
- Application availability during the resize.
- Reboot persistence **after** the 18 GiB expansion. The earlier reboot test predates it, and `/etc/fstab` was not changed by the resize.

## Constraints

- XFS can be grown but **cannot be shrunk**. There is no routine rollback for an extension: `lvreduce` on an XFS volume destroys data. Choose sizes deliberately, and use backup and restore to a new, smaller volume if a reduction is ever required.
- `pvcreate` and `mkfs.xfs` can destroy existing data. Device names here are specific to this VM; verify with `lsblk` before running either.

## Related documents

- [architecture.md](architecture.md) — storage layers
- [runbook.md](runbook.md) — repeatable procedure
- [troubleshooting.md](troubleshooting.md) — failure modes, including theoretical scenarios

## Recall questions

1. Why did `df -hT` show 15G immediately after `lvextend`?
2. What is the difference between `vgextend` and `lvextend`?
3. Which file preserves mounts across reboot, and how is it checked?
4. Why is `lvreduce` not a rollback for XFS?
