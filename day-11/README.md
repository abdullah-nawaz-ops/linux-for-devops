# Day 11 - Bash Scripting Core (Execution Model, Logic & Debugging)

Deep practical reset of Bash scripting fundamentals under the 4-Layer Architect Loop: first-principles mechanics, worked examples, break-and-diagnose incidents, and solo builds.

## Environment
| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands & Syntax Mastered

### 1. Script Execution & Shebang
| Concept | Rule |
|---------|------|
| Shebang | `#!/bin/bash` (exact path, no trailing slash, case-sensitive) |
| Execute directly | `chmod +x script.sh` then `./script.sh` (needs `x` bit) |
| Run via interpreter | `bash script.sh` (works with read permission; ignores shebang) |
| Comments | `# comment` |

### 2. Variables, Quotes & Command Substitution
| Concept | Syntax / Rule |
|---------|---------------|
| Assignment | `VAR="value"` — no spaces around `=` |
| Variable naming | Letters, digits, `_` only; hyphen `-` not allowed; case-sensitive |
| Expansion | `"$VAR"` expands; `'$VAR'` literal |
| Boundary with underscore | `${ENV}_backup` vs `$ENV_backup` |
| Command substitution | `$(command)` — no space between `$` and `(` |

### 3. Positional Parameters & Exit Codes
| Variable | Meaning |
|----------|---------|
| `$0` | Script name/path |
| `$1`, `$2` | First, second arguments |
| `$#` | Total argument count |
| `$?` | Last command exit code (`0` success, non-zero failure) |
| `exit N` | Stop script immediately and return status `N` to parent shell |

### 4. Conditionals & Control Flow
| Syntax | Purpose |
|--------|---------|
| `if [ -z "$1" ]; then ... elif ... else ... fi` | Single chain; only one `fi` at end |
| `[ -z "$1" ]` / `[ -n "$1" ]` | Empty / non-empty string (unary operator before value) |
| `[ "$1" = "prod" ]` | Exact string match |
| `exit 1` | Stop script after Usage print |

### 5. Loops & Arithmetic
| Syntax | Purpose |
|--------|---------|
| `for item in nginx docker cron; do ... done` | Iterate fixed list |
| `for f in *.log; do ... done` | Iterate matching files |
| `while [ $count -le 3 ]; do ... count=$((count + 1)); done` | Condition-based loop; counter increment mandatory |
| `$(( a + b ))` | Integer arithmetic expansion |

### 6. Functions, Case & Operators
| Syntax | Purpose |
|--------|---------|
| `name() { ... }` | Define function (must be defined before call) |
| `name arg1 arg2` | Call function; inside function `$1`, `$2` are function args |
| `case "$1" in prod) ... ;; dev) ... ;; *) ... ;; esac` | Exact multi-branch matching |
| `cmd1 && cmd2` | Run `cmd2` only if `cmd1` succeeds |
| `cmd1 \|\| cmd2` | Run `cmd2` only if `cmd1` fails |
| `bash -x script.sh` | Trace mode — shows expanded commands with `+` |

## Real-World Applications
| Scenario | Pattern |
|----------|---------|
| Argument validation | `if [ -z "$1" ]; then echo "Usage..."; exit 1; fi` |
| Environment routing | `case "$1" in prod) ... ;; dev) ... ;; *) ... ;; esac` |
| Service/file batch check | `for f in *.log; do ... done` |
| Retry/counter logic | `while [ $n -le 3 ]; do ...; n=$((n+1)); done` |
| Reusable logging | `log_msg() { echo "[LOG] $1"; }` |
| Debugging failed scripts | `bash -x script.sh` |

## Skills Demonstrated
- Understanding kernel/interpreter execution model (`./script` vs `bash script`).
- Safe variable expansion, quoting rules, and command substitution.
- Argument handling and exit-code driven automation.
- Writing `if/elif/else`, `case`, loops, and reusable functions.
- Diagnosing real syntax/runtime failures and verifying with `bash -x`.

## Common Pitfalls & Troubleshooting
| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `Permission denied` on `./script.sh` | Missing execute bit | `chmod +x script.sh` or `bash script.sh` |
| `/bn/bsah/: bad interpreter` | Typo or trailing slash in shebang | Exact `#!/bin/bash` |
| `/BIN/BASH: bad interpreter` | Case-sensitive path | Use `/bin/bash` |
| `web: command not found` | Spaces around `=` (`APP = "web"`) | `APP="web"` |
| `$ENV_backup` prints empty | `_` is valid in variable name | Use `${ENV}_backup` |
| `unexpected EOF while looking for matching '"'` | Missing closing double quote | Balance all quotes |
| `[: test: unary operator expected` | Wrong operand order (`[ "$1" -z ]`) | Unary first: `[ -z "$1" ]` |
| `syntax error near unexpected token 'elif'` | Premature `fi` before `elif` | Single `fi` at end of chain |
| `exit code: 0` with `echo $?` | `echo` only prints; doesn't set/stop status | Use `exit 1` to stop and set status |
| Infinite `while` loop | Counter increment missing | `count=$((count + 1))` inside loop |
| Function `command not found` | Called before definition | Define function before calling |
| Arithmetic syntax error with 1 arg | `$2` empty in `$(( $1 + $2 ))` | Pass both args or validate count |