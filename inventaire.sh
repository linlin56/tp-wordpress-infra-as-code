#!/usr/bin/env bash
set -eu
echo "[web]" > inventaire.ini
awk '{print $1 " ansible_host=" $3}' machines.txt >> inventaire.ini
printf "\n[web:vars]\nansible_user=root\n" >> inventaire.ini
cat inventaire.ini
