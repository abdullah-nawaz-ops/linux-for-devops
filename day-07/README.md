# Day 07 - Linux Package Management & System Logs

Practical administration of Ubuntu/Debian packages using `apt` and `dpkg`, along with centralized system log inspection via `journalctl`.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands Mastered

### 1. APT — High-Level Package Management
| Command | Purpose |
|---------|---------|
| `sudo apt update` | Refresh package index (does not upgrade packages) |
| `sudo apt upgrade` | Upgrade installed packages |
| `apt search <term>` | Search available packages |
| `apt show <pkg>` | Show package details |
| `apt-cache policy <pkg>` | Show installed vs candidate version |
| `apt list --installed` | List installed packages |
| `apt list --upgradable` | List packages with available updates |
| `sudo apt install -y <pkg>` | Install package (auto-confirm) |
| `apt install -s <pkg>` | Simulate/dry-run install |
| `sudo apt remove -y <pkg>` | Remove package (keep configs if any) |
| `sudo apt purge -y <pkg>` | Remove package + config files |
| `sudo apt autoremove -y` | Remove unused dependencies |

### 2. DPKG — Low-Level Package Queries
| Command | Purpose |
|---------|---------|
| `dpkg -l` | List installed packages |
| `dpkg -l \| grep "^ii  <pkg> "` | Exact installed package check |
| `dpkg -s <pkg>` | Show installed package status |
| `dpkg -L <pkg>` | List files owned by package |
| `dpkg -S /path/file` | Find which package owns a file |

**Status Codes:**
| Code | Meaning |
|------|---------|
| `ii` | Installed |
| `rc` | Removed, config remains |
| `un` | Not installed |

**Package Tags:**
- `[installed]` — manually installed
- `[installed,automatic]` — installed as dependency
- `[installed,upgradable to: X]` — update available

### 3. System Logs (`journalctl`)
| Command | Purpose |
|---------|---------|
| `journalctl -n 15 --no-pager` | Last 15 journal lines |
| `journalctl -u <service> -n 15 --no-pager` | Logs for a specific systemd unit |
| `journalctl -b -p err --no-pager` | Errors from current boot |
| `journalctl -f` | Follow logs live (`Ctrl+C` to stop) |
| `which journalctl` | Confirm binary location (`/usr/bin/journalctl`) |

## Real-World Applications

| Scenario | Command |
|----------|---------|
| Update package index before install | `sudo apt update` |
| Check if a package is installed | `dpkg -l \| grep "^ii  <pkg> "` |
| Find which package owns a binary | `dpkg -S /usr/bin/bash` |
| Simulate package install safely | `apt install -s <pkg>` |
| Investigate a failing service | `journalctl -u <service> -n 50 --no-pager` |
| Check current boot errors | `journalctl -b -p err --no-pager` |

## Skills Demonstrated

- Managing packages using high-level `apt` and low-level `dpkg`.
- Distinguishing `apt update` from `apt upgrade`.
- Verifying package installation state and file ownership.
- Using dry-run simulation before real installs.
- Removing packages cleanly and understanding residual configuration states.
- Inspecting systemd logs and filtering by unit, boot, and priority.

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `Command 'journal' not found` | Typo — missing `ctl` | Use `journalctl` |
| `Unable to locate package journal` | `journal` is not an apt package | `journalctl` is part of systemd, already installed |
| `apt update` expected to upgrade | Confused update with upgrade | `apt update` refreshes lists; `sudo apt upgrade` applies updates |
| `dpkg -L` without package name | `-L` requires a package argument | `dpkg -L <pkg>` |
| `grep "tree"` matches many packages | Substring match in names/descriptions | Use exact match: `grep "^ii  tree "` |
| `apt purge` says "not installed" after remove | Package had no residual config files | Normal when package leaves no config behind |
| `snap install -y` invalid flag | `-y` is an apt flag, not snap | Use snap's own non-interactive options |