#!/bin/sh
D=${1:-0}
J=${2:-0}
for dev in $(ls /sys/class/net | grep -v '^lo$'); do
  tc qdisc del dev "$dev" root 2>/dev/null
  if [ "$D" != "0" ]; then
    tc qdisc add dev "$dev" root netem delay ${D}ms ${J}ms
  fi
done
echo "delay=${D}ms jitter=${J}ms"
tc qdisc show | grep netem || echo "no delay set"
