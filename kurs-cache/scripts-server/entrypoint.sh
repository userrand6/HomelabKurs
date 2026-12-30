#!/bin/sh
set -eu

if [ -z "${CACHE_HOST:-}" ]; then
  echo "Fehler: CACHE_HOST ist nicht gesetzt." >&2
  exit 1
fi

mkdir -p /srv/www/files

for src in /srv/templates/*; do
  name="$(basename "$src")"
  sed "s|__CACHE_HOST__|${CACHE_HOST}|g" "$src" > "/srv/www/${name}"
done

echo "Kurs-Cache Script-Server bereit auf http://${CACHE_HOST}:8080/"
exec python3 -m http.server 8080 --directory /srv/www
