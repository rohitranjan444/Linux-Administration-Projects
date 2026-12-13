#!/usr/bin/env bash
# Project 3: Verify checksum before extracting an archive into a chosen directory.
set -Eeuo pipefail
archive="${1:-}"
if [[ -z "$archive" ]]; then
  read -r -p "Path to .tar.gz archive: " archive
fi
[[ -f "$archive" ]] || { echo "Archive not found."; exit 1; }
[[ -f "$archive.sha256" ]] || { echo "Checksum file not found: $archive.sha256"; exit 1; }
sha256sum --check "$archive.sha256"
read -r -p "Restore destination directory (must be empty or new): " dest
[[ -n "$dest" ]] || { echo "Destination required."; exit 1; }
mkdir -p "$dest"
if [[ -n "$(find "$dest" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
  echo "Destination is not empty. Choose an empty directory."; exit 1
fi
# Show archive paths for review before extraction.
tar -tzf "$archive" | head -n 40
read -r -p "Extract this archive into $dest? Type RESTORE: " confirm
[[ "$confirm" == "RESTORE" ]] || { echo "Cancelled."; exit 0; }
tar --extract --gzip --file="$archive" --directory="$dest" --no-same-owner
echo "Restore completed to: $dest"
