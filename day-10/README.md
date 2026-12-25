# Day 10 - Bash Scripting Fundamentals (Part 1)

Practical introduction to Bash scripting: variables, command substitution, quoting rules, positional parameters, and conditional logic.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands & Syntax Mastered

### 1. Script Basics
| Concept | Syntax / Rule |
|---------|---------------|
| Shebang | `#!/bin/bash` (must be first line) |
| Comments | `# comment` |
| Make executable | `chmod +x script.sh` or `chmod 744 script.sh` |
| Run script | `./script.sh` (no space between `./` and filename) |

### 2. Variables & Command Substitution
| Concept | Syntax | Note |
|---------|--------|------|
| Assign variable | `NAME="Abdullah"` | No spaces around `=` |
| Read variable | `echo "$NAME"` | Double quotes recommended |
| Command substitution | `TODAY=$(date +%F)` | No space between `$` and `(` |
| Variable naming | `LOG_DIR="/var/log"` | Only letters, digits, underscore; hyphen `-` not allowed |

### 3. Quoting Rules
| Quotes | Behavior | Example Output |
|--------|----------|----------------|
| Double `" "` | Variables & `$(...)` expand | `Hello Abdullah` |
| Single `' '` | Literal text (no expansion) | `Hello $NAME` |

### 4. Positional Parameters (Arguments)
| Variable | Meaning | Example `./args.sh Hi Abdullah` |
|----------|---------|----------------------------------|
| `$0` | Script name | `./args.sh` |
| `$1` | First argument | `Hi` |
| `$2` | Second argument | `Abdullah` |
| `$#` | Total number of arguments | `2` |

### 5. Conditional Logic (`if / else`)
| Syntax | Purpose |
|--------|---------|
| `if [ -z "$1" ]; then ... else ... fi` | Check if first argument is empty |
| `[ -z "$1" ]` | True when argument is empty |
| Space rule | Spaces required inside `[ ]` brackets |

## Scripts Practiced

| Script | Purpose |
|--------|---------|
| `hello.sh` | Variables `NAME`, `TODAY` + `echo` |
| `args.sh` | Positional parameters `$0`, `$1`, `$2`, `$#` |
| `env-check.sh` | Double vs single quotes demonstration |
| `deploy.sh` | Simulated deploy using `$1` (service) & `$2` (env) |
| `check.sh` | `if [ -z "$1" ]` argument validation |
| `deploy-check.sh` | Integrated script: variables + date + `if/else` + args count |

## Skills Demonstrated

- Writing and executing basic Bash scripts with shebang.
- Storing and expanding variables and command substitution output.
- Understanding double vs single quote expansion behavior.
- Handling script arguments safely using positional parameters.
- Writing `if/else` conditions for argument validation.
- Debugging common syntax issues (missing quotes, invalid variable names, typos).

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `LOG-DIR=/var/log: No such file or directory` | Hyphen not allowed in variable names | Use underscore: `LOG_DIR="/var/log"` |
| `elese: command not found` | Typo in keyword | Correct keyword: `else` |
| `[: received:: binary operator expected` | Brackets `[ ]` placed after `else` or wrong syntax | Only use `[ ]` in `if`/`elif` conditions |
| `unexpected EOF while looking for matching '"'` | Missing closing quote in script | Check every `echo "..."` for matching quotes |
| `./: Is a directory` | Space after `./` (`./ script.sh`) | Run as `./script.sh` without space |
| `NAME = "Abdullah"` fails | Spaces around `=` make Bash treat `NAME` as command | Write `NAME="Abdullah"` |
| `$ (date)` prints literally | Space between `$` and `(` | Use `$(date)` |

## Status

- **Part 1 Complete:** Variables, quotes, arguments, `if/else`, basic debugging.
- **Pending (Next Session):** `for`/`while` loops, arithmetic `$(( ))`, exit codes `$?` deep dive, `case`, functions, `bash -x`.