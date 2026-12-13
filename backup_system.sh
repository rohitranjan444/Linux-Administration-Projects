#!/usr/bin/env bash
# Project 3: Full/incremental backup using tar, gzip, SHA-256 and cron
set -Eeuo pipefail
BASE_DIR="${BASE_DIR:-$HOME/linux_project_backups}"
SOURCE_DIR="${1:-$HOME/Documents}"
MODE="${2:-full}"
mkdir -p "$BASE_DIR"/{full,incremental,meta,logs}
LOG="$BASE_DIR/logs/backup.log"
SNAR="$BASE_DIR/meta/backup.snar"
log(){ printf '[%s] %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG"; }
[[ -d "$SOURCE_DIR" ]] || { echo "Source directory does not exist: $SOURCE_DIR" >&2; exit 1; }
stamp="$(date +%Y%m%d_%H%M%S)"
case "$MODE" in
 full)
   rm -f "$SNAR"
   out="$BASE_DIR/full/full_${stamp}.tar.gz"
   tar --create --gzip --file="$out" --listed-incremental="$SNAR" --directory="$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
   ;;
 incremental)
   [[ -f "$SNAR" ]] || { echo "No snapshot metadata. Run a full backup first." >&2; exit 1; }
   out="$BASE_DIR/incremental/incremental_${stamp}.tar.gz"
   tar --create --gzip --file="$out" --listed-incremental="$SNAR" --directory="$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
   ;;
 *) echo "Usage: $0 [source-directory] [full|incremental]"; exit 2;;
esac
sha256sum "$out" > "$out.sha256"
log "$MODE backup created: $out"
echo "Backup: $out"
echo "Checksum: $out.sha256"
