#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"

# Identifiants et mots de passe, hors du depot
source /root/.tofu-opennebula
source /root/.wordpress-secrets

# 1. Creer la machine
tofu init
tofu apply -auto-approve

# 2. Ecrire l'inventaire
./inventaire.sh

# 3. Installer WordPress
ansible-playbook wordpress.yml

# 4. Controler le site
./controle.sh
echo "Site : http://10.205.90.100:8080"
