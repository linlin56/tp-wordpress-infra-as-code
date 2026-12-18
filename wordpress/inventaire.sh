#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
echo "[wordpress]" > inventaire.ini
tofu output -raw inventaire >> inventaire.ini
printf "\n[wordpress:vars]\nansible_user=root\n" >> inventaire.ini
# ça c'est parce que la machine est neuve et que je n'ai pas encore accepté sa clé SSH
echo "ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'" >> inventaire.ini

# Oublier l'ancienne cle SSH si une adresse est reutilisee
for ip in $(grep -o 'ansible_host=[0-9.]*' inventaire.ini | cut -d= -f2); do
  ssh-keygen -R "$ip" > /dev/null 2>&1 || true
done

cat inventaire.ini
