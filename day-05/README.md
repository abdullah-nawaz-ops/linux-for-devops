# Day 05 - Linux Permissions & User Administration

A comprehensive deep-dive into Linux file security, ownership, and user management. Understanding how to control access to files and directories is a critical skill for DevOps and System Administration.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands Mastered

### 1. Viewing Permissions (`ls -l`)
| Symbol | Meaning | Value |
|--------|---------|-------|
| `d` | Directory | - |
| `-` | Regular File | - |
| `r` | Read | 4 |
| `w` | Write | 2 |
| `x` | Execute | 1 |
| `-` | No Permission | 0 |

**Structure:** `[Type][Owner] [Group] [Others]` (e.g., `-rwxr-xr--`)

### 2. Changing Permissions (`chmod`)
| Mode | Command Example | Description |
|------|-----------------|-------------|
| Symbolic | `chmod u+x file.txt` | Add execute permission for Owner |
| Symbolic | `chmod g-w file.txt` | Remove write permission for Group |
| Numeric | `chmod 755 file.txt` | Owner: rwx (7), Group: r-x (5), Others: r-x (5) |
| Numeric | `chmod 644 file.txt` | Owner: rw- (6), Group: r-- (4), Others: r-- (4) |

### 3. Ownership Management (`chown`, `chgrp`)
| Command | Purpose |
|---------|---------|
| `sudo chown user file` | Change file owner |
| `sudo chgrp group file` | Change file group |
| `sudo chown user:group file` | Change both owner and group at once |

### 4. User Management
| Command | Purpose |
|---------|---------|
| `sudo useradd username` | Create a new user |
| `sudo passwd username` | Set password for user |
| `sudo userdel username` | Delete a user |
| `id` | Show current user's UID, GID, and groups |

### 5. Default Permissions (`umask`)
| Action | Base Permission | Umask (022) | Final Result |
|--------|-----------------|-------------|--------------|
| `touch file` | `666` | `-022` | `644` |
| `mkdir dir` | `777` | `-022` | `755` |

*Note: `umask` subtracts permissions from the base default.*

### 6. Special Permissions (Advanced)
| Type | Number | Symbol | Purpose |
|------|--------|--------|---------|
| **SUID** | 4 | `s` (Owner) | File executes with owner's privileges (e.g., `passwd`). |
| **SGID** | 2 | `s` (Group) | File executes with group privileges. Directories inherit group. |
| **Sticky Bit** | 1 | `t` (Others) | Only file owner can delete files in the directory (e.g., `/tmp`). |

**Example:** `chmod 6777 file` (SUID + SGID + Full 777 permissions).

## Skills Demonstrated

- Interpreting Linux file permission matrices (`ls -l`).
- Modifying file access using both symbolic and octal methods.
- Managing file ownership and group assignments securely using `sudo`.
- Creating, modifying, and deleting local users.
- Understanding default file/directory creation rules via `umask`.
- Applying and understanding Advanced Special Permissions (SUID, SGID, Sticky Bit) for system security.

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `chmod: missing operand` | Did not provide permission mode or file | `chmod 644 file.txt` |
| `chgrp: Operation not permitted` | Normal users cannot change group to one they don't belong to | Use `sudo chgrp group file` |
| `chmod u+x` but no `x` in output | User might already have execute permission, or typo in filename | Verify with `ls -l filename` |
| `chown` fails without `sudo` | Changing ownership requires root privileges | `sudo chown user file` |
| `sudp` command not found | Typo in command | Use `sudo` |