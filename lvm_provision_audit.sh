#!/usr/bin/env bash
# Project 4: LVM provisioning/extension demonstration.
# SAFETY: destructive disk operations are intentionally NOT automated.
set -Eeuo pipefail
need_root(){ [[ $EUID -eq 0 ]] || { echo "Run with sudo."; exit 1; }; }
show_state(){
  echo "=== Block devices ==="; lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
  echo; echo "=== PVs ==="; pvs || true
  echo; echo "=== VGs ==="; vgs || true
  echo; echo "=== LVs ==="; lvs || true
}
plan(){
cat <<'EOF'
SAFE LVM WORKFLOW (replace placeholders only after identifying a dedicated EMPTY test disk):
1. lsblk -f
2. sudo fdisk -l
3. Create a partition on a disposable virtual disk using fdisk (e.g. /dev/sdb1).
4. sudo pvcreate /dev/sdb1
5. sudo vgcreate vg_lab /dev/sdb1
6. sudo lvcreate -L 2G -n lv_data vg_lab
7. sudo mkfs.ext4 /dev/vg_lab/lv_data
8. sudo mkdir -p /mnt/lvm_lab
9. sudo mount /dev/vg_lab/lv_data /mnt/lvm_lab
10. sudo lvextend -L +1G /dev/vg_lab/lv_data
11. sudo resize2fs /dev/vg_lab/lv_data
12. Verify with df -hT, pvs, vgs, lvs, lsblk.
Do not run pvcreate/fdisk/mkfs against a system disk or a disk containing needed data.
Filesystem shrink is deliberately not automated: it requires unmounting and a filesystem-specific,
carefully ordered procedure. For ext4, shrink the filesystem before reducing the LV.
EOF
}
need_root
case "${1:-}" in
  --status) show_state;;
  --plan|"") plan;;
  *) echo "Usage: sudo $0 [--status|--plan]"; exit 2;;
esac
