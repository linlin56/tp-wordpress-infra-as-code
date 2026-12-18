#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
source /root/.tofu-opennebula

# 1. Creer la machine
tofu init
tofu apply -auto-approve

# 2. Ecrire l'inventaire
./inventaire.sh

# Oublier l'ancienne cle SSH si une adresse est reutilisee
for ip in $(grep -o 'ansible_host=[0-9.]*' inventaire.ini | cut -d= -f2); do
  ssh-keygen -R "$ip" > /dev/null 2>&1 || true
done

# 3. Attendre que SSH reponde
ansible wordpress -m ansible.builtin.wait_for_connection

# 4. Installer WordPress
ansible-playbook wordpress.yml

# 5. Controler le site
./controle.sh

# 6. Rendre le site visible sur le reseau de l'ecole
ip=$(grep -o 'ansible_host=[0-9.]*' inventaire.ini | head -1 | cut -d= -f2)
pkill -f "0.0.0.0:8080" || true
ssh -fN -L 0.0.0.0:8080:localhost:80 root@"$ip" > /dev/null 2>&1
echo "Site : http://10.205.90.100:8080"
