#!/bin/bash

# 1. Define the log file path
LOG_FILE="system_check_output.log"

# 2. Run the Python script and redirect its output to the log file
echo "Starting Python system check..."
python3 check_system.py > $LOG_FILE

# 3. Check the exit status of the Python script
if [ $? -eq 0 ]; then
    echo "Python script ran successfully. Output logged to $LOG_FILE"
else
    echo "Error: Python script failed."
fi
