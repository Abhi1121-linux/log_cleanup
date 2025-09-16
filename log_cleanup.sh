#!/bin/bash

#============================================================================

#Purpose:This script is going to delete the log file odler than 30 days 
#Script:Safe log cleanup
#Author:Abhishek

#============================================================================

#step 1 : Define the directory containing logs and other variables
LOG_DIR="/var/log/syslog"
DAYS=30

#step 2 : Show which files will be deleted 
echo "==========================================="
echo " Step 1: Showing log files older than $DAYS days"
echo "==========================================="
find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS

echo ""
echo "These are the files that would be deleted."
read -p "Do you want to proceed with deletion? (y/n): " CHOICE

#step 3: proceed only if user agrees 
if [[ "$CHOICE" != "y" ]]; then
	echo " Deletion cancelled. No files we removed. "
	exit 0
fi

#step 4: Delete old log files 

echo ""
echo "========================================================="
echo "   Step 2: Deleting old log files..."
echo "========================================================="
find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS -exec rm -f {} \;

#step 5: Check if deletion was successful
if [ $? -eq 0 ]; then
	echo " ✅ Log cleanup completed successfully."
else
	echo " ❌ Log cleanup failed. Check permissions or paths."
fi

