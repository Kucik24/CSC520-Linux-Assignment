#!/bin/bash

# file_organizer.sh
# Organizes files inside ~/linux_assignment/ into categorized folders

BASE_DIR=~/linux_assignment

# Create destination folders
mkdir -p "$BASE_DIR/Images"
mkdir -p "$BASE_DIR/Documents"
mkdir -p "$BASE_DIR/Others"

doc_count=0
other_count=0
img_count=0

# Move .txt, .md, .pdf -> Documents/
for file in "$BASE_DIR"/documents/*.txt "$BASE_DIR"/documents/*.md "$BASE_DIR"/documents/*.pdf; do
    if [ -f "$file" ]; then
        mv "$file" "$BASE_DIR/Documents/"
        echo "Moved $(basename "$file") to Documents/"
        ((doc_count++))
    fi
done

# Move .csv, .conf -> Others/
for file in "$BASE_DIR"/documents/*.csv "$BASE_DIR"/documents/*.conf; do
    if [ -f "$file" ]; then
        mv "$file" "$BASE_DIR/Others/"
        echo "Moved $(basename "$file") to Others/"
        ((other_count++))
    fi
done

# Move image files (jpg, png, jpeg, gif) -> Images/
for file in "$BASE_DIR"/documents/*.jpg "$BASE_DIR"/documents/*.png "$BASE_DIR"/documents/*.jpeg "$BASE_DIR"/documents/*.gif; do
    if [ -f "$file" ]; then
        mv "$file" "$BASE_DIR/Images/"
        echo "Moved $(basename "$file") to Images/"
        ((img_count++))
    fi
done

echo ""
echo "=========================================="
echo "Summary of File Organization"
echo "=========================================="
echo "Documents moved : $doc_count"
echo "Others moved    : $other_count"
echo "Images moved    : $img_count"
echo "Total files moved: $((doc_count + other_count + img_count))"
echo "=========================================="
