# Architecture — vg_training storage stack

Layers, top to bottom, as of the final verified state (2026-12-09).

```mermaid
flowchart TB
    subgraph Disks["Virtual disks (QEMU/UTM)"]
        vdb["/dev/vdb"]
        vdc["/dev/vdc"]
    end
    vdb --> pv1["PV: /dev/vdb"]
    vdc --> pv2["PV: /dev/vdc"]
    subgraph VG["VG: vg_training, 19.99 GiB total, 1.99 GiB free"]
        pv1
        pv2
    end
    VG --> lv["LV: lv_data, 18 GiB (4608 extents)"]
    lv --> xfs["XFS filesystem, 18G"]
    xfs --> mnt["Mount point: /mnt/lvm-training"]
```

## Notes

- Capacity is added in two independent steps: the LV is extended (`lvextend`), then the filesystem is grown (`xfs_growfs`).
- The VG still has 1.99 GiB unallocated, so `lv_data` could be extended further without adding a disk.
- Each disk's individual size is not recorded in the verified results; only the VG total (19.99 GiB) is.
- The mount is persistent through `/etc/fstab` (verified in an earlier session, before the 18 GiB expansion).
