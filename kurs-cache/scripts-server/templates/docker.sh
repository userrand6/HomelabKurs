#!/usr/bin/env bash
set -euo pipefail

CACHE_HOST="__CACHE_HOST__"
PROXY_PORT="3128"
SCRIPT_PORT="8080"

if [ "$(id -u)" -ne 0 ]; then
  echo "Bitte als root oder mit sudo ausführen." >&2
  exit 1
fi

if ! systemctl cat docker.service >/dev/null 2>&1; then
  echo "Fehler: docker.service wurde nicht gefunden. Bitte zuerst Docker installieren." >&2
  exit 1
fi

# 1. Kurs-CA-Zertifikat laden und systemweit vertrauen
echo "Lade Kurs-Cache-CA von http://${CACHE_HOST}:${PROXY_PORT}/ca.crt ..."
curl -fsSL "http://${CACHE_HOST}:${PROXY_PORT}/ca.crt" -o /usr/local/share/ca-certificates/kurs-docker-cache.crt
update-ca-certificates

# 2. Boot-Time Auto-Detect-Skript: setzt Proxy-Env nur, wenn der Kurs-Cache erreichbar ist
cat << EOF > /usr/local/bin/kurs-docker-proxy-env
#!/usr/bin/env bash
set -euo pipefail
ENV_FILE="/run/docker-kurs-proxy.env"
if timeout 0.5 bash -c "exec 3<>/dev/tcp/${CACHE_HOST}/${PROXY_PORT}" 2>/dev/null; then
  cat << 'PROXYEOF' > "\$ENV_FILE"
HTTP_PROXY=http://${CACHE_HOST}:${PROXY_PORT}
HTTPS_PROXY=http://${CACHE_HOST}:${PROXY_PORT}
NO_PROXY=localhost,127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,100.64.0.0/10,.local,.home.arpa
PROXYEOF
else
  : > "\$ENV_FILE"
fi
EOF
chmod 0755 /usr/local/bin/kurs-docker-proxy-env

# 3. Systemd-Unit vor docker.service
cat << 'EOF' > /etc/systemd/system/kurs-docker-proxy.service
[Unit]
Description=Kurs-Cache Docker Proxy Auto-Detect
After=network-online.target
Wants=network-online.target
Before=docker.service

[Service]
Type=oneshot
ExecStart=/usr/local/bin/kurs-docker-proxy-env
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF

# 4. Docker-Service Drop-in
mkdir -p /etc/systemd/system/docker.service.d
cat << 'EOF' > /etc/systemd/system/docker.service.d/kurs-cache.conf
[Unit]
Wants=kurs-docker-proxy.service
After=kurs-docker-proxy.service

[Service]
EnvironmentFile=-/run/docker-kurs-proxy.env
EOF

# 5. Cleanup-Befehl lokal hinterlegen (für Tag 4)
curl -fsSL "http://${CACHE_HOST}:${SCRIPT_PORT}/off.sh" -o /usr/local/bin/kurs-cache-off && chmod 0755 /usr/local/bin/kurs-cache-off || true

systemctl daemon-reload
systemctl enable kurs-docker-proxy.service >/dev/null
systemctl restart kurs-docker-proxy.service
systemctl restart docker

if docker info 2>/dev/null | grep -q "${CACHE_HOST}:${PROXY_PORT}"; then
  echo "OK: Docker-Cache (docker.io + ghcr.io + lscr.io + quay.io) ist aktiv!"
else
  echo "Hinweis: Proxy wurde eingerichtet, aber ${CACHE_HOST}:${PROXY_PORT} war gerade nicht erreichbar (Docker nutzt direktes Internet)."
fi
echo "Wichtig für Tag 4 (entfernt auch das Kurs-CA-Zertifikat): sudo kurs-cache-off"
