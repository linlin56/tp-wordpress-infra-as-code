#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"

# Identifiants et mots de passe : donnes par Semaphore, sinon lus hors du depot
[ -n "${OPENNEBULA_PASSWORD:-}" ] || source /root/.tofu-opennebula
[ -n "${BASE_MDP:-}" ] || source /root/.wordpress-secrets

# 1. Creer la machine
tofu init
tofu apply -auto-approve

# 2. Ecrire l'inventaire
./inventaire.sh

# 3. Installer WordPress
ansible-playbook wordpress.yml

# 4. Controler le site
./controle.sh
