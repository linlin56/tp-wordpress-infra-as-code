#!/usr/bin/env bash
set -u
while read nom id ip; do
  if ping -c 1 -W 2 "$ip" > /dev/null; then
    echo "$nom : ping OK"
  else
    echo "$nom : ping en echec"
  fi
  echo "$nom : page $(curl -s http://"$ip"/)"
  echo "$nom : nom d'hote $(ssh -n -o ConnectTimeout=3 root@"$ip" hostname)"
done < machines.txt
