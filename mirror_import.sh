#!/bin/bash
# mirror_import.sh
# Usage: run this on a machine with git installed and access to both repos (HTTPS or SSH).
# It will mirror the entire repository (all branches, tags, and history) from andrija313/Embero
# into your repository lukapaderni/Embero. This will overwrite the target repo to match the source.

set -euo pipefail

SRC_REPO="https://github.com/andrija313/Embero.git"
DST_REPO="https://github.com/lukapaderni/Embero.git"

echo "Cloning source repository as bare repo..."
rm -rf Embero.git
git clone --bare "$SRC_REPO" Embero.git

echo "Pushing mirror to destination repository (this will overwrite)..."
cd Embero.git
# Force push all refs (branches, tags)
git push --mirror "$DST_REPO"
cd ..

echo "Cleaning up..."
rm -rf Embero.git

echo "Mirror completed. Your repository lukapaderni/Embero now contains the full history and content from andrija313/Embero."
