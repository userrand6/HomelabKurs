#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "Bitte als root oder mit sudo ausführen." >&2
  exit 1
fi

echo "Entferne Kurs-Cache-Konfiguration..."

# APT-Cache entfernen
rm -f /etc/apt/apt.conf.d/00kurs-cache /usr/local/bin/kurs-apt-proxy

# Docker-Cache entfernen
if systemctl list-unit-files kurs-docker-proxy.service >/dev/null 2>&1; then
  systemctl disable --now kurs-docker-proxy.service >/dev/null 2>&1 || true
fi
rm -f /etc/systemd/system/kurs-docker-proxy.service
rm -f /etc/systemd/system/docker.service.d/kurs-cache.conf
rm -f /usr/local/bin/kurs-docker-proxy-env /run/docker-kurs-proxy.env

# Kurs-CA-Zertifikat entfernen
if [ -f /usr/local/share/ca-certificates/kurs-docker-cache.crt ]; then
  rm -f /usr/local/share/ca-certificates/kurs-docker-cache.crt
  update-ca-certificates --fresh >/dev/null 2>&1 || true
fi

systemctl daemon-reload >/dev/null 2>&1 || true
if systemctl is-active --quiet docker; then
  systemctl restart docker
fi

rm -f /usr/local/bin/kurs-cache-off

echo "Fertig: APT-, Docker-Proxy und Kurs-CA wurden sauber entfernt."
