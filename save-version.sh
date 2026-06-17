#!/usr/bin/env bash

# Script to save resume PDF with version number
# Usage: ./save-version.sh v1

if [ -z "$1" ]; then
  echo "Usage: $0 <version>"
  echo "Example: $0 v1"
  exit 1
fi

VERSION="$1"
SOURCE="result/resume.pdf"
DEST="resume-${VERSION}.pdf"

if [ ! -f "$SOURCE" ]; then
  echo "Error: $SOURCE not found. Run 'nix build' first."
  exit 1
fi

cp "$SOURCE" "$DEST"
echo "✅ Saved resume as $DEST"
