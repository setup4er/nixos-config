#!/usr/bin/env bash
# /etc/nixos/configs/waybar/scripts/netinfo.sh
set -u

pubfile="/tmp/waybar_pubip"
now=$(date +%s)

if [[ ! -s "$pubfile" ]] || [[ $(( now - $(stat -c %Y "$pubfile" 2>/dev/null || echo 0) )) -gt 300 ]]; then
    if command -v curl >/dev/null 2>&1; then
        curl -s --max-time 2 https://api.ipify.org > "$pubfile" 2>/dev/null || true
    elif command -v wget >/dev/null 2>&1; then
        wget -qO- --timeout=2 https://api.ipify.org > "$pubfile" 2>/dev/null || true
    fi
fi
pubip=$(cat "$pubfile" 2>/dev/null | tr -d '\n')
[[ -z "$pubip" ]] && pubip="N/A"

iface=$(ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="dev"){print $(i+1); exit}}')
[[ -z "$iface" || "$iface" == "lo" ]] && iface="none"

rx=0; tx=0
if [[ "$iface" != "none" ]]; then
    read -r rx tx < <(awk -v dev="$iface:" '$1==dev {print $2, $10}' /proc/net/dev 2>/dev/null)
    rx=${rx:-0}; tx=${tx:-0}
fi

state="/tmp/waybar_net_state"
prev_iface=""; prev_rx=0; prev_tx=0; prev_time=0
if [[ -f "$state" ]]; then
    read -r prev_iface prev_rx prev_tx prev_time < "$state"
fi
[[ "$prev_iface" != "$iface" ]] && { prev_rx=0; prev_tx=0; prev_time=0; }

dt=$(( now - prev_time ))
[[ $dt -le 0 ]] && dt=1

drx=$(( (rx - prev_rx) / dt ))
dtx=$(( (tx - prev_tx) / dt ))
[[ $drx -lt 0 ]] && drx=0
[[ $dtx -lt 0 ]] && dtx=0
echo "$iface $rx $tx $now" > "$state"

fmt() {
    local b=$1
    if (( b >= 1073741824 )); then awk -v b="$b" 'BEGIN{printf "%.1fG", b/1073741824}'
    elif (( b >= 1048576 )); then awk -v b="$b" 'BEGIN{printf "%.1fM", b/1048576}'
    elif (( b >= 1024 )); then awk -v b="$b" 'BEGIN{printf "%.1fK", b/1024}'
    else printf "%sB" "$b"; fi
}
down=$(fmt $drx)
up=$(fmt $dtx)

text="󰖟  ↓${down}/s ↑${up}/s"
tooltip="Public IP: ${pubip}\\n↓ ${down}/s  ↑ ${up}/s\\nInterface: ${iface}"

printf '{"text":"%s","tooltip":"%s","class":"netinfo"}\n' "$text" "$tooltip"
