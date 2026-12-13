#!/bin/bash

# ==========================================
# Script: log_analyzer.sh
# Purpose: Automates log analysis and generates a report.
# ==========================================

LOG_DIR="$1"
REPORT_FILE="report.txt"

if [ -z "$LOG_DIR" ]; then
    echo "Usage: $0 <path_to_log_directory>"
    exit 1
fi

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory $LOG_DIR not found!"
    exit 1
fi

echo "Analyzing logs in $LOG_DIR..."

# 1. Start Report
echo "=== SERVER LOG ANALYSIS REPORT ===" > "$REPORT_FILE"
echo "Date: $(date)" >> "$REPORT_FILE"
echo "Directory: $LOG_DIR" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 2. Find Empty Logs
echo "--- 1. Empty Log Files ---" >> "$REPORT_FILE"
find "$LOG_DIR" -type f -name "*.log" -empty >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 3. Find Large Logs (>10M)
echo "--- 2. Large Log Files (>10M) ---" >> "$REPORT_FILE"
find "$LOG_DIR" -type f -name "*.log" -size +10M >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 4. Extract Top Errors (assuming app.log is the main log)
if [ -f "$LOG_DIR/app.log" ]; then
    echo "--- 3. Top Errors in app.log ---" >> "$REPORT_FILE"
    grep "\[ERROR\]" "$LOG_DIR/app.log" | cut -d ']' -f 2 | sort | uniq -c >> "$REPORT_FILE"
else
    echo "--- 3. Top Errors ---" >> "$REPORT_FILE"
    echo "app.log not found." >> "$REPORT_FILE"
fi

echo "Analysis complete. Check $REPORT_FILE"#!/bin/bash

# ==========================================
# Script: log_analyzer.sh
# Purpose: Automates log analysis and generates a report.
# ==========================================

LOG_DIR="$1"
REPORT_FILE="report.txt"

if [ -z "$LOG_DIR" ]; then
    echo "Usage: $0 <path_to_log_directory>"
    exit 1
fi

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory $LOG_DIR not found!"
    exit 1
fi

echo "Analyzing logs in $LOG_DIR..."

# 1. Start Report
echo "=== SERVER LOG ANALYSIS REPORT ===" > "$REPORT_FILE"
echo "Date: $(date)" >> "$REPORT_FILE"
echo "Directory: $LOG_DIR" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 2. Find Empty Logs
echo "--- 1. Empty Log Files ---" >> "$REPORT_FILE"
find "$LOG_DIR" -type f -name "*.log" -empty >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 3. Find Large Logs (>10M)
echo "--- 2. Large Log Files (>10M) ---" >> "$REPORT_FILE"
find "$LOG_DIR" -type f -name "*.log" -size +10M >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 4. Extract Top Errors (assuming app.log is the main log)
if [ -f "$LOG_DIR/app.log" ]; then
    echo "--- 3. Top Errors in app.log ---" >> "$REPORT_FILE"
    grep "\[ERROR\]" "$LOG_DIR/app.log" | cut -d ']' -f 2 | sort | uniq -c >> "$REPORT_FILE"
else
    echo "--- 3. Top Errors ---" >> "$REPORT_FILE"
    echo "app.log not found." >> "$REPORT_FILE"
fi

echo "Analysis complete. Check $REPORT_FILE"