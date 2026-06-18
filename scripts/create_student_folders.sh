#!/bin/bash

# create_student_folders.sh
# Reads student_list.txt and creates Group/Matric folder structure
# under ~/linux_assignment/student_submissions/

BASE_DIR=~/linux_assignment
INPUT_FILE="$BASE_DIR/student_list.txt"
OUTPUT_DIR="$BASE_DIR/student_submissions"
LOG_FILE="$BASE_DIR/logs/folder_creation.log"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file '$INPUT_FILE' not found. Please place student_list.txt inside ~/linux_assignment/"
    exit 1
fi

# Create output directory and logs directory if not exist
mkdir -p "$OUTPUT_DIR"
mkdir -p "$BASE_DIR/logs"

# Initialize counters and tracking arrays
total_students=0
declare -A groups_seen

# Start log file
echo "===== Folder Creation Log - $(date) =====" >> "$LOG_FILE"

# Read the input file line by line
while IFS=',' read -r matric group || [ -n "$matric" ]; do

    # Trim leading/trailing whitespace
    matric=$(echo "$matric" | xargs)
    group=$(echo "$group" | xargs)

    # Skip empty or malformed lines
    if [ -z "$matric" ] || [ -z "$group" ]; then
        echo "Skipping malformed line: '$matric,$group'" >> "$LOG_FILE"
        continue
    fi

    # Replace spaces in group name with underscores
    group_folder=$(echo "$group" | tr ' ' '_')

    # Create Group folder
    group_path="$OUTPUT_DIR/$group_folder"
    mkdir -p "$group_path"

    # Create Matric subfolder inside Group folder
    matric_path="$group_path/$matric"
    mkdir -p "$matric_path"

    # Log the creation
    echo "$(date '+%Y-%m-%d %H:%M:%S') - Created $group_folder/$matric" >> "$LOG_FILE"

    # Track unique groups
    groups_seen["$group_folder"]=1

    ((total_students++))

done < "$INPUT_FILE"

# Build summary
group_count=${#groups_seen[@]}
group_list=$(printf '%s\n' "${!groups_seen[@]}" | sort -V)

# Print summary to terminal
echo "=========================================="
echo "Folder Creation Summary"
echo "=========================================="
echo "Total students processed : $total_students"
echo "Number of groups created  : $group_count"
echo "List of groups created    :"
echo "$group_list"
echo "=========================================="

# Append summary to log file
{
echo ""
echo "----- Summary -----"
echo "Total students processed : $total_students"
echo "Number of groups created  : $group_count"
echo "List of groups created    :"
echo "$group_list"
echo "===================================="
echo ""
} >> "$LOG_FILE"

echo "Log saved to: $LOG_FILE"
