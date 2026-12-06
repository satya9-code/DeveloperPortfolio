#!/bin/bash
# Sorts files in a folder into subfolders by extension
# Usage: ./file_organizer.sh <folder>
DIR="${1:-.}"
for f in "$DIR"/*.*; do
  [ -f "$f" ] || continue
  ext="${f##*.}"
  mkdir -p "$DIR/$ext"
  mv "$f" "$DIR/$ext/"
  echo "Moved $(basename "$f") -> $ext/"
done
