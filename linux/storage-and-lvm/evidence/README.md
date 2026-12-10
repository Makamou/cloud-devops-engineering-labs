# Evidence

Authentic terminal excerpts from the lab run on 2026-12-09 (Rocky Linux 9.8 VM), with normalized formatting. The files are **selected excerpts, not a complete transcript**. Formatting was normalized only for alignment (the `xfs_growfs` column layout and one truncated mount-point field restored from the original terminal output); no technical values were changed. The `lvs` excerpts show only the `LV`, `VG`, `Attr` and `LSize` columns; unrelated columns were omitted, and further unrelated output may also have been omitted. No hostnames or other identifying data appear in them, so no redaction was needed. They contain no timestamps; none are claimed.

| File | Shows |
| --- | --- |
| [01-initial-configuration.txt](01-initial-configuration.txt) | `vgs`, `lvs`, `df -hT` before the change: `lv_data` 15.00g, VG free 4.99g, XFS 15G |
| [02-logical-volume-expansion.txt](02-logical-volume-expansion.txt) | `lvextend` to 18G (3840 → 4608 extents); `lvs` shows 18.00g while `df -hT` still shows 15G |
| [03-xfs-filesystem-growth.txt](03-xfs-filesystem-growth.txt) | `xfs_growfs`: data blocks 3932160 → 4718592 |
| [04-final-validation.txt](04-final-validation.txt) | `vgs` 19.99g / 1.99g free, `lvs` 18.00g, `df -hT` XFS 18G, 162M used, 1% |

## Consistency checks

- 4096-byte blocks (`bsize=4096`): 3932160 blocks = 15 GiB and 4718592 blocks = 18 GiB.
- 3840 and 4608 extents correspond to 15 and 18 GiB, i.e. 4 MiB extents.
- VG free space: 19.99g − 15.00g ≈ 4.99g before and 19.99g − 18.00g ≈ 1.99g after.
- The `rlm` volume group (the OS) is unchanged throughout.

## Notes and limits

- Original screenshots were not provided.
- The excerpts do not test file integrity, application availability, or reboot persistence after the resize.
