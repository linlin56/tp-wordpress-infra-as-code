#!/usr/bin/env bash
# Redirige un port de la plateforme vers une machine : ./exposer.sh <ip> <port>
set -eu
ip="$1"
port="$2"
pkill -f "0.0.0.0:$port:" || true
sleep 1
ssh -fN -o ExitOnForwardFailure=yes -o ServerAliveInterval=30 \
  -L "0.0.0.0:$port:localhost:80" root@"$ip" > /dev/null 2>&1
