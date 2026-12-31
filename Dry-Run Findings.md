# Dry-Run Findings: Freies Arbeiten Compose Files

**Test Date:** 2026-12-31
**Target Host:** `marek@10.27.90.3` (`test1`)
**OS / Kernel:** Debian 13 (cloud amd64), `6.12.123+deb13-cloud-amd64`
**Docker / Compose:** Docker `29.10.2` / Docker Compose `v5.8.1` (no `/etc/docker/daemon.json`)
**Resources:** 5.6 GiB RAM, 0 B Swap, 32G disk (29G free at baseline)
**User:** `marek` (uid 1000, gid 1000, groups include `sudo`, `docker`)
**Baseline State:** `/opt/stacks/opencloud` running (`127.0.0.1:9200->9200/tcp`), `tailscale serve` proxying `https://test1.feist-fujita.ts.net -> http://localhost:9200`. `systemd-resolved` listening on `127.0.0.53:53` and `127.0.0.54:53` (TCP + UDP).

> Scope: No existing course `.md` files were modified during this dry run. Each test stack (except OpenCloud) was torn down with `docker compose down --rmi all -v` and its directory removed immediately after inspection.

## Summary Table

| # | Stack | Source File | Status | Port(s) | Image Size | RAM Usage | Key Findings |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | OpenCloud | `Opencloud.md` | ✅ Pass | `127.0.0.1:9200` | 263 MB | 99 MiB | Matches doc verbatim; HTTP 200 on localhost & Tailscale HTTPS. Minor: noisy `init` log on restart. |
| 2 | Uptime Kuma | `Uptime Kuma & Updates.md` | ✅ Pass | `3001` | 724 MB | 137 MiB | Healthy in 15s, HTTP 302→200 on localhost & LAN. Minor: `./data` is `root:root`; `:1` pins v1 (v2 available). |
| 3 | Vaultwarden | `Vaultwarden.md` | ✅ Pass | `127.0.0.1:8080` | 460 MB | 8 MiB | HTTP 200 on localhost & Tailscale `:8443`; LAN refused as intended; `SIGNUPS_ALLOWED` recreate clean. Minor: `./vw-data` is `root:root`; `DOMAIN` unset. |
| 4 | Homepage | `Homepage.md` | ⚠️ Partial | `3000` | 404 MB | 103 MiB | HTTP 200 on localhost & LAN. `./config` created as `root:root` (cannot create new files without `sudo`/pre-`mkdir`); `services.yaml` only generated on first HTTP hit. Port `3000` collides with AdGuard setup. |
| 5 | Syncthing | `Syncthing.md` | ✅ Pass | `8384`, `22000`, `21027` | 74 MB | 29 MiB | Fast (4.2s), `./data` auto-chowned to `marek:marek`, HTTP 200 on localhost & LAN. Minor noisy `xdg-open` & UDP buffer logs; unauthenticated GUI briefly on `0.0.0.0:8384`. |
| 6 | AdGuard Home | `AdGuard Home & Pi-hole.md` | ❌ Fail (verbatim) / ✅ with IP bind | `53`, `3000`, `8081` | 115 MB | 21 MiB | **Port 53 conflict** with `systemd-resolved` (`address already in use`). Works when bound to host IP (`<IP>:53:53`). Port `3000` collides with Homepage. |
| 7 | Pi-hole v6 | `AdGuard Home & Pi-hole.md` | ❌ Fail (verbatim) / ✅ with IP bind | `53`, `8081` | 149 MB | 9 MiB | **Port 53 conflict** with `systemd-resolved` (`address already in use`). Works when bound to host IP; DNS (`rcode=0`) & `/admin` HTTP 200 OK. Minor `CAP_SYS_NICE`/`CAP_SYS_TIME` warnings. |
| 8 | Jellyfin | `Jellyfin.md` | ✅ Pass | `8096` | 2.49 GB | 248 MiB | Healthy in 15s, HTTP 302→200. **Large image (2.49 GB)**. `./media`, `./config`, `./cache` created as `root:root` (add `mkdir -p` so students can copy media without `sudo`). |
| 9 | Home Assistant | `Home Assistant.md` | ✅ Pass | `8123` (host) | 3.67 GB | 270 MiB | Responded in 15s, clean logs. **Very large image (3.67 GB)**; `./config` & `configuration.yaml` owned by `root:root`. (`HEAD` returns 405, `GET` works.) |
| 10 | Paperless-ngx | `Paperless-ngx.md` | ✅ Pass | `8000` | 4.18 GB | 614 MiB | Migrations, superuser, Redis, and HTTP 302→200 all OK (GET works even with Tailscale `Host`). **Very large image (4.12 GB)**; first boot takes ~55s; `PAPERLESS_URL` must be uncommented for HTTPS login (CSRF). |
| 11 | Immich | `Immich.md` | ✅ Pass | `2283` | 4.80 GB | 1.93 GiB | Official compose + MVP `.env` work; `/api/server/ping` → `pong`. **Official `example.env` now pins `IMMICH_VERSION=v4` (doc has `release`)**. **Very large (4.80 GB, 1.93 GiB idle RAM)**. |
| 12 | Open WebUI / Ollama | `Lokale LLMs.md` | ⚠️ Partial | `3002` | 6.15 GB | 741 MiB | HTTP 200 in 45s; `host.docker.internal` → `172.17.0.1`. **Ollama binds `127.0.0.1:11434` by default** (breaks Docker bridge access without `OLLAMA_HOST=0.0.0.0`). **Largest image (6.15 GB, +6.6 GB disk)** + downloads HuggingFace embedding model on boot. |

---

## 1. OpenCloud (`Opencloud.md`) — Read-Only Verification

- **Status:** ✅ Pass (read-only verification of pre-existing deployment)
- **Live vs. Doc:** `/opt/stacks/opencloud/compose.yaml` matches `Opencloud.md` verbatim. `.env` contains the exact 3 documented keys (`OC_URL`, `IDM_ADMIN_PASSWORD`, `OC_INSECURE`).
- **Image:** `opencloudeu/opencloud-rolling:latest` (263 MB, X-Web-Version `9.3.0`)
- **RAM Usage:** ~99 MiB
- **Permissions:** `/opt/stacks/opencloud`, `config/`, and `data/` are owned by `marek:marek`.
- **Connectivity:**
  - `http://127.0.0.1:9200` → `HTTP/1.1 200 OK`
  - `http://10.27.90.3:9200` → `Connection refused` (expected, bound to `127.0.0.1`)
  - `https://test1.feist-fujita.ts.net` → `HTTP/2 200` via `tailscale serve`
- **Minor Finding / UX Note:**
  - On every container start after initial setup, `opencloud init || true` logs: `Could not create config: config file already exists, use --force-overwrite to overwrite or --diff to show diff`. Harmless, but worth a 1-line note in `Opencloud.md` so students don't think it's broken.
  - Note: `docker compose` uses `opencloudeu/opencloud-rolling:latest` (unpinned rolling tag).
  - Pre-check of tools on Debian 13 cloud image: `wget`, `curl`, and `nano` are installed; `dig` and `nslookup` are **missing** (relevant for troubleshooting AdGuard Home / Pi-hole).

---

## 2. Uptime Kuma (`Uptime Kuma & Updates.md`)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 25.4 s (`louislam/uptime-kuma:1`, 724 MB, built 3 months ago)
- **Container Status:** `Up 15 seconds (healthy)` on `0.0.0.0:3001->3001/tcp`
- **RAM Usage:** ~136.6 MiB
- **Permissions:** `./data` was created by Docker as `root:root` (normal for this container; harmless at runtime, requires `sudo` to delete/inspect restricted files later).
- **Connectivity:**
  - `http://127.0.0.1:3001` → `302 /dashboard` → `200 OK`
  - `http://10.27.90.3:3001` → `302 /dashboard` → `200 OK`
- **Logs:** Clean DB patching, JWT secret generated, listening on 3001. No errors or warnings.
- **Minor Notes:**
  - `louislam/uptime-kuma:1` pins to v1; consider noting whether `:1` is intentional or if students should start directly on `:2` (avoids a later major-version migration).
  - Bound to `0.0.0.0:3001` (LAN-accessible). Consistent with doc text (`im Browser auf Port 3001 einrichten`).
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/uptime-kuma` → 29G free.

---

## 3. Vaultwarden (`Vaultwarden.md`)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 12.3 s (`vaultwarden/server:latest` v1.38.0, 460 MB, built 10 days ago)
- **Container Status:** `Up 10 seconds (health: starting)` on `127.0.0.1:8080->80/tcp`
- **RAM Usage:** ~7.6 MiB
- **Permissions:** `./vw-data` created by Docker as `root:root` (normal for Vaultwarden default image; requires `sudo` to remove/inspect directly).
- **Connectivity:**
  - `http://127.0.0.1:8080` → `HTTP/1.1 200 OK`
  - `http://127.0.0.1:8080/alive` → `HTTP/1.1 200 OK` (JSON timestamp)
  - `http://10.27.90.3:8080` → `Connection refused` (expected, bound to `127.0.0.1`)
  - `tailscale serve --bg --https=8443 http://localhost:8080` → `https://test1.feist-fujita.ts.net:8443` returned `HTTP/2 200` alongside existing OpenCloud on port 443.
- **Recreate test:** Switching `SIGNUPS_ALLOWED: "true"` → `"false"` and running `docker compose up -d` recreated the container cleanly with no errors.
- **Minor Notes:**
  - `tailscale serve` may require `sudo` unless `tailscale set --operator=$USER` was executed during Tailscale setup.
  - `DOMAIN` env var is omitted (fine for basic HTTPS via `tailscale serve`, though recommended for WebAuthn/Passkeys and notification links).
  - Unpinned `:latest` tag.
- **Cleanup:** `tailscale serve --https=8443 off` restored port 443-only config; `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/vaultwarden` → 29G free.

---

## 4. Homepage (`Homepage.md`)

- **Status:** ⚠️ Partial (works, but minor permission & port-collision pitfalls)
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 14.6 s (`ghcr.io/gethomepage/homepage:latest`, 404 MB, Next.js 16.4.5, built 9 days ago)
- **Container Status:** `Up 15 seconds (healthy)` on `0.0.0.0:3000->3000/tcp`
- **RAM Usage:** ~102.8 MiB
- **Connectivity:**
  - `http://127.0.0.1:3000` → `HTTP/1.1 200 OK`
  - `http://10.27.90.3:3000` → `HTTP/1.1 200 OK`
  - `HOMEPAGE_ALLOWED_HOSTS: "*"` worked without warnings or host-validation errors.
- **Findings / Pitfalls:**
  1. **`./config` directory owned by `root:root`:** Because `Homepage.md` does not instruct `mkdir -p /opt/stacks/homepage/config`, Docker auto-creates `./config` as `root:root` (`drwxr-xr-x`). Logs show `Skipping ownership changes for /app/config`. While copied files (`settings.yaml`, `kubernetes.yaml`, and lazily generated `services.yaml`) are owned by `marek:marek` (writable), `marek` **cannot create new files** inside `./config/` (e.g., if trying to edit `services.yaml` before opening the web UI, or adding custom icons/CSS). **Fix:** Add `mkdir -p /opt/stacks/homepage/config` before `docker compose up -d`.
  2. **Lazy creation of `services.yaml` / `bookmarks.yaml`:** Immediately after container startup (before any HTTP request), `./config` only contained `kubernetes.yaml`, `settings.yaml`, and `logs/`. `services.yaml` was only generated on the first HTTP request (`curl http://127.0.0.1:3000`). **Fix:** Mention opening port 3000 once in the browser before editing `services.yaml` / `bookmarks.yaml`.
  3. **Port collision:** Uses host port `3000`, which collides with AdGuard Home's setup wizard (`AdGuard Home & Pi-hole.md`). (AdGuard only needs `3000` during initial setup, after which it moves to `8081`, but running both fresh simultaneously fails.)
  4. **Security note:** `HOMEPAGE_ALLOWED_HOSTS: "*"` is convenient for the course, but in `Homepage.md` or Hardening it's worth noting it disables host-header protection. Also `/var/run/docker.sock:ro` grants read access to container metadata/envs.
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/homepage` → 29G free.

---

## 5. Syncthing (`Syncthing.md`)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 4.2 s (`syncthing/syncthing:latest` v2.2.0, 73.9 MB, built 3 weeks ago)
- **Container Status:** `Up 12 seconds (health: starting)` on `8384/tcp`, `22000/tcp+udp`, `21027/udp`
- **RAM Usage:** ~29.4 MiB
- **Permissions:** `./data` and `./data/config` were automatically chowned to `marek:marek` (`1000:1000`) by Syncthing's entrypoint — no `permission denied` errors even without pre-creating `./data`.
- **Connectivity:**
  - `http://127.0.0.1:8384` → `HTTP/1.1 200 OK`
  - `http://10.27.90.3:8384` → `HTTP/1.1 200 OK`
- **Minor Notes / Log Noise:**
  - Harmless log lines: `ERR Failed to open browser (error="exec: \"xdg-open\": executable file not found in $PATH")` and QUIC UDP buffer hint (`wanted: 7168 kiB, got: 416 kiB`).
  - GUI listens on `0.0.0.0:8384` with no authentication until the user sets username/password in Step 3 (doc already mentions setting it immediately; consider adding `127.0.0.1:8384:8384` if only using `tailscale serve`).
  - Note: When syncing folders on the server, Syncthing writes files under `./data` (e.g., `/var/syncthing`), which works cleanly with `PUID: 1000` / `PGID: 1000`.
  - Unpinned `:latest` tag.
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/syncthing` → 29G free.

---

## 6. AdGuard Home (`AdGuard Home & Pi-hole.md` — Option A)

- **Status:** ❌ Fail verbatim → ✅ Pass with host-IP bind on port 53
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 5.1 s (`adguard/adguardhome:latest` v1.0.3, 115 MB, built 10 days ago)
- **Verbatim Failure:**
  ```
  Error response from daemon: failed to set up container networking: driver failed programming external connectivity on endpoint adguard-adguardhome-1 (...): failed to bind host port 0.0.0.0:53/tcp: address already in use
  ```
  **Root Cause:** Debian 13 cloud image runs `systemd-resolved`, which binds `127.0.0.53:53` and `127.0.0.54:53` (TCP + UDP).
- **Workaround Test:** Changed ports to `"10.27.90.3:53:53/tcp"` and `"10.27.90.3:53:53/udp"` → container started cleanly (`exit 0`, ~20.9 MiB RAM).
- **Connectivity (with workaround):**
  - `http://127.0.0.1:3000` → `302 /install.html` → `200 OK`
  - `http://10.27.90.3:3000` → `302 /install.html` → `200 OK`
  - `http://10.27.90.3:8081` → `Connection refused` (expected before setup wizard completes)
- **Additional Findings / Fixes Needed:**
  1. **Document `systemd-resolved` conflict** in `AdGuard Home & Pi-hole.md` (affects every Debian cloud-image VM out of the box!). Offer the two clean solutions:
     - Bind to the VM's LAN IP (and/or Tailscale IP): `"<VM-IP>:53:53/tcp"` and `"/udp"` (note: must be updated on Tag 4 when moving home!), **or**
     - Disable `systemd-resolved` stub listener (`DNSStubListener=no` in `/etc/systemd/resolved.conf.d/adguard.conf` + `systemctl reload-or-restart systemd-resolved` and symlink `/etc/resolv.conf` -> `/run/systemd/resolve/resolv.conf`).
  2. **Wizard port trap:** In the web setup wizard on port 3000, the student **must leave the Admin Web Interface port at `80`** (because Docker maps `8081:80`). If they type `8081` in the wizard, the UI becomes unreachable afterward!
  3. **Permissions warning in logs:** `./work` and `./conf` created as `root:root` (`0755`); AdGuard logs `permcheck: warning: found unexpected permissions type=directory path=/opt/adguardhome/work perm=0755 want=0700` (harmless, or pre-create with `chmod 700 work`).
  4. **Port collisions:** Port `3000` collides with `Homepage.md`; ports `53` and `8081` collide with Pi-hole (same doc, Option B — expected since they're alternatives).
  5. Note: `dig` and `nslookup` are not installed by default on Debian 13 cloud image (package `dnsutils` / `bind9-dnsutils` needed for CLI DNS tests).
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/adguard` → 29G free.

---

## 7. Pi-hole v6 (`AdGuard Home & Pi-hole.md` — Option B)

- **Status:** ❌ Fail verbatim → ✅ Pass with host-IP bind on port 53
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 7.0 s (`pihole/pihole:latest`, Core v6.7 / Web v6.6.2 / FTL v6.9.1, 149 MB, built 10 days ago)
- **Verbatim Failure:**
  ```
  Error response from daemon: failed to set up container networking: driver failed programming external connectivity on endpoint pihole-pihole-1 (...): failed to bind host port 0.0.0.0:53/tcp: address already in use
  ```
  **Root Cause:** Same `systemd-resolved` conflict on Debian 13 cloud image (`127.0.0.53:53` and `127.0.0.54:53`).
- **Workaround Test:** Changed ports to `"10.27.90.3:53:53/tcp"` and `"10.27.90.3:53:53/udp"` → container started cleanly (`exit 0`, ~9.2 MiB RAM).
- **Env vars:** `2 FTLCONF environment variables found (2 used, 0 invalid, 0 ignored)` (`FTLCONF_dns_listeningMode`, `FTLCONF_webserver_api_password`).
- **Permissions:** `./etc-pihole` owned by `marek:marek` (UID 1000).
- **Connectivity (with workaround):**
  - `http://127.0.0.1:8081/admin` → `308 /admin/` → `302 /admin/login` → `200 OK`
  - `http://10.27.90.3:8081/admin` → `308 /admin/` → `302 /admin/login` → `200 OK`
  - DNS UDP query (`example.com` A record to `10.27.90.3:53`) → `rcode: 0, ancount: 2` (61 bytes).
- **Minor Warnings / Notes:**
  - Logs show harmless warnings: `CAP_SYS_NICE is not available` (process priority stays 0) and `CAP_SYS_TIME is not available` (NTP client can't set host clock).
  - Unpinned `:latest` tag.
  - Same `systemd-resolved` fix needed in `AdGuard Home & Pi-hole.md` as Option A (also note the `FTLCONF_webserver_api_password` placeholder).
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/pihole` → 29G free.

---

## 8. Jellyfin (`Jellyfin.md` — Option B)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 38.7 s (`jellyfin/jellyfin:latest`, 2.49 GB, ffmpeg 8.1.3, built 2 months ago)
- **Container Status:** `Up 15 seconds (healthy)` on `0.0.0.0:8096->8096/tcp`
- **RAM Usage:** ~247.7 MiB
- **Connectivity:**
  - `http://127.0.0.1:8096` → `302 web/` → `200 OK`
  - `http://10.27.90.3:8096` → `302 web/` → `200 OK`
- **Findings / Notes:**
  1. **`./media` owned by `root:root`:** Because `Jellyfin.md` does not instruct `mkdir -p config cache media` before `docker compose up -d`, Docker creates all three directories as `root:root`. Students won't be able to copy movies into `./media` (via `scp`/SFTP/Syncthing) without `sudo` or `chown`. **Fix:** Add `mkdir -p /opt/stacks/jellyfin/{config,cache,media}` before `docker compose up -d`.
  2. **Large image size (2.49 GB):** Significant for the course LTE router & small VMs — add to `Kurs Cache` / offline tar bundle if participants will install Jellyfin during the course.
  3. Unpinned `:latest` tag.
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/jellyfin` → 29G free.

---

## 9. Home Assistant (`Home Assistant.md` — Option B)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 1 min 22 s (`ghcr.io/home-assistant/home-assistant:stable`, **3.67 GB**, built 2 days ago)
- **Container Status:** `Up 10 seconds` (`network_mode: host`, listening on `8123`)
- **RAM Usage:** ~270.4 MiB (100% CPU briefly during initial onboarding setup)
- **Connectivity:**
  - `GET http://127.0.0.1:8123` → succeeded after 15 s
  - `HEAD` (`curl -I`) on `127.0.0.1:8123` and `10.27.90.3:8123` → `405 Method Not Allowed` (`Allow: GET`, normal aiohttp behavior in Home Assistant)
- **Logs:** `docker compose logs` shows clean s6-overlay startup (minor harmless `source /etc/s6-overlay/s6-rc.d is empty`). `home-assistant.log` was empty (0 bytes — no errors).
- **Findings / Notes:**
  1. **Very large image (3.67 GB):** Pull alone takes >1 min on fast connection; reinforce in `Home Assistant.md` / `Kursleiter ToDo.md` not to pull over LTE without caching.
  2. **`./config` owned by `root:root`:** `configuration.yaml`, `automations.yaml`, etc. are `root:root` (`0644`), so students editing them need `sudo nano`.
  3. `network_mode: host` means no port-collision check at container start time against other stacks (currently no conflict with 8123, though HA also binds mDNS/discovery ports).
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/homeassistant` → 29G free.

---

## 10. Paperless-ngx (`Paperless-ngx.md`)

- **Status:** ✅ Pass
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Images:** `ghcr.io/paperless-ngx/paperless-ngx:latest` (v3.6.3, **4.12 GB**, built 9 days ago) + `redis:7-alpine` (58 MB, built 7 weeks ago) → **4.18 GB total**
- **Startup time:** ~55 s from container start to HTTP ready (40 s container init for SQLite migrations + superuser creation + Django checks + Celery/Redis connect).
- **RAM Usage:** ~605.9 MiB (`webserver`) + ~8.4 MiB (`broker`) = **~614 MiB**
- **Permissions:** Pre-created `consume/`, `data/`, `export/`, and `media/` are owned by `marek:marek`. `redisdata/` (not pre-created) is owned by `999:root` (normal for `redis:7-alpine`).
- **Connectivity:**
  - `http://127.0.0.1:8000` → `302 /accounts/login/?next=/` → `200 OK`
  - `http://10.27.90.3:8000` → `302 /accounts/login/?next=/` → `200 OK`
  - `GET /accounts/login/` with `Host: test1.feist-fujita.ts.net` → `200 OK` (no `DisallowedHost` on GET)
- **Logs:** All SQLite migrations applied cleanly; `Created superuser "admin" with provided password.`; `System check identified no issues (0 silenced).`; Celery connected to `broker:6379`.
- **Findings / Notes:**
  1. **Very large image (4.12 GB):** Highest disk footprint tested so far; reinforce caching / offline tar in `Kurs Cache.md` and `Kursleiter ToDo.md`.
  2. **First-boot wait:** `Paperless-ngx.md` goes straight from `docker compose up -d` to "Im Browser auf Port 8000 öffnen", but initial boot takes ~55 s (add a note to wait ~1 min or check `docker compose logs -f`).
  3. **HTTPS / Tailscale Serve CSRF caveat:** `PAPERLESS_URL` is commented out in `.env`. While `GET` works with any `Host` header, **logging in via `POST` over HTTPS (`tailscale serve`) requires `PAPERLESS_URL=https://...`** (otherwise Django rejects login with CSRF 403). Worth emphasizing more prominently in `Paperless-ngx.md`.
  4. **Harmless Redis warning:** `WARNING Memory overcommit must be enabled!` (standard without `sysctl vm.overcommit_memory=1`).
  5. Unpinned `:latest` tag for `paperless-ngx`.
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/paperless` → 29G free.

---

## 11. Immich (`Immich.md`)

- **Status:** ✅ Pass
- **`wget` check:** `/usr/bin/wget` is present on Debian 13 cloud image.
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Images (4 containers, 4.80 GB total):**
  - `ghcr.io/immich-app/immich-server:release` — **2.89 GB** (built 9 days ago)
  - `ghcr.io/immich-app/immich-machine-learning:release` — **1.05 GB** (v4.0.1, built 9 days ago)
  - `ghcr.io/immich-app/postgres:19-vectorchord1.5.0` — **684 MB** (PostgreSQL 19.0, built 12 days ago)
  - `docker.io/valkey/valkey:9@sha256:3add...` — **174 MB** (built 2 months ago)
- **Disk impact:** `/` went `1.9G → 6.5G` (+4.6G on disk) before any photos or ML models are downloaded.
- **RAM Usage (idle/startup):** **~1.93 GiB total** (`immich_server` 1.251 GiB, `immich_postgres` 518.3 MiB, `immich_machine_learning` 155.1 MiB, `immich_redis` 6.8 MiB). The doc's recommendation of "mindestens 4 GB RAM" is spot-on.
- **Permissions:** `./library`, `./postgres`, and `./cache` created as `root:root`.
- **Connectivity:**
  - `http://127.0.0.1:2283` → `HTTP/1.1 200 OK`
  - `http://127.0.0.1:2283/api/server/ping` → `HTTP/1.1 200 OK` (`{"res":"pong"}`)
  - `http://10.27.90.3:2283` → `HTTP/1.1 200 OK`
- **Findings / Diff vs. Official `example.env`:**
  1. **`IMMICH_VERSION` mismatch:** Official `example.env` now pins **`IMMICH_VERSION=v4`**, whereas `Immich.md` still shows `IMMICH_VERSION=release`. Switching the doc to `v4` (or telling students to keep the default `IMMICH_VERSION` from `example.env`) prevents accidental breaking major upgrades later.
  2. **All other `.env` keys match** (`UPLOAD_LOCATION`, `DB_DATA_LOCATION`, `TZ`, `DB_PASSWORD`, `DB_USERNAME`, `DB_DATABASE_NAME`). Official `example.env` notes `A-Za-z0-9` only for `DB_PASSWORD`, which `Immich.md` already warns about.
  3. **Filename inconsistency:** Uses `docker-compose.yml` (official release filename), whereas all other stacks in this repo use `compose.yaml`. Works identically with `docker compose`, just worth noting.
  4. **Offline cache priority:** At 4.80 GB across 4 images (including a digest-pinned `valkey:9`), Immich is the heaviest stack tested and definitely needs to be pre-cached / exported via `docker save` for the course.
- **Cleanup:** `docker compose down --rmi all -v` (removed containers, network, `immich_model-cache` volume, and all 4 images) + `sudo rm -rf /opt/stacks/immich` → 29G free.

---

## 12. Open WebUI / Ollama (`Lokale LLMs.md`)

- **Status:** ⚠️ Partial (container starts cleanly, but Ollama host integration fails by default without extra step)
- **Config check:** `docker compose config --quiet` → OK (no warnings)
- **Pull + Start time:** 3 min 3 s total (HTTP 200 after **45 s** of container startup)
- **Image:** `ghcr.io/open-webui/open-webui:main` (**6.15 GB**, built 12 days ago — largest single image in the course)
- **Disk impact:** `/` went `1.9G → 8.5G` (**+6.6 GB** used, including downloaded embedding model & SQLite DB)
- **RAM Usage:** ~741.3 MiB (before any Ollama model is loaded)
- **Permissions:** `./data` and contents (`webui.db`, `cache/`, `uploads/`, `vector_db/`) created as `root:root`.
- **Connectivity:**
  - `http://127.0.0.1:3002` → `HTTP/1.1 200 OK` (uvicorn)
  - `http://10.27.90.3:3002` → `HTTP/1.1 200 OK`
  - Inside container: `getent hosts host.docker.internal` → **`172.17.0.1`**
- **Findings / Fixes Needed:**
  1. **Ollama connectivity trap (`OLLAMA_HOST`):** The official `curl -fsSL https://ollama.com/install.sh | sh` script configures Ollama as a systemd service listening only on **`127.0.0.1:11434`**. Because `host.docker.internal` resolves to the Docker bridge gateway (`172.17.0.1`), Open WebUI cannot reach Ollama (`Connection refused`) unless the student adds `Environment="OLLAMA_HOST=0.0.0.0"` (e.g., via `sudo systemctl edit ollama` / `/etc/systemd/system/ollama.service.d/override.conf` + `systemctl restart ollama`), or restricts it with UFW to Docker bridges. **Alternatively**, using `network_mode: host` on Open WebUI (with `OLLAMA_BASE_URL=http://127.0.0.1:11434` and `PORT=3002`) avoids exposing Ollama on `0.0.0.0`.
     - *Note:* Ollama itself was intentionally **not** installed on `test1` during this dry run to keep the host OS untouched.
  2. **First-boot HuggingFace download:** On first start, Open WebUI automatically downloads **`sentence-transformers/all-MiniLM-L6-v2` (30 files)** from HuggingFace (extra internet traffic & delays on LTE / offline environments).
  3. **Massive disk & RAM footprint:** 6.15 GB image (+6.6 GB disk after boot) and 741 MiB idle RAM **before** loading any LLM (`qwen3.5:2b`/`4b`). Together with OpenCloud/Immich/etc., a 32 GB VM disk fills up very quickly.
  4. **Unpinned `:main` tag** (and `Lokale LLMs.md` could mention the ~45 s first-boot wait).
- **Cleanup:** `docker compose down --rmi all -v` + `sudo rm -rf /opt/stacks/open-webui` → 29G free.

---

## Cross-Stack & General Findings

### P0 — Fails / Broken Out-of-the-Box
1. **Port 53 conflict with `systemd-resolved` (`AdGuard Home & Pi-hole.md`):**
   - Both **AdGuard Home** (Option A) and **Pi-hole v6** (Option B) **fail verbatim** on Debian 13 cloud-image VMs with:
     `failed to bind host port 0.0.0.0:53/tcp: address already in use`
   - Cause: `systemd-resolved` binds `127.0.0.53:53` and `127.0.0.54:53` (TCP + UDP).
   - **Fix options to document:**
     - Bind DNS to the VM's LAN IP (e.g., `"<VM-IP>:53:53/tcp"` & `"/udp"`) — leaves host DNS intact, verified working for both stacks, but must be updated when moving home on Tag 4.
     - Or disable `systemd-resolved` stub listener (`DNSStubListener=no` in `/etc/systemd/resolved.conf.d/dns.conf`, symlink `/etc/resolv.conf` → `/run/systemd/resolve/resolv.conf`, restart `systemd-resolved`).
2. **Ollama binding vs. `host.docker.internal` (`Lokale LLMs.md`):**
   - `host.docker.internal` resolves to `172.17.0.1`, while Ollama's default systemd service binds only to `127.0.0.1:11434`.
   - **Fix:** Document `sudo systemctl edit ollama` to set `Environment="OLLAMA_HOST=0.0.0.0"` (plus note firewalling port 11434 if not wanted on LAN), or note the `network_mode: host` alternative.

### P1 — User Traps & Documentation Mismatches
1. **Missing pre-`mkdir` creates `root:root` bind-mount directories:**
   - Highest impact: **`Homepage.md`** (`./config` is `root:root`, blocking new file creation before first HTTP hit) and **`Jellyfin.md`** (`./media` is `root:root`, blocking users from uploading media without `sudo`).
   - Also creates `root:root` dirs in **`Uptime Kuma & Updates.md`** (`./data`), **`Vaultwarden.md`** (`./vw-data`), **`Home Assistant.md`** (`./config`, incl. `configuration.yaml`), **`AdGuard Home`** (`./work`, `./conf` — also triggers `permcheck` warning wanting `0700`), **`Immich.md`** (`./library`, `./postgres`, `./cache`), **`Lokale LLMs.md`** (`./data`).
   - *(Worked cleanly as `marek:marek`: OpenCloud, Syncthing, Pi-hole v6, and Paperless-ngx pre-created dirs.)*
2. **Port `3000` collision (`Homepage.md` ↔ `AdGuard Home`):**
   - Both bind host port `3000:3000`. AdGuard Home only uses `3000` during initial setup (then switches to `8081`), so document starting them one after the other or temporarily changing one port.
   - *(Ports `53` and `8081` overlap between AdGuard Home and Pi-hole — expected since they are alternatives.)*
   - All other stack ports are collision-free: `9200` (OpenCloud), `3001` (Uptime Kuma), `8080` (Vaultwarden, localhost), `3000` (Homepage / AdGuard setup), `8384`/`22000`/`21027` (Syncthing), `53`/`8081` (DNS / AdGuard / Pi-hole), `8096` (Jellyfin), `8123` (Home Assistant, host), `8000` (Paperless-ngx), `2283` (Immich), `3002` (Open WebUI).
3. **AdGuard Home setup wizard port trap (`AdGuard Home & Pi-hole.md`):**
   - During setup on port `3000`, students **must leave the Admin Web Interface port at `80`** (because Compose maps `8081:80`). Changing it to `8081` in the wizard breaks access.
4. **Immich version pin & filename mismatch (`Immich.md`):**
   - Official `example.env` now pins **`IMMICH_VERSION=v4`** (matching v4.0.1), while `Immich.md` shows `IMMICH_VERSION=release`.
   - `Immich.md` uses `docker-compose.yml` (official release name) instead of `compose.yaml` used by all other guides.
5. **Paperless-ngx first-boot wait & HTTPS CSRF (`Paperless-ngx.md`):**
   - Takes **~55 s** on first boot (SQLite migrations + superuser creation) before port `8000` responds.
   - `PAPERLESS_URL` is commented out in `.env`; GET requests work with a Tailscale `Host` header, **but POST logins over HTTPS (`tailscale serve`) require uncommenting `PAPERLESS_URL=https://...`** to avoid Django CSRF 403 errors.
6. **Homepage lazy config generation (`Homepage.md`):**
   - `services.yaml` and `bookmarks.yaml` are only created after the **first HTTP request** to port `3000`, not on container startup.
7. **`tailscale serve` permissions (`Vaultwarden.md`, `Opencloud.md`, etc.):**
   - Running `tailscale serve` without `sudo` fails unless `sudo tailscale set --operator=$USER` was executed earlier.
8. **Home Assistant `HEAD` check note:**
   - `GET http://<ip>:8123` works after ~15 s; `curl -I` (`HEAD`) returns `405 Method Not Allowed` (normal aiohttp behavior — worth knowing if someone tests with `curl -I`).

### P2 — Course Logistics, Image Sizes, Tags & Tooling
1. **Heavyweight images & RAM (critical for `Kurs Cache.md`, `Kursleiter ToDo.md`, and 32 GB VM disks):**
   - **Open WebUI:** **6.15 GB** (+6.6 GB on disk, downloads `all-MiniLM-L6-v2` from HuggingFace on first boot) / **741 MiB** idle RAM
   - **Immich (4 images):** **4.80 GB** (+4.6 GB on disk) / **1.93 GiB** idle RAM
   - **Paperless-ngx + Redis:** **4.18 GB** / **614 MiB** idle RAM
   - **Home Assistant:** **3.67 GB** / **270 MiB** idle RAM
   - **Jellyfin:** **2.49 GB** / **248 MiB** idle RAM
   - *Lightweight (<1 GB):* Uptime Kuma (724 MB / 137 MiB), Vaultwarden (460 MB / 8 MiB), Homepage (404 MB / 103 MiB), OpenCloud (263 MB / 99 MiB), Pi-hole (149 MB / 9 MiB), AdGuard Home (115 MB / 21 MiB), Syncthing (74 MB / 29 MiB).
   - Pulling all 5 heavy stacks together takes **>21 GB** of Docker images alone — students should NOT install all of them on a single 32 GB VM, and the course cache/offline tars should prioritize Immich, Paperless-ngx, Home Assistant, Jellyfin, and Open WebUI.
2. **Image tagging consistency:**
   - Most stacks use unpinned rolling tags (`:latest`, `:main`, `:stable`, `opencloud-rolling:latest`, `IMMICH_VERSION=release`).
   - `Uptime Kuma & Updates.md` recommends pinning major tags (e.g., `:1`), though v2 is available upstream — clarify whether `:1` is intentional.
3. **Debian 13 cloud image CLI tools:**
   - Installed: `wget`, `curl`, `nano`.
   - **Missing:** `dig` and `nslookup` (package `bind9-dnsutils` needed if students test DNS from the CLI).
4. **Harmless log noise worth a brief footnote:**
   - OpenCloud: `Could not create config: config file already exists...` on every restart (`opencloud init || true`).
   - Syncthing: `ERR Failed to open browser (xdg-open...)` and QUIC UDP receive buffer hint.
   - Pi-hole v6: `CAP_SYS_NICE` / `CAP_SYS_TIME` not available warnings.
   - Paperless-ngx Redis: `WARNING Memory overcommit must be enabled!` (`vm.overcommit_memory = 1`).
   - AdGuard Home: `permcheck: warning: ... /opt/adguardhome/work perm=0755 want=0700`.

### Post-Test Cleanup Verification (`test1` / `10.27.90.3`)
- `docker ps -a` → only `opencloud-opencloud-1` (`Up About an hour`, `127.0.0.1:9200->9200/tcp`)
- `docker images` → only `opencloudeu/opencloud-rolling:latest` (263 MB) and `hello-world:latest` (25.9 kB)
- `docker volume ls` → empty
- `ls -la /opt/stacks` → only `opencloud`
- `tailscale serve status` → only `https://test1.feist-fujita.ts.net -> http://localhost:9200`
- `df -h /` → `1.9G used / 29G avail (7%)` (matches baseline)
- `free -h` → `811Mi used / 4.8Gi available`

---

## Applied Fixes (2026-12-31)

- [x] **`AdGuard Home & Pi-hole.md`**: Added `systemd-resolved` port 53 section (Option 1: host-IP bind, Option 2: `DNSStubListener=no`), YAML port comments, pre-`mkdir` commands for both stacks, AdGuard wizard port-`80` warning, port-`3000` collision note with Homepage, Pi-hole password reminder, and `CAP_SYS_NICE`/`CAP_SYS_TIME` + `bind9-dnsutils` notes.
- [x] **`Lokale LLMs.md`**: Added `OLLAMA_HOST=0.0.0.0` systemd override step + LAN security note, pre-`mkdir` for `/opt/stacks/open-webui/data`, first-boot ~45-60 s / HuggingFace download note, ~6.15 GB / ~740 MB RAM warning, and `sudo tailscale serve`.
- [x] **`Homepage.md`**: Added `mkdir -p /opt/stacks/homepage/config` before `compose.yaml`, clarified opening port 3000 once to trigger generation of `services.yaml`/`bookmarks.yaml`, and added port-`3000` collision note with AdGuard Home.
- [x] **`Jellyfin.md`**: Added `mkdir -p /opt/stacks/jellyfin/config /opt/stacks/jellyfin/cache /opt/stacks/jellyfin/media`, ~2.5 GB image size note, and `sudo tailscale serve`.
- [x] **`Immich.md`**: Updated `IMMICH_VERSION=release` → `IMMICH_VERSION=v4` with major-pin note matching official `example.env`, added ~4.8 GB image / ~1.9 GB idle RAM note, and `sudo tailscale serve`.
- [x] **`Paperless-ngx.md`**: Marked `PAPERLESS_URL` as required when using HTTPS/`tailscale serve` (CSRF 403), added ~4.2 GB image / ~1 min first-boot migration wait note with `docker compose logs -f`, and `sudo tailscale serve`.
- [x] **`Vaultwarden.md`**: Added `mkdir -p /opt/stacks/vaultwarden` and `sudo tailscale serve`.
- [x] **`Opencloud.md`**: Added 1-line note on harmless `opencloud init` log on restart and `sudo tailscale serve`.
- [x] **`HTTPS & Eigene Domain.md`**: Noted `sudo` requirement (or `sudo tailscale set --operator=$USER`) and updated examples to `sudo tailscale serve`.
- [x] **`Syncthing.md`**: Added `mkdir -p /opt/stacks/syncthing` and `sudo tailscale serve`.
- [x] **`Home Assistant.md`**: Added `mkdir -p /opt/stacks/homeassistant`, ~3.7 GB image note, and `root` ownership / `sudo nano` note for `./config/configuration.yaml`.
- [x] **`Uptime Kuma & Updates.md`**: Added `mkdir -p /opt/stacks/uptime-kuma && cd /opt/stacks/uptime-kuma` hint.
- [x] **`Kurs Cache.md`**: Added `jellyfin/jellyfin:latest` and `ghcr.io/home-assistant/home-assistant:stable` to the pre-warm loop + >21 GB heavy-stack storage note.
