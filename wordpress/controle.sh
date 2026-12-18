#!/usr/bin/env bash
# Code 0 si la page repond 200 et contient le titre, 1 sinon
cd "$(dirname "$0")" || exit 1

titre=$(grep 'titre:' wordpress.yml | head -1 | cut -d'"' -f2)
adresses=$(tofu output -raw inventaire 2> /dev/null | grep -o 'ansible_host=[0-9.]*' | cut -d= -f2)

if [ -z "$adresses" ]; then
  echo "ERREUR : aucune machine"
  exit 1
fi

for ip in $adresses; do
  code=$(curl -s -m 10 -o /dev/null -w "%{http_code}" "http://$ip/")
  if [ "$code" = "200" ] && curl -s -m 10 "http://$ip/" | grep "<title>" | grep -qF "$titre"; then
    echo "OK : $ip repond 200 et affiche \"$titre\""
  else
    echo "ERREUR : $ip (code $code, titre attendu \"$titre\")"
    exit 1
  fi
done
exit 0
