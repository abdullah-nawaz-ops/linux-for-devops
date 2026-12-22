# Day 08 - Linux Storage & Filesystems

Practical inspection of Linux disks, mounts, filesystem space, inode usage, and directory sizes.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands Mastered

### 1. Space & Inode Usage (`df`)
| Command | Purpose |
|---------|---------|
| `df -h` | Mounted filesystems space usage (human-readable) |
| `df -h /` | Root filesystem space only |
| `df -i` / `df -ih` | Inode usage (human-readable) |

### 2. Directory & File Disk Usage (`du`)
| Command | Purpose |
|---------|---------|
| `du -sh <dir>` | Total size of a directory |
| `du -h --max-depth=1 <dir>` | Size of each immediate subdirectory |
| `du -h <file>` | Actual allocated blocks for a file |

### 3. Disks & Mounts
| Command | Purpose |
|---------|---------|
| `lsblk` | Tree of disks, partitions, sizes, RO status, mountpoints |
| `findmnt` | Structured mount table (TARGET, SOURCE, FSTYPE, OPTIONS) |
| `mount` | Plain mount table |

## Key Concepts

### `ls -lh` vs `du -h` vs `df -h`
| Command | What It Shows |
|---------|---------------|
| `ls -lh` | Logical / apparent file size |
| `du -h` | Actual allocated disk blocks |
| `df -h` | Entire mounted filesystem usage |

### Sparse Files & Block Rounding
- `truncate -s 5M sparse.bin` creates a sparse file: `ls -lh` shows `5.0M`, `du -h` shows `0`.
- A small 156-byte file consumes at least one filesystem block (`du -h` = `4.0K`).
- `df` vs `du` difference includes system directories, metadata, reserved blocks, and open deleted files.

### Inodes
- Each file consumes one inode (metadata record).
- Disk space can be free while inodes are exhausted.
- A read-only fixed mount (e.g., WSL kernel headers on `/dev/sdb`) can show 100% space and inode usage by design.

### WSL2 Storage Quirks
- Root `/` on `/dev/sdd` (`ext4`), swap on `/dev/sdc`.
- Windows drives mounted via `9p` at `/mnt/c`, `/mnt/d` (may show negative inode values in `df -i`).
- Virtual filesystems: `tmpfs`, `overlay`.

## Real-World Applications

| Scenario | Command |
|----------|---------|
| Check root disk space | `df -h /` |
| Check inode exhaustion | `df -i` |
| Find largest directories | `du -h --max-depth=1 ~ \| sort -hr \| head` |
| List disks and swap | `lsblk` |
| Check mount source and filesystem type | `findmnt -T /` |

## Skills Demonstrated

- Inspecting filesystem space and inode usage with `df`.
- Measuring directory and file disk usage with `du`.
- Understanding logical size vs allocated blocks (sparse files).
- Inspecting block devices and swap with `lsblk`.
- Reading structured mount data with `findmnt` / `mount`.

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `du -i` invalid argument | `du` does not show inodes | Use `df -i` |
| `du -h -max-depth=1` error | Long option needs double dash | `du -h --max-depth=1 <dir>` |
| `truncate -s 0C` invalid number | Invalid unit | Use `touch` for 0-byte file |
| `du` shows `0` for a large file | Sparse file (no allocated blocks) | Compare with `ls -lh` |
| `sdb` shows 100% full | Fixed read-only kernel headers mount | Expected behavior, not an alarm |
| `/mnt/c` negative inode count | WSL `9p` filesystem limitation | Normal for Windows mounts |