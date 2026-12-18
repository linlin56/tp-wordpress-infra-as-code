#!/usr/bin/env bash
set -eu
echo "[wordpress]" > inventaire.ini
tofu output -raw inventaire >> inventaire.ini
printf "\n[wordpress:vars]\nansible_user=root\n" >> inventaire.ini
# ça c'est parce que la machine est neuve et que je n'ai pas encore accepté sa clé SSH
echo "ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'" >> inventaire.ini
cat inventaire.ini
