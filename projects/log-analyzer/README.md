# 🛡️ Automated Log Analyzer Script

A Bash script designed to automate server log analysis, identify disk space issues, and summarize application errors.

## Problem Statement
Manually searching through hundreds of log files on a server is time-consuming. This script solves that by taking a directory path and instantly generating a summary report (`report.txt`).

## Features
- **Empty Log Detection:** Finds log files that are 0 bytes.
- **Disk Space Monitoring:** Identifies log files larger than 10MB that might need rotation.
- **Error Summarization:** Uses `grep`, `cut`, `sort`, and `uniq` to extract and count unique errors from `app.log`.

## Usage

1. Clone the repository.
2. Make the script executable:
   ```bash
   chmod +x log_analyzer.sh