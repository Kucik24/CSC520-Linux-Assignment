# CSC520 - Assignment 1: Linux Command

**Course**: CSC520 Principle of Operating System  
**Semester**: 2 2025/2026 (20262)  
**Student**: Ahmad Nazrul Izham Bin Amri  
**Student ID**: 2026138517  
**Class**: 3C1  

---

## Overview

This repository contains all scripts and files produced for Assignment 1 of CSC520,
covering Linux command-line proficiency, file system management, bash scripting,
and system administration tasks.

---

## Repository Structure

---

## Scripts

### 1. system_info.sh
Displays system information including date/time, disk usage, memory usage,
and top 5 processes by CPU. Output is saved to a timestamped log file in logs/.

**Usage:**
```bash
chmod +x system_info.sh
./system_info.sh
```

### 2. file_organizer.sh
Organizes files inside linux_assignment/ into categorized folders:
- .txt, .md, .pdf → Documents/
- .csv, .conf → Others/
- .jpg, .png, .jpeg, .gif → Images/

Prints a summary of files moved at the end.

**Usage:**
```bash
chmod +x file_organizer.sh
./file_organizer.sh
```

### 3. create_student_folders.sh
Reads student_list.txt and automatically creates a folder structure under
student_submissions/, organized by group (Group_1 to Group_15) with each
student's matric number as a subfolder.

**Features:**
- Skips empty or malformed lines
- Replaces spaces in group names with underscores
- Prints summary (total students, groups created)
- Logs all folder creation events with timestamps
- Handles missing input file gracefully

**Usage:**
```bash
chmod +x create_student_folders.sh
./create_student_folders.sh
```

---

## student_list.txt Format

---

## Results

- **Part A**: Directory structure created, file operations completed
- **Part B**: System info gathered, 115 packages upgraded, tools installed
- **Part C**: Bash scripts created with correct permissions (chmod 755)
- **Part D**: 58 students processed, 15 group folders created automatically
