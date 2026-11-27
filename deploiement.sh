#!/usr/bin/env bash
set -eu
OPTIONS="-o StrictHostKeyChecking=accept-new -o ConnectTimeout=3"

if [ $# -lt 1 ]; then
  echo "ERREUR : template manquant. Usage : $0 <templateid> [delai]" >&2
  exit 2
fi
TEMPLATE="$1"
DELAI="${2:-120}"

# message sur la sortie d'erreur, puis sortie avec le code
erreur() {
  echo "ERREUR $1 : $2" >&2
  exit "$3"
}
creer() {
  sudo -u oneadmin onetemplate instantiate "$TEMPLATE" --name "$1" |
  awk '{print $3}'
}
etat() {
  sudo -u oneadmin onevm list --csv | awk -F, -v id="$1" '$1==id {print $5}'
}
adresse() {
  sudo -u oneadmin onevm show "$1" | grep ETH0_IP= | cut -d'"' -f2
}

if ! sudo -u oneadmin onetemplate show "$TEMPLATE" > /dev/null 2>&1; then
  erreur web-01 "template $TEMPLATE introuvable" 3
fi

for nom in web-01 web-02; do
  id=$(creer "$nom")
  if [ -z "$id" ]; then
    erreur "$nom" "creation impossible" 3
  fi
  echo "$nom : machine $id creee"

  t=0
  until [ "$(etat "$id")" = "runn" ]; do
    if [ "$t" -ge "$DELAI" ]; then
      erreur "$nom" "pas runn apres ${DELAI}s" 4
    fi
    sleep 2; t=$((t + 2))
  done
  ip=$(adresse "$id")
  echo "$nom : demarree, adresse $ip"

  # oublie la cle d'une ancienne machine qui avait la meme adresse
  ssh-keygen -R "$ip" > /dev/null 2>&1 || true

  t=0
  until ssh $OPTIONS root@"$ip" true 2> /dev/null; do
    if [ "$t" -ge "$DELAI" ]; then
      erreur "$nom" "SSH ne repond pas apres ${DELAI}s" 5
    fi
    sleep 2; t=$((t + 2))
  done
  echo "$nom : SSH repond"

  ssh $OPTIONS root@"$ip" "hostnamectl set-hostname $nom" ||
    erreur "$nom" "hostnamectl a echoue" 6
  ssh $OPTIONS root@"$ip" "echo 'Site de $nom' > /var/www/html/index.html" ||
    erreur "$nom" "ecriture de index.html a echoue" 6
  t=0
  until curl -s -o /dev/null http://"$ip"/; do
    if [ "$t" -ge "$DELAI" ]; then
      erreur "$nom" "serveur web muet apres ${DELAI}s" 6
    fi
    sleep 2; t=$((t + 2))
  done
  echo "$nom : le serveur web repond"

  echo "$nom $id $ip" >> machines.txt

  if ssh $OPTIONS root@"$ip" "ping -c 1 -W 2 deb.debian.org" &> /dev/null; then
    ssh $OPTIONS root@"$ip" "apt-get update -qq" &> /dev/null ||
      erreur "$nom" "apt-get update a echoue" 6
    ssh $OPTIONS root@"$ip" "apt-get install -y -qq tree htop" &> /dev/null ||
      erreur "$nom" "apt-get install a echoue" 6
    echo "$nom : outils installes"
  else
    echo "$nom : pas d'acces a Internet, outils non installes"
  fi
done
