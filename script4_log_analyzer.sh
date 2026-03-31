#!/bin/bash
# =============================================================
# Script 4: Log File Analyzer
# Author: Vedant Patidar | Reg No: 24BOE10066
# Course: Open Source Software | Capstone Project
# Reads a log file, counts keyword occurrences, shows matches
# Usage: ./script4_log_analyzer.sh /var/log/syslog [keyword]
#        ./script4_log_analyzer.sh /var/log/messages ERROR
# =============================================================

# --- Accept log file path and optional keyword from arguments ---
LOGFILE=$1
KEYWORD=${2:-"error"}   # Default to 'error' if no keyword given
COUNT=0                  # Counter for matching lines
MAX_RETRIES=3            # Max attempts if file is empty
RETRY=0                  # Retry counter

echo "============================================================"
echo "              LOG FILE ANALYZER"
echo "============================================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : $KEYWORD"
echo "------------------------------------------------------------"

# --- Validate: check if a file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Validate: check if the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found."
    echo "Common log files to try:"
    echo "  /var/log/syslog      (Ubuntu/Debian)"
    echo "  /var/log/messages    (RHEL/Fedora)"
    echo "  /var/log/auth.log    (authentication events)"
    exit 1
fi

# --- Do-while style retry loop: retry if file is empty ---
while [ $RETRY -lt $MAX_RETRIES ]; do
    if [ ! -s "$LOGFILE" ]; then
        # File exists but is empty — wait and retry
        RETRY=$((RETRY + 1))
        echo "Warning: Log file is empty (attempt $RETRY/$MAX_RETRIES). Retrying in 1s..."
        sleep 1
    else
        break   # File has content, exit the retry loop
    fi
done

# --- Check if file was still empty after all retries ---
if [ ! -s "$LOGFILE" ]; then
    echo "Error: Log file is still empty after $MAX_RETRIES attempts. Exiting."
    exit 1
fi

echo ""
echo "--- Scanning log file ---"
echo ""

# --- Read the file line by line using while-read loop ---
while IFS= read -r LINE; do
    # Check if this line contains the keyword (case-insensitive with -i)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment counter for each match
    fi
done < "$LOGFILE"

# --- Print summary ---
echo "  Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Show the last 5 matching lines using grep + tail ---
if [ $COUNT -gt 0 ]; then
    echo "--- Last 5 matching lines ---"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
else
    echo "  No lines matched '$KEYWORD' in this log file."
fi

echo ""
echo "------------------------------------------------------------"
echo "  Tip: Open source software like Git and Apache write"
echo "  detailed logs so that ANY user can inspect, debug, and"
echo "  audit system behaviour — transparency by design."
echo "============================================================"
