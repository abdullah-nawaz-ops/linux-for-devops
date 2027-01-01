# Day 12 - Linux Internals: /proc Virtual Filesystem & Process Context

Deep practical exploration of the `/proc` virtual filesystem — the live kernel interface behind `ps`, `free`, `lscpu`, and process debugging.

## Environment
| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Concepts Mastered

### 1. `/proc` — Virtual Filesystem (Live Kernel Data)
`/proc` is not on disk; the kernel generates it in memory on every read.

| Path | Data | Source Tool |
|------|------|-------------|
| `/proc/cpuinfo` | CPU model, cores, cache | `lscpu` |
| `/proc/meminfo` | RAM stats (MemTotal, MemFree, MemAvailable, Cached) | `free -h` |
| `/proc/uptime` | Uptime seconds + idle time | `uptime` |
| `/proc/<PID>/status` | Process Name, State, Pid, PPid, Uid, VmRSS | `ps` |
| `/proc/<PID>/cmdline` | Original command line (NUL-separated) | `ps -ef` |

### 2. Process Context Directories
| Path | Purpose |
|------|---------|
| `/proc/<PID>/cwd` | Current working directory (symlink) |
| `/proc/<PID>/fd` | Open file descriptors (symlink list) |
| `/proc/<PID>/environ` | Environment variables (NUL-separated `KEY=value`) |

### 3. File Descriptors (Default)
| fd | Meaning |
|----|---------|
| `0` | stdin (input) |
| `1` | stdout (output) |
| `2` | stderr (error output) |
| `255` | Bash internal fd |

### 4. Permission Rules
- Non-root user cannot read `/proc/1/cwd` or `/proc/1/fd` (root-owned process).
- `sudo` required to inspect root process context.
- Each user's process environment/context is isolated.

### 5. Environment Inheritance
| Case | Result |
|------|--------|
| `sleep 300 &` | Inherits parent bash env (`USER=abdullah`, 18 vars) |
| `env -i sleep 300 &` | Clean environment (0 bytes in `/proc/$!/environ`) |
| `env -i bash -c 'echo $USER'` | Empty output |

## Commands & Patterns

```bash
# Process status via /proc
grep -E "^(Name|State|Pid|PPid):" /proc/$$/status

# Current working directory of a process
ls -l /proc/$$/cwd

# Open file descriptors
ls -l /proc/$$/fd

# Environment variables (NUL → newline)
tr '\0' '\n' < /proc/$$/environ | grep -E '^(USER|HOME|PATH|SHELL)='

# Count environment variables
tr '\0' '\n' < /proc/$$/environ | wc -l

# Background process environment
sleep 300 & tr '\0' '\n' < /proc/$!/environ | grep '^USER='; kill $!

# Clean environment test
env -i sleep 300 & wc -c /proc/$!/environ; kill $!