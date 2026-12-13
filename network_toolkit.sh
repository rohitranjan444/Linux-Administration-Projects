#!/usr/bin/env bash
# Project 2: Network Troubleshooting Toolkit (read-only diagnostics)
set -u
LOG_FILE="${LOG_FILE:-./net_troubleshoot.log}"
log(){ printf '[%s] %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG_FILE"; }
has(){ command -v "$1" >/dev/null 2>&1; }
check_connectivity(){
  read -r -p "Host/IP to ping [8.8.8.8]: " host; host="${host:-8.8.8.8}"
  if has ping; then ping -c 4 -W 2 "$host" 2>&1 | tee -a "$LOG_FILE"; else log "ping is not installed"; fi
}
check_dns(){
  read -r -p "Domain to resolve [example.com]: " domain; domain="${domain:-example.com}"
  if has dig; then dig +time=2 +tries=1 "$domain" 2>&1 | tee -a "$LOG_FILE"
  elif has nslookup; then nslookup "$domain" 2>&1 | tee -a "$LOG_FILE"
  else log "Neither dig nor nslookup is installed"; fi
}
show_ip(){ if has ip; then ip -brief address 2>&1 | tee -a "$LOG_FILE"; else log "ip command unavailable"; fi; }
show_routes(){ if has ip; then ip route 2>&1 | tee -a "$LOG_FILE"; else log "ip command unavailable"; fi; }
trace_route(){
  read -r -p "Destination [example.com]: " dest; dest="${dest:-example.com}"
  if has traceroute; then traceroute -m 12 -w 2 "$dest" 2>&1 | tee -a "$LOG_FILE"
  elif has tracepath; then tracepath "$dest" 2>&1 | tee -a "$LOG_FILE"
  else log "Install traceroute or tracepath to use this option"; fi
}
ports(){
  if has ss; then ss -tulpen 2>&1 | tee -a "$LOG_FILE"
  elif has netstat; then netstat -tulpen 2>&1 | tee -a "$LOG_FILE"
  else log "Neither ss nor netstat is installed"; fi
}
firewall(){
  if has ufw; then sudo ufw status verbose 2>&1 | tee -a "$LOG_FILE"
  elif has firewall-cmd; then sudo firewall-cmd --state 2>&1 | tee -a "$LOG_FILE"
  elif has iptables; then sudo iptables -S 2>&1 | tee -a "$LOG_FILE"
  else log "No supported firewall utility found"; fi
}
full_audit(){ log "Starting full diagnostic"; show_ip; show_routes; check_connectivity; check_dns; ports; firewall; log "Full diagnostic completed"; }
while true; do
cat <<'MENU'
===== Network Troubleshooting Toolkit =====
1) Test connectivity (ping)
2) Check DNS (dig/nslookup)
3) Show IP configuration
4) Show routing table
5) Trace route
6) Show listening ports
7) Show firewall status
8) Run full audit
0) Exit
MENU
read -r -p "Choice: " c
case "$c" in 1) check_connectivity;; 2) check_dns;; 3) show_ip;; 4) show_routes;; 5) trace_route;; 6) ports;; 7) firewall;; 8) full_audit;; 0) exit 0;; *) echo "Invalid choice";; esac
done
