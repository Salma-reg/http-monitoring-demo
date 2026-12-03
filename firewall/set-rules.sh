#!/bin/sh
N=${1:-0}
{
  echo "*filter"
  echo ":INPUT ACCEPT [0:0]"
  echo ":FORWARD ACCEPT [0:0]"
  echo ":OUTPUT ACCEPT [0:0]"
  i=0
  while [ "$i" -lt "$N" ]; do
    echo "-A INPUT -s 10.99.$((i / 250)).$((i % 250 + 1)) -j DROP"
    i=$((i + 1))
  done
  echo "COMMIT"
} | iptables-restore
echo "Rules in INPUT chain: $(iptables -S INPUT | grep -c '^-A')"
