#!/usr/bin/env bash
set -euo pipefail

CACHE_HOST="__CACHE_HOST__"
APT_PORT="3142"
SCRIPT_PORT="8080"

if [ "$(id -u)" -ne 0 ]; then
  echo "Bitte als root oder mit sudo ausführen." >&2
  exit 1
fi

# Auto-Detect-Skript: HTTPS-Repos immer DIRECT, HTTP-Repos nur bei erreichbarem Cache cachen
cat << EOF > /usr/local/bin/kurs-apt-proxy
#!/usr/bin/env bash
URL="\${1:-}"
case "\$URL" in
  https://*)
    echo "DIRECT"
    exit 0
    ;;
esac
if timeout 0.5 bash -c "exec 3<>/dev/tcp/${CACHE_HOST}/${APT_PORT}" 2>/dev/null; then
  echo "http://${CACHE_HOST}:${APT_PORT}"
else
  echo "DIRECT"
fi
EOF
chmod 0755 /usr/local/bin/kurs-apt-proxy

cat << 'EOF' > /etc/apt/apt.conf.d/00kurs-cache
Acquire::http::Proxy-Auto-Detect "/usr/local/bin/kurs-apt-proxy";
EOF

# Cleanup-Befehl lokal hinterlegen (für Tag 4)
curl -fsSL "http://${CACHE_HOST}:${SCRIPT_PORT}/off.sh" -o /usr/local/bin/kurs-cache-off && chmod 0755 /usr/local/bin/kurs-cache-off || true

if timeout 1 bash -c "exec 3<>/dev/tcp/${CACHE_HOST}/${APT_PORT}" 2>/dev/null; then
  echo "OK: APT-Cache aktiv (http://${CACHE_HOST}:${APT_PORT}) mit automatischem Fallback auf DIRECT."
else
  echo "Hinweis: APT-Config ist gesetzt, aber ${CACHE_HOST}:${APT_PORT} war gerade nicht erreichbar (fällt automatisch auf DIRECT zurück)."
fi
echo "Zum späteren Entfernen (Tag 4): kurs-cache-off"
