#!/usr/bin/env bash
# Redirige le port 8080 de la plateforme vers la machine donnee en parametre
set -eu
pkill -f "0.0.0.0:8080" || true
sleep 1
ssh -fN -o ExitOnForwardFailure=yes -L 0.0.0.0:8080:localhost:80 root@"$1" > /dev/null 2>&1
