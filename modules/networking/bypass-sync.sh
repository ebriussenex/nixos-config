#!/bin/sh
set -eu

EXCLUDE=$(wg show interfaces 2>/dev/null | tr ' ' '\n' | sed 's/^/dev /' | paste -sd'|')
EXCLUDE="${EXCLUDE:-dev____none}"

IFACE=$(ip -4 route show default | grep -vE "$EXCLUDE|dev lo" | awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1); exit}')
[ -z "$IFACE" ] && exit 0

GW4=$(ip -4 route show default dev "$IFACE" | awk '{print $3; exit}')
if [ -n "$GW4" ]; then
  nft list set inet bypass_table bypass_v4 2>/dev/null | \
    grep -oP '\d+\.\d+\.\d+\.\d+' | while read -r IP; do
      ip route add "$IP" via "$GW4" dev "$IFACE" 2>/dev/null || true
    done
fi

GW6=$(ip -6 route show default dev "$IFACE" 2>/dev/null | awk '{print $3; exit}')
if [ -n "$GW6" ]; then
  nft list set inet bypass_table bypass_v6 2>/dev/null | \
    grep -oP '[0-9a-f:]{4,}' | while read -r IP; do
      ip -6 route add "$IP" via "$GW6" dev "$IFACE" 2>/dev/null || true
    done
fi

