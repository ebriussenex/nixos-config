#!/bin/sh
IFACE="$1"
ACTION="$2"

WG_IFACES=$(wg show interfaces 2>/dev/null || true)
for WG in $WG_IFACES; do
  [ "$IFACE" = "$WG" ] && exit 0
done

case "$IFACE" in
  lo|docker*|veth*|virbr*) exit 0 ;;
esac

case "$ACTION" in
  up|dhcp4-change)
    GW=$(ip -4 route show default dev "$IFACE" | awk '{print $3; exit}')
    [ -z "$GW" ] && exit 0

    for WG in $WG_IFACES; do
      ENDPOINT_IP=$(wg show "$WG" endpoints 2>/dev/null | awk -F'[\t:]' '{print $2}')
      [ -n "$ENDPOINT_IP" ] && ip route replace "$ENDPOINT_IP" via "$GW" dev "$IFACE" || true
    done

    systemctl start bypass-sync.service || true
    ;;
esac
