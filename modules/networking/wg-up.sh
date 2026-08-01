#!/bin/sh
set -eu
WG="$1"
wg set "$WG" fwmark 0xca6c
IFACE=$(ip -4 route show default | grep -v "dev $WG" | awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1); exit}')
GW=$(ip -4 route show default dev "$IFACE" | awk '{print $3; exit}')
ENDPOINT_IP=$(wg show "$WG" endpoints | awk -F'[\t:]' '{print $2}')
ip route replace "$ENDPOINT_IP" via "$GW" dev "$IFACE"
ip route replace default dev "$WG" table 51820
ip -6 route replace default dev "$WG" table 51820 2>/dev/null || true
ip rule del priority 199 2>/dev/null || true
ip rule del priority 200 2>/dev/null || true
ip -6 rule del priority 199 2>/dev/null || true
ip -6 rule del priority 200 2>/dev/null || true
ip rule add lookup main suppress_prefixlength 0 priority 199
ip rule add not fwmark 0xca6c lookup 51820 priority 200
ip -6 rule add lookup main suppress_prefixlength 0 priority 199
ip -6 rule add not fwmark 0xca6c lookup 51820 priority 200
