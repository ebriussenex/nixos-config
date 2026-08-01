#!/bin/sh
set -eu
WG="$1"
ENDPOINT_IP=$(wg show "$WG" endpoints 2>/dev/null | awk -F'[\t:]' '{print $2}')
[ -n "$ENDPOINT_IP" ] && ip route del "$ENDPOINT_IP" 2>/dev/null || true
ip rule del priority 199 2>/dev/null || true
ip rule del priority 200 2>/dev/null || true
ip -6 rule del priority 199 2>/dev/null || true
ip -6 rule del priority 200 2>/dev/null || true
ip route flush table 51820 2>/dev/null || true
ip -6 route flush table 51820 2>/dev/null || true
