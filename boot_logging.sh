#!/usr/bin/env bash
# Project 5: Boot/logging audit and configuration guidance.
# This script is read-only; it does not modify GRUB or system logging configuration.
set -u
LOG="${LOG:-./boot_logging_audit_$(date +%Y%m%d_%H%M%S).txt}"
run(){ echo; echo "### $*"; "$@" 2>&1 || true; }
{
 echo "Linux Boot and Logging Audit — $(date)"
 echo "Host: $(hostname)"
 echo
 echo "### Kernel command line"; cat /proc/cmdline
 run systemctl is-enabled systemd-journald
 run systemctl status systemd-journald --no-pager
 run journalctl -b -p warning --no-pager -n 80
 run systemctl status rsyslog --no-pager
 echo; echo "### GRUB defaults (read-only)"
 if [[ -r /etc/default/grub ]]; then grep -E '^(GRUB_TIMEOUT|GRUB_TIMEOUT_STYLE|GRUB_CMDLINE_LINUX)' /etc/default/grub || true; fi
 echo; echo "### Log rotation policy candidates"
 ls -l /etc/logrotate.d 2>/dev/null || true
 echo; echo "### Boot troubleshooting checklist"
 cat <<'EOF'
- At GRUB, select Advanced options and try a previous kernel if a new kernel fails.
- Use recovery mode/emergency target only when needed; inspect journalctl -xb.
- For a failed mount, inspect /etc/fstab and use findmnt --verify.
- Keep a VM snapshot and backup copies before editing /etc/default/grub or /etc/fstab.
- After a reviewed GRUB change, regenerate configuration with the distribution's supported command
  (Ubuntu/Debian: update-grub; many RHEL-family systems: grub2-mkconfig -o appropriate grub.cfg).
EOF
} | tee "$LOG"
echo "Audit saved to $LOG"
