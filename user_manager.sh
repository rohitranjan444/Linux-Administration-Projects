#!/usr/bin/env bash
# Project 1: Automated User Management
# Run with sudo. Creates/manages local users and groups; use only on a test VM.
set -Eeuo pipefail
LOG_FILE="${LOG_FILE:-./user_mgmt.log}"
REPORT_DIR="${REPORT_DIR:-./reports}"
mkdir -p "$REPORT_DIR"
log(){ local msg="$*"; printf '[%s] %s\n' "$(date '+%F %T')" "$msg" | tee -a "$LOG_FILE"; logger -t UserMgmtScript -- "$msg" 2>/dev/null || true; }
need_root(){ if [[ $EUID -ne 0 ]]; then echo "Run with: sudo $0"; exit 1; fi; }
valid_user(){ [[ "$1" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]]; }
pause(){ read -r -p "Press Enter to continue..."; }
create_user(){
  read -r -p "Username: " u; valid_user "$u" || { echo "Invalid username."; return; }
  if id "$u" &>/dev/null; then echo "User already exists."; return; fi
  read -r -p "Primary group (blank = same as username): " g
  if [[ -n "$g" ]]; then
    getent group "$g" >/dev/null || { echo "Group does not exist; create it first."; return; }
    useradd -m -s /bin/bash -g "$g" "$u"
  else useradd -m -s /bin/bash "$u"; fi
  log "Created user $u"
  read -r -p "Set password now? (y/N): " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then passwd "$u"; fi
}
create_group(){
  read -r -p "Group name: " g
  [[ "$g" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]] || { echo "Invalid group name."; return; }
  getent group "$g" >/dev/null && { echo "Group already exists."; return; }
  groupadd "$g"; log "Created group $g"
}
add_to_group(){
  read -r -p "Username: " u; id "$u" >/dev/null 2>&1 || { echo "No such user."; return; }
  read -r -p "Existing group: " g; getent group "$g" >/dev/null || { echo "No such group."; return; }
  usermod -aG "$g" "$u"; log "Added $u to supplementary group $g"
}
set_password_policy(){
  read -r -p "Username: " u; id "$u" >/dev/null 2>&1 || { echo "No such user."; return; }
  read -r -p "Maximum password age in days (e.g. 90): " days
  [[ "$days" =~ ^[1-9][0-9]{0,3}$ ]] || { echo "Enter 1-9999."; return; }
  chage -M "$days" -W 7 "$u"; log "Set password max age $days days for $u"
}
permissions(){
  read -r -p "Existing path: " p; [[ -e "$p" ]] || { echo "Path not found."; return; }
  read -r -p "Owner (blank to keep): " owner
  read -r -p "Group (blank to keep): " group
  read -r -p "Octal mode (e.g. 750; blank to keep): " mode
  [[ -z "$owner" && -z "$group" ]] || chown -R "${owner:-}:${group:-}" "$p"
  if [[ -n "$mode" ]]; then [[ "$mode" =~ ^[0-7]{3,4}$ ]] || { echo "Invalid mode."; return; }; chmod -R "$mode" "$p"; fi
  log "Updated permissions for $p"
}
delete_user(){
  read -r -p "Username to delete: " u; id "$u" >/dev/null 2>&1 || { echo "No such user."; return; }
  echo "This removes the account. Home removal is a separate choice."
  read -r -p "Delete home directory too? (y/N): " home
  read -r -p "Type DELETE to confirm: " confirm
  [[ "$confirm" == "DELETE" ]] || { echo "Cancelled."; return; }
  if [[ "$home" =~ ^[Yy]$ ]]; then userdel -r "$u"; else userdel "$u"; fi
  log "Deleted user $u (home removal choice: $home)"
}
report(){
  local out="$REPORT_DIR/user_activity_$(date +%Y%m%d_%H%M%S).txt"
  { echo "User Activity Report — $(date)"; echo; echo "Active sessions:"; who; echo; echo "Recent logins:"; last -n 20; echo; echo "Human accounts (UID >= 1000):"; awk -F: '$3>=1000 && $3<60000 {printf "%-20s UID=%s HOME=%s SHELL=%s\n",$1,$3,$6,$7}' /etc/passwd; echo; echo "Recent local audit log:"; tail -n 100 "$LOG_FILE" 2>/dev/null || true; } > "$out"
  log "Generated report $out"; echo "Saved: $out"
}
need_root
while true; do
  cat <<'MENU'
===== Automated User Management =====
1) Create user
2) Create group
3) Add user to supplementary group
4) Set password aging policy
5) Manage path ownership/permissions
6) Delete user
7) Generate activity report
0) Exit
MENU
  read -r -p "Choice: " c
  case "$c" in
    1) create_user;; 2) create_group;; 3) add_to_group;; 4) set_password_policy;;
    5) permissions;; 6) delete_user;; 7) report;; 0) exit 0;;
    *) echo "Invalid choice.";;
  esac
done
