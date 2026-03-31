#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Devang Dhangar | Roll: 24BCE10713
# Course: Open Source Software | Chosen Software: Git
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints a summary with the last
#              5 matching lines. Accepts filename and keyword
#              as command-line arguments.
# Usage: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Read command-line arguments ---
# $1 = log file path (required)
# $2 = keyword to search for (optional, defaults to "error")
LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error' if not provided

# --- Counter variable to track keyword matches ---
COUNT=0

echo "================================================================"
echo "         LOG FILE ANALYZER"
echo "================================================================"
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  [ERROR] No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Retry loop: if the specified file doesn't exist, offer alternatives ---
# This simulates a do-while retry pattern in bash
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ ! -f "$LOGFILE" ] && [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    echo "  [!!] File not found: $LOGFILE"
    ATTEMPTS=$((ATTEMPTS + 1))

    # Suggest common log file alternatives
    echo "  Attempt $ATTEMPTS of $MAX_ATTEMPTS — trying fallback log files..."

    # Try common Linux log file locations as fallbacks
    for FALLBACK in /var/log/syslog /var/log/messages /var/log/kern.log /var/log/dmesg; do
        if [ -f "$FALLBACK" ]; then
            echo "  [OK] Found fallback: $FALLBACK — switching to it."
            LOGFILE="$FALLBACK"
            break
        fi
    done

    # If still not found after trying fallbacks, break
    if [ ! -f "$LOGFILE" ]; then
        echo "  No common log files found either."
    fi
done

# --- Final check: if no valid file was found after retries, exit ---
if [ ! -f "$LOGFILE" ]; then
    echo ""
    echo "  [FAILED] Could not find a valid log file after $MAX_ATTEMPTS attempts."
    echo "  Please provide a valid log file path."
    exit 1
fi

# --- Check if file is empty ---
if [ ! -s "$LOGFILE" ]; then
    echo "  [WARNING] Log file exists but is empty: $LOGFILE"
    exit 0
fi

echo "  Log file  : $LOGFILE"
echo "  Keyword   : '$KEYWORD'"
echo ""
echo "  Scanning log file line by line..."
echo ""

# --- Main loop: read file line by line using while-read ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash from being interpreted as escape
while IFS= read -r LINE; do
    # Check if this line contains the keyword (case-insensitive with -i)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment the counter
    fi
done < "$LOGFILE"   # Feed the file into the while loop via input redirection

# --- Print summary ---
echo "----------------------------------------------------------------"
echo "  SCAN RESULTS"
echo "----------------------------------------------------------------"
echo ""
echo "  Keyword '$KEYWORD' found in $COUNT lines of $LOGFILE"
echo ""

# --- Show the last 5 matching lines for context ---
if [ "$COUNT" -gt 0 ]; then
    echo "  --- Last 5 matching lines ---"
    echo ""
    # grep -i = case-insensitive | tail -5 = last 5 results
    grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH_LINE; do
        echo "  > $MATCH_LINE"
    done
else
    echo "  No lines matching '$KEYWORD' were found."
fi

echo ""
echo "================================================================"
echo "  TIP: Run this script on /var/log/syslog or /var/log/messages"
echo "  with keywords like: error, warning, failed, denied, git"
echo "================================================================"
