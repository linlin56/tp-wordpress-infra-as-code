#!/usr/bin/env bash
set -eu
for id in $(sudo -u oneadmin onevm list --csv |
            awk -F, '$4 ~ /^web-/ {print $1}'); do
  echo "Suppression de la machine $id"
  sudo -u oneadmin onevm terminate --hard "$id"
done
rm -f machines.txt
