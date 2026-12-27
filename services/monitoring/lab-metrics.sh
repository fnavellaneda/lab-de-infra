#!/bin/sh
mkdir -p /var/prometheus
{
echo "lab_ospf_full $(vtysh -c 'show ip ospf neighbor' 2>/dev/null | grep -c Full)"
echo "lab_bgp_up $(vtysh -c 'show bgp summary' 2>/dev/null | awk '$1 ~ /^10\./ && $10 ~ /^[0-9]+$/' | wc -l)"
ts=$(wg show wg0 latest-handshakes 2>/dev/null | awk '{print $2}')
[ -n "$ts" ] && echo "lab_wg_handshake_age $(( $(date +%s) - ts ))"
} > /tmp/lab.tmp
mv /tmp/lab.tmp /var/prometheus/lab.prom
