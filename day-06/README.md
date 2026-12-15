# Day 06 - Linux Process & Service Management

Practical Linux administration for monitoring running processes, controlling background jobs, handling signals, and managing systemd services.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands Mastered

### 1. Process Inspection
| Command | Purpose |
|---------|---------|
| `ps` | Show processes for the current terminal |
| `ps aux` | Show all processes with CPU and memory usage |
| `ps -ef` | Show all processes with parent PID (PPID) |
| `ps -f -p <PID>` | Show full details for a specific PID |
| `ps -o pid,ppid,stat,cmd -p <PID>` | Show custom selected columns |
| `top` | Interactive real-time process monitor |

### 2. Process States (`STAT`)
| Code | Meaning |
|------|---------|
| `R` | Running |
| `S` | Sleeping (waiting for event/input) |
| `T` | Stopped / Paused |
| `Z` | Zombie |
| `+` | Foreground process group |
| `s` | Session leader |

### 3. Signals & Process Control (`kill`)
| Signal / Command | Number | Purpose |
|------------------|--------|---------|
| `kill <PID>` | 15 (`SIGTERM`) | Graceful termination request |
| `kill -9 <PID>` | 9 (`SIGKILL`) | Force kill (cannot be caught) |
| `kill -STOP <PID>` | 19 | Pause a process |
| `kill -CONT <PID>` | 18 | Resume a paused process |

### 4. Job Control
| Command / Key | Purpose |
|---------------|---------|
| `command &` | Run process in background |
| `Ctrl + Z` | Pause foreground process |
| `bg` | Resume paused job in background |
| `fg` | Bring background job to foreground |
| `jobs` | List current shell jobs |

### 5. Service Management (`systemctl`)
| Command | Purpose |
|---------|---------|
| `systemctl list-units --type=service --state=running` | List running services |
| `systemctl status <service>` | Show status and recent logs |
| `systemctl is-active <service>` | Check runtime state (`active` / `inactive`) |
| `systemctl is-enabled <service>` | Check boot startup state (`enabled` / `disabled`) |
| `sudo systemctl start <service>` | Start a service |
| `sudo systemctl stop <service>` | Stop a service |
| `sudo systemctl restart <service>` | Restart a service (new PID) |
| `sudo systemctl enable <service>` | Enable auto-start on boot |
| `sudo systemctl disable <service>` | Disable auto-start on boot |

**Key distinction:**
- `active` / `inactive` → current runtime state
- `enabled` / `disabled` → boot startup behavior
- Stopping a service does not disable it; it can start again on reboot if enabled.

## Real-World Applications

| Scenario | Command |
|----------|---------|
| Find high CPU/memory process | `ps aux --sort=-%mem \| head` or `top` |
| Check parent-child process tree | `ps -ef` |
| Terminate stuck process cleanly | `kill <PID>` |
| Force kill unresponsive process | `kill -9 <PID>` |
| Pause and resume a job | `kill -STOP <PID>` / `kill -CONT <PID>` |
| Investigate service failure | `systemctl status <service>` |
| Restart service after config change | `sudo systemctl restart <service>` |

## Skills Demonstrated

- Inspecting system processes with `ps`, `ps aux`, `ps -ef`, and `top`.
- Understanding PID, PPID, and process state codes.
- Sending termination, stop, and continue signals.
- Managing background and paused jobs.
- Controlling systemd services (start, stop, status, enable) with proper `sudo` usage.
- Combining `systemctl` output with pipes and `grep`.

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `ps -p pid,ppid,stat,cmd` error | Used `-p` for columns | Use `-o` for output format: `ps -o pid,ppid,stat,cmd -p <PID>` |
| `ps -f` has no `STAT` column | `-f` uses fixed full format | Use `-o stat` or `ps aux` |
| `systemctl start` access denied | Requires root privileges | `sudo systemctl start <service>` |
| `sudo start cron` not found | `start` is a systemctl subcommand | `sudo systemctl start cron` |
| `systemctl enabled cron` error | Used state word instead of verb | `systemctl is-enabled cron` (check) or `sudo systemctl enable cron` (action) |
| Process exits before `ps -p` | PID no longer exists | Run `ps` while process is still active |
| After restart, PID changes | Each service start creates a new process | Check new PID with `systemctl status` |