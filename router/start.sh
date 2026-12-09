#!/bin/sh
iptables -t nat -A PREROUTING -p tcp --dport 80 -j DNAT --to-destination 10.77.0.10:3000
iptables -t nat -A POSTROUTING -d 10.77.0.10 -j MASQUERADE
echo "router ready"
exec tail -f /dev/null
