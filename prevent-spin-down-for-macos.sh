#!/bin/bash

# Check command line parameters
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $(basename "$0") <target_path> <interval_seconds>"
    echo "Example: $(basename "$0") \"/Volumes/MyDrive\" 60"
    echo ""
    echo "Parameters:"
    echo "  target_path      : Target directory or drive path"
    echo "  interval_seconds : Access interval in seconds (positive integer)"
    exit 1
fi

TARGET_PATH="$1"
INTERVAL_SECONDS="$2"

# Check if target path exists
if [ ! -d "$TARGET_PATH" ]; then
    echo "Error: Directory '$TARGET_PATH' not found."
    echo "Please check if the path is correct and accessible."
    exit 1
fi

echo "========================================"
echo "Drive Sleep Prevention Program (macOS)"
echo "========================================"
echo "Target Path: $TARGET_PATH"
echo "Access Interval: $INTERVAL_SECONDS seconds"
echo ""
echo "Press Ctrl+C to stop the program."
echo "========================================"
echo ""

TEMP_FILE="${TARGET_PATH}/.keepalive_temp.txt"

while true; do
    # Get current time
    CURRENT_TIME=$(date "+%H:%M:%S")
    
    echo "[$CURRENT_TIME] Accessing '$TARGET_PATH'..."
    
    # Keep drive active by creating and deleting temporary file
    if echo "keepalive" > "$TEMP_FILE" 2>/dev/null; then
        rm -f "$TEMP_FILE" 2>/dev/null
        echo "[$CURRENT_TIME] Access completed"
    else
        echo "[$CURRENT_TIME] Warning: Drive access failed"
        # Use directory listing as alternative for read-only drives
        ls "$TARGET_PATH" > /dev/null 2>&1
        echo "[$CURRENT_TIME] Directory query completed as alternative"
    fi
    
    echo ""
    
    # Wait for specified interval
    sleep "$INTERVAL_SECONDS"
done
