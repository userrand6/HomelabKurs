// Kein Backup, kein Mitleid! – Minimalistische Stichwort- & Beamer-Präsentation (Tag 1–4)
// Lightmode: typst compile slides/BackupKursWA2627.typ slides/BackupKursWA2627.pdf
// Darkmode:  typst compile --input dark=true slides/BackupKursWA2627.typ slides/BackupKursWA2627_dark.pdf
// Beides:    ./slides/build.sh   (oder --light / --dark)
// Live-Vorschau Darkmode: typst watch --input dark=true slides/BackupKursWA2627.typ slides/BackupKursWA2627_dark.pdf

#import "template.typ": homelab-slides, title-slide, section-slide, slide, keyword-slide

// Optionaler Toggle direkt in der Datei: dark: true / false (Standard: auto via --input dark=true)
#show: homelab-slides.with(
  course: "Kein Backup, kein Mitleid!",
  // dark: true,
)

// ── Titelfolie ────────────────────────────────────────────────────────────────

#title-slide(
  title: "Kein Backup, kein Mitleid!",
  subtitle: "Eigene Fotos, Dokumente & Backups – mit Proxmox, Docker & Tailscale",
  kicker: "CdE Winterakademie 26/27",
  meta: ("4-Tage-Praxiskurs", "Keine Vorkenntnisse nötig"),
  doc: "Übersicht",
  next: "Tag 1: Grundlagen, Proxmox & Tailscale",
)

// ── TAG 1 ─────────────────────────────────────────────────────────────────────

#section-slide(
  label: "Tag 1",
  title: "Grundlagen, Proxmox & Tailscale",
  topics: (
    "Vorstellung & Dokumentation mit Obsidian",
    "Proxmox VE installieren, Virtualisierung & ZFS",
    "Proxmox Backup Server & 3-2-1-Strategie",
    "Netzwerk-Basics & Zugriff per Tailscale",
  ),
  doc: "Kursplan",
  next: "Vorstellung",
)

#keyword-slide(
  title: "Vorstellung",
  section: "Tag 1 · Vormittag",
  doc: "Vorstellung",
  next: "Obsidian installieren",
  headline: "In 4 Tagen zum eigenen, sicheren Heimserver.",
  keywords: (
    ("Ziel", "Sicher & wartbar"),
    ("LLMs + Backups", "KI hilft – Backups retten"),
    ("Stack", "PVE · PBS · Docker · Tailscale"),
    ("2er-Teams", "Erfahrene neben Einsteigern"),
  ),
)

#slide(
  title: "Obsidian installieren",
  section: "Tag 1 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "Obsidian Installieren",
  next: "Proxmox PVE – Ablauf",
  bullets: (
    [*Doku:* Spart später Stunden und Nerven.],
    [*Install:* Mac `brew` · Linux Flatpak · Win `winget`.],
    [*Vault öffnen:* Repo klonen / ZIP → _Open folder as vault_.],
    [*Alternativen:* VS Code + Foam oder Neovim.],
  ),
  cheatsheet-title: "Obsidian Shortcuts",
  cheatsheet-doc: "Obsidian Installieren",
  cheatsheet: (
    ("Cmd+O / Strg+O", "Quick Switcher – Notiz öffnen"),
    ("Cmd+P / Strg+P", "Command Palette – Befehle suchen"),
    ("Cmd+Shift+F / Strg+Shift+F", "Volltextsuche im Vault"),
    ("[[Notiz]]  |  /", "Wikilink / Slash-Command"),
  ),
)

#keyword-slide(
  title: "Proxmox PVE – Ablauf",
  section: "Tag 1 · Vormittag",
  badge: "Überblick",
  doc: "Proxmox PVE installieren",
  next: "Proxmox PVE installieren",
  headline: "In 4 Schritten zum laufenden Hypervisor.",
  keywords: (
    ("1. BIOS", "UEFI · VT-x/AMD-V · Secure Boot aus"),
    ("2. Install", "ZFS · feste IP · pve.home.arpa"),
    ("3. Login", "https://<IP>:8006"),
    ("4. Updates", "No-Subscription Repo"),
  ),
)

#slide(
  title: "Proxmox PVE installieren",
  section: "Tag 1 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "Proxmox PVE installieren",
  next: "Was ist Virtualisierung?",
  bullets: (
    [*BIOS:* UEFI an, Secure Boot aus, `VT-x` / `AMD-V` an.],
    [*Install:* ZFS (RAID0 / RAID1), feste IP, `pve.home.arpa`.],
    [*Login:* `https://<PVE-IP>:8006`, `root` + einfache Passphrase.],
    [*Repos:* Enterprise aus, `No-Subscription` an & updaten.],
  ),
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("F2 / Entf / F12", "BIOS/UEFI oder Boot-Menü"),
    ("https://<PVE-IP>:8006", "Proxmox Web-UI"),
    ("apt update && apt dist-upgrade", "PVE-Host aktualisieren"),
    ("qm list  |  zpool status", "VMs & ZFS prüfen"),
  ),
)

#keyword-slide(
  title: "Was ist Virtualisierung?",
  section: "Tag 1 · Vormittag",
  badge: "10-Min-Block",
  doc: "Virtualisierung und PVE Basics",
  next: "PVE Basics & Snapshots",
  headline: "Ein physischer Server → viele isolierte Systeme.",
  keywords: (
    ("Hypervisor", "Proxmox VE"),
    ("VM", "eigenes OS · stark isoliert"),
    ("LXC", "geteilter Kernel · leicht"),
    ("Unser Weg", "VMs + Docker"),
  ),
)

#keyword-slide(
  title: "PVE Basics & Snapshots",
  section: "Tag 1 · Vormittag",
  badge: "10-Min-Block",
  doc: "Virtualisierung und PVE Basics",
  next: "RAID – Ausfallsicherheit",
  headline: "Snapshots sind schnell – aber kein Backup.",
  keywords: (
    ("local", "ISOs & Templates"),
    ("local-zfs", "VM-Festplatten"),
    ("Snapshots", "Rollback in Sekunden"),
    ("Pflicht-Haken", "Start at boot · Guest Agent"),
  ),
)

#keyword-slide(
  title: "RAID – Ausfallsicherheit",
  section: "Tag 1 · Vormittag",
  badge: "10-Min-Block",
  doc: "RAID und ZFS",
  next: "ZFS & Bitrot",
  headline: "RAID ist kein Backup.",
  keywords: (
    ("RAID 0", "0 Ausfälle · 100 %"),
    ("RAID 1 (Mirror)", "1 Ausfall · 50 %"),
    ("RAIDZ1", "1 Ausfall · ab 3 Platten"),
    ("RAIDZ2", "2 Ausfälle · ab 4 Platten"),
  ),
)

#keyword-slide(
  title: "ZFS & Bitrot",
  section: "Tag 1 · Vormittag",
  badge: "10-Min-Block",
  doc: "RAID und ZFS",
  next: "RAID & ZFS – Zusammenfassung",
  headline: "Bits kippen leise – ZFS erkennt & heilt es.",
  keywords: (
    ("Copy-on-Write", "kein Write-Hole"),
    ("Checksums + Scrub", "Bitrot erkennen"),
    ("Self-Healing", "im Mirror automatisch"),
    ("Kein HW-RAID", "IT-/HBA-Mode + Alerts"),
  ),
)

#slide(
  title: "RAID & ZFS – Zusammenfassung",
  section: "Tag 1 · Vormittag",
  badge: "Zusammenfassung",
  doc: "RAID und ZFS",
  next: "PBS VM installieren",
  bullets: (
    [*Merksatz:* RAID ≠ Backup – schützt nur vor Plattenausfall.],
    [*ZFS-Cache:* ARC nutzt freien RAM, gibt ihn für VMs frei.],
    [*Bitrot:* Checksums erkennen Fehler; Mirror repariert automatisch.],
    [*Praxis:* IT-/HBA-Mode statt Hardware-RAID + SMART-/ZFS-Alerts.],
  ),
)

#slide(
  title: "PBS VM installieren",
  section: "Tag 1 · Nachmittag",
  badge: "Praxis · Beamer",
  doc: "PBS VM installieren",
  next: "3-2-1-Backup-Regel",
  bullets: (
    [*VM:* 2 Cores `host`, 2 GB RAM, 16–32 GB Disk, `Start at boot`.],
    [*Install:* Feste IP, `pbs.home.arpa`, danach ISO entfernen.],
    [*Einrichten:* Port `8007`, `No-Subscription`, Datastore anlegen.],
    [*Einbinden:* Fingerprint kopieren → PVE Storage anlegen.],
  ),
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("https://<PBS-IP>:8007", "PBS Web-UI"),
    ("root@pam", "Login + Realm"),
    ("Dashboard -> Show Fingerprint", "Für PVE kopieren"),
    ("PVE -> Datacenter -> Storage", "PBS einbinden"),
  ),
)

#keyword-slide(
  title: "3-2-1-Backup-Regel",
  section: "Tag 1 · Nachmittag",
  badge: "10-Min-Block",
  doc: "321 Backup Strategie",
  next: "Typische Backup-Fallen",
  headline: "Ein Fehler darf höchstens eine Kopie zerstören.",
  keywords: (
    ("3 Kopien", "Original + 2 Backups"),
    ("2 Medien", "nicht dieselbe Platte"),
    ("1 Offsite", "anderer physischer Ort"),
  ),
)

#keyword-slide(
  title: "Typische Backup-Fallen",
  section: "Tag 1 · Nachmittag",
  badge: "Diskussion",
  doc: "321 Backup Strategie",
  next: "IP, Subnetz & Ports",
  headline: "Was geht hier schief?",
  keywords: (
    ("2. Platte im PC", "Netzteil · Blitz · Diebstahl"),
    ("Gleiche Charge", "Platten sterben zusammen"),
    ("Live-Sync", "Löschen & Ransomware synchron"),
  ),
)

#keyword-slide(
  title: "IP, Subnetz & Ports",
  section: "Tag 1 · Nachmittag",
  badge: "10-Min-Block",
  doc: "IP Adressen",
  next: "Privat, Öffentlich & NAT",
  keywords: (
    ("DHCP vs. Statisch", "Server braucht feste IP"),
    ("Gateway & DNS", "Router & Telefonbuch"),
    ("Subnetz /24", "254 Geräte (.1–.254)"),
    ("Ports", "Hausadresse + Klingelschild"),
  ),
)

#keyword-slide(
  title: "Privat, Öffentlich & NAT",
  section: "Tag 1 · Nachmittag",
  badge: "10-Min-Block",
  doc: "IP Adressen",
  next: "Netzwerk – Zusammenfassung",
  headline: "Privat bleibt im Haus – NAT übersetzt nach außen.",
  keywords: (
    ("Privat", "10.x · 172.16.x · 192.168.x"),
    ("Öffentlich", "weltweit eindeutig (ISP)"),
    ("127.0.0.1", "immer man selbst"),
    ("NAT", "von außen standardmäßig zu"),
  ),
)

#slide(
  title: "Netzwerk – Zusammenfassung",
  section: "Tag 1 · Nachmittag",
  badge: "Zusammenfassung",
  doc: "IP Adressen",
  next: "Warum Tailscale?",
  bullets: (
    [*Server-IPs:* Immer statisch oder feste Router-Reservierung.],
    [*Privat + `/24`:* `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16` (`.1`–`.254`).],
    [*NAT:* Schützt das LAN – von außen nicht direkt erreichbar.],
    [*Ports:* PVE `:8006` · PBS `:8007` · SSH `:22` · Web `:80/:443`.],
  ),
)

#keyword-slide(
  title: "Warum Tailscale?",
  section: "Tag 1 · Nachmittag",
  badge: "Konzept",
  doc: "Tailscale Installieren",
  next: "Tailscale installieren",
  headline: "Sicher ins Heimnetz – ganz ohne offene Ports.",
  keywords: (
    ("CGNAT / DS-Lite", "oft keine eigene IPv4"),
    ("Mesh-VPN", "direkt & verschlüsselt"),
    ("100.64.0.0/10", "kollidiert nie mit LAN"),
    ("Subnet Router", "1x PVE → ganzes Netz"),
  ),
)

#slide(
  title: "Tailscale installieren",
  section: "Tag 1 · Nachmittag",
  badge: "Praxis · Beamer",
  doc: "Tailscale Installieren",
  next: "Port Forwarding & DynDNS",
  bullets: (
    [*Setup:* Install-Skript + IP-Forwarding auf PVE.],
    [*Route:* `tailscale up --advertise-routes=<Netz>/24`.],
    [*Admin-Panel:* Key Expiry aus · Route an · MagicDNS & HTTPS.],
    [*Test:* `tailscale serve` auf `:8006` → per Handynetz öffnen.],
  ),
  cheatsheet-doc: "Tailscale Cheat Sheet",
  cheatsheet: (
    ("curl -fsSL https://tailscale.com/install.sh | sh", "Tailscale installieren"),
    ("tailscale up --advertise-routes=<Netz>/24", "Subnetz-Route teilen"),
    ("tailscale serve --bg https+insecure://localhost:8006", "PVE per HTTPS freigeben"),
    ("tailscale status  |  login.tailscale.com/admin", "Status / Admin-Panel"),
  ),
)

#keyword-slide(
  title: "Port Forwarding & DynDNS",
  section: "Tag 1 · Nachmittag",
  badge: "10-Min-Block",
  doc: "Port forwarding und DynDNS",
  next: "Tag 2: VM-Templates, Docker & Backups",
  headline: "Offene Ports werden in Minuten gescannt.",
  keywords: (
    ("Port Forwarding", "Ausnahme im Router-NAT"),
    ("Tabu", "nie PVE :8006, PBS :8007, SSH"),
    ("DynDNS", "fester Name bei neuer IP"),
    ("Empfehlung", "Tailscale > offene Ports"),
  ),
)

// ── TAG 2 ─────────────────────────────────────────────────────────────────────

#section-slide(
  label: "Tag 2",
  title: "VM-Templates, Docker & Backups",
  topics: (
    "VM-Template aufsetzen & SSH einrichten",
    "Docker installieren & OpenCloud starten",
    "Erstes PBS-Backup & Rollback testen",
    "Weitere Dienste per Compose (optional: IPv6)",
  ),
  doc: "Kursplan",
  next: "VM Template aufsetzen",
)

#slide(
  title: "VM Template aufsetzen",
  section: "Tag 2 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "VM Template Aufsetzen",
  next: "SSH & Keys",
  bullets: (
    [*Image:* Debian-13-Cloud-Image laden.],
    [*Snippet:* Guest Agent, `git`, `curl`, `zsh`, `unattended-upgrades`.],
    [*Template:* VM `9004` (Q35/OVMF/32 GB) → `qm template 9004`.],
    [*Klonen:* Full Clone → User, Key & IP → _Regenerate_ → Start.],
  ),
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("pvesm set local --content backup,iso,vztmpl,snippets", "Snippets aktivieren"),
    ("qm create 9004 ... && qm template 9004", "Template bauen"),
    ("Rechtsklick 9004 -> Clone (Full Clone)", "Neue VM klonen"),
    ("Cloud-Init -> User/Key/IP -> Regenerate", "Zugangsdaten setzen"),
  ),
)

#keyword-slide(
  title: "SSH & Keys",
  section: "Tag 2 · Vormittag",
  badge: "Konzept",
  doc: "SSH",
  next: "SSH einrichten",
  headline: "Server ohne Bildschirm steuern – per Key statt Passwort.",
  keywords: (
    ("Port 22", "verschlüsseltes Terminal"),
    ("Private Key", "bleibt geheim am Laptop"),
    ("Public Key (.pub)", "kommt auf den Server"),
    ("Ed25519", "moderner Standard"),
  ),
)

#slide(
  title: "SSH einrichten",
  section: "Tag 2 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "SSH",
  next: "Was ist Docker?",
  bullets: (
    [*Key erzeugen:* `ssh-keygen -t ed25519` auf dem Laptop.],
    [*Verteilen:* `.pub` ins Cloud-Init oder per `ssh-copy-id`.],
    [*Verbinden:* Fingerprint prüfen und mit `yes` bestätigen.],
    [*Abkürzung:* `~/.ssh/config` → einfach `ssh docker`.],
  ),
  cheatsheet-doc: "Terminal Cheat Sheet",
  cheatsheet: (
    ("ssh-keygen -t ed25519", "Schlüsselpaar erzeugen"),
    ("cat ~/.ssh/id_ed25519.pub", "Public Key anzeigen"),
    ("ssh-copy-id user@<IP>", "Key auf Server kopieren"),
    ("ssh user@<IP>  |  nano ~/.ssh/config", "Login / Kurzname"),
  ),
)

#keyword-slide(
  title: "Was ist Docker?",
  section: "Tag 2 · Vormittag",
  badge: "10-Min-Block",
  doc: "Docker installieren",
  next: "Docker Compose",
  headline: "App + Abhängigkeiten in einem Paket.",
  keywords: (
    ("Container vs. VM", "geteilter Kernel · Sekunden"),
    ("Image", "der Bauplan"),
    ("Container", "laufende Instanz"),
    ("Volume", "dauerhafte Daten"),
  ),
)

#keyword-slide(
  title: "Docker Compose",
  section: "Tag 2 · Vormittag",
  badge: "10-Min-Block",
  doc: "Docker installieren",
  next: "Docker installieren",
  headline: "Ein Ordner, eine compose.yaml, ein Befehl.",
  keywords: (
    ("compose.yaml", "Image · Ports · Volumes"),
    (".env", "Passwörter getrennt"),
    ("Ordnung", "/opt/stacks/<app>/"),
    ("Update", "pull && up -d"),
  ),
)

#slide(
  title: "Docker installieren",
  section: "Tag 2 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "Docker installieren",
  next: "OpenCloud mit Docker Compose",
  bullets: (
    [*Repo:* Offizielles Debian-Docker-Repo + GPG-Key.],
    [*Pakete:* `docker-ce` & `docker-compose-plugin`.],
    [*Rechte:* `usermod -aG docker $USER` + neu einloggen.],
    [*Test:* `docker run --rm hello-world`.],
  ),
  cheatsheet-doc: "Docker Cheat Sheet",
  cheatsheet: (
    ("sudo usermod -aG docker $USER", "User in docker-Gruppe"),
    ("docker compose up -d", "Stack starten / updaten"),
    ("docker compose logs -f", "Logs live mitlesen"),
    ("docker compose pull && docker compose up -d", "Stack aktualisieren"),
  ),
)

#slide(
  title: "OpenCloud mit Docker Compose",
  section: "Tag 2 · Vormittag",
  badge: "Praxis · Beamer",
  doc: "Opencloud",
  next: "Warum PBS so schnell ist",
  bullets: (
    [*Ordner:* `/opt/stacks/opencloud/` mit `config` & `data`.],
    [*Config:* `.env` (starkes Passwort) + `compose.yaml`.],
    [*Start:* `docker compose up -d` & Logs prüfen (`admin`).],
    [*HTTPS:* `tailscale serve --bg http://localhost:9200` + Doku.],
  ),
  cheatsheet-doc: "Docker Cheat Sheet",
  cheatsheet: (
    ("mkdir -p /opt/stacks/opencloud/{config,data}", "Ordner anlegen"),
    ("docker compose up -d", "OpenCloud starten"),
    ("tailscale serve --bg http://localhost:9200", "HTTPS via Tailscale"),
    ("docker compose ps  |  docker compose down", "Status / stoppen"),
  ),
)

#keyword-slide(
  title: "Warum PBS so schnell ist",
  section: "Tag 2 · Vormittag",
  badge: "Konzept",
  doc: "PBS Erstes Backup",
  next: "Backup & Rollback-Übung",
  headline: "Ein ungetestetes Backup ist kein Backup.",
  keywords: (
    ("Dirty Bitmaps", "nur geänderte Blöcke"),
    ("Deduplizierung", "jeder Block nur 1x"),
    ("Verify-Jobs", "prüfen gegen Bitrot"),
    ("Failure Alerts", "Mail / ntfy bei Fehlern"),
  ),
)

#slide(
  title: "Backup & Rollback-Übung",
  section: "Tag 2 · Nachmittag",
  badge: "Übung · Beamer",
  doc: "PBS Erstes Backup",
  next: "IPv6 (optional)",
  bullets: (
    [*Backup-Job:* Ziel PBS (ohne PBS-VM!) → _Run now_.],
    [*Kaputtmachen:* Datei löschen oder Config zerstören.],
    [*File Restore:* Einzelne Datei direkt zurückholen.],
    [*Full Restore:* Ganze VM zurückrollen & prüfen.],
  ),
  cheatsheet-title: "Restore & Docker",
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("VM -> Backup -> File Restore", "Einzeldatei laden"),
    ("VM -> Backup -> Restore", "Ganze VM zurückrollen"),
    ("qm snapshot <ID> vor-test", "Snapshot vor Tests"),
    ("docker compose up -d --force-recreate", "Container neu bauen"),
  ),
)

#keyword-slide(
  title: "IPv6 (optional)",
  section: "Tag 2 · Nachmittag",
  badge: "Optional",
  doc: "IPv6",
  next: "Tag 3: Offsite-Backup, Praxis & Ausblick",
  headline: "128 Bit – genug IPs, kein NAT, dafür Firewall.",
  keywords: (
    ("GUA (2000::/3)", "öffentlich pro Gerät"),
    ("ULA (fd00::/8)", "privates Heimnetz"),
    ("Firewall", "blockt Eingehendes"),
    ("Präfix-Wechsel", "täglich → Tailscale / DynDNS"),
  ),
)

// ── TAG 3 ─────────────────────────────────────────────────────────────────────

#section-slide(
  label: "Tag 3",
  title: "Offsite-Backup, Praxis & Ausblick",
  topics: (
    "Offsite-Backup & Verschlüsselung",
    "Dateisystem-Backup & Drive-Images",
    "Freies Arbeiten am eigenen Setup",
    "Ausblick: NAS-Alternativen, Sicherheit & Updates",
  ),
  doc: "Kursplan",
  next: "Offsite-Optionen",
)

#keyword-slide(
  title: "Offsite-Optionen",
  section: "Tag 3 · Vormittag",
  badge: "Konzept",
  doc: "Offsite Backup",
  next: "File System Backup",
  headline: "Besser automatisch & getestet als perfekt geplant.",
  keywords: (
    ("2. PBS bei Freunden", "Tailscale + PBS Sync"),
    ("Cloud-Speicher", "Hetzner Storage Box / B2"),
    ("USB-Rotation", "offline · manuell"),
    ("Verschlüsselung", "Key ≠ Backup-Ort!"),
  ),
)

#keyword-slide(
  title: "File System Backup",
  section: "Tag 3 · Vormittag",
  badge: "Konzept",
  doc: "File System Backup",
  next: "Backup – Zusammenfassung",
  headline: "Gezielte Ordner sichern – unabhängig vom OS.",
  keywords: (
    ("proxmox-backup-client", "Ordner direkt in PBS"),
    ("restic / borg", "verschlüsselt in Cloud"),
    ("Drive-Images", "Time Machine / Veeam · Zweit-Backup"),
    ("Sync ≠ Backup", "Syncthing spiegelt auch Fehler"),
  ),
)

#slide(
  title: "Backup – Zusammenfassung",
  section: "Tag 3 · Vormittag",
  badge: "Zusammenfassung",
  doc: "Offsite Backup",
  next: "Freies Arbeiten",
  bullets: (
    [*3-2-1 schließen:* Offsite schützt vor Feuer, Wasser, Diebstahl.],
    [*Verschlüsseln:* Clientseitig aktivieren + Key offline sichern.],
    [*Laptops / PCs:* Dateibackups statt nur Drive-Images.],
    [*Pflicht:* Restore regelmäßig testen – sonst kein Backup.],
  ),
)

#slide(
  title: "Freies Arbeiten",
  section: "Tag 3 · Nachmittag",
  badge: "Praxis · Beamer",
  doc: "Freies Arbeiten",
  next: "Ausblick: NAS-Alternativen",
  bullets: (
    [*Vorgehen:* 1–2 Projekte · Snapshot vorher · Doku danach.],
    [*Quick Wins:* Uptime Kuma · Vaultwarden · Homepage · Syncthing.],
    [*Alltags-Apps:* Immich · Paperless-ngx · AdGuard/Pi-hole · Home Assistant.],
    [*Fortgeschritten:* Eigene Domain · Hardening · Buddy-Backup · Lokale LLMs.],
  ),
)

#keyword-slide(
  title: "Ausblick: NAS-Alternativen",
  section: "Tag 3 · Ausblick",
  badge: "Ausblick",
  doc: "TrueNAS",
  next: "Ausblick: Sicherheit & Wartung",
  headline: "Alternativen zu unserem Proxmox-Setup.",
  keywords: (
    ("TrueNAS Scale", "ZFS-Profi · kostenlos"),
    ("HexOS", "simpel auf TrueNAS · Lizenz"),
    ("Synology", "reifes DSM · HW-Lock-in"),
    ("UGREEN NASync", "starke HW · offen für PVE"),
  ),
)

#keyword-slide(
  title: "Ausblick: Sicherheit & Wartung",
  section: "Tag 3 · Ausblick",
  badge: "Ausblick",
  doc: "Sicherheit",
  next: "Tag 4: Dokumentation & Umzug ins Heimnetz",
  headline: "Angriffsfläche klein halten – dann automatisieren.",
  keywords: (
    ("Keine offenen Ports", "Tailscale + 2FA + SSH-Keys"),
    ("Updates", "unattended · PVE manuell · WUD/Watchtower"),
    ("Alerts", "PVE/PBS ntfy + Uptime Kuma"),
    ("Verschlüsselung", "Key weg = Daten weg"),
  ),
)

// ── TAG 4 ─────────────────────────────────────────────────────────────────────

#section-slide(
  label: "Tag 4",
  title: "Dokumentation & Umzug ins Heimnetz",
  topics: (
    "Alles Wichtige im eigenen Vault festhalten",
    "IP-Adressen & Netzwerkkonfiguration anpassen",
    "Checkliste: Server zuhause wieder in Betrieb nehmen",
  ),
  doc: "Zuhause einrichten (Heim-IP)",
  next: "Dokumentation abschließen",
)

#slide(
  title: "Dokumentation abschließen",
  section: "Tag 4",
  badge: "Wichtig · Beamer",
  doc: "Mein Homelab",
  next: "Zuhause anstecken – Überblick",
  bullets: (
    [*Mein Homelab:* Hardware, BIOS-Taste, VMs, Ports & Backup-Plan.],
    [*Keine Secrets:* Passwörter in Passwortmanager · Key auf Papier.],
    [*Privat sichern:* Neues privates Repo (Fork bleibt öffentlich!).],
    [*Wartung:* Monatliche Update-Checkliste + Änderungslog.],
  ),
)

#keyword-slide(
  title: "Zuhause anstecken – Überblick",
  section: "Tag 4",
  badge: "Überblick",
  doc: "Zuhause einrichten (Heim-IP)",
  next: "Zuhause einrichten (Heim-IP)",
  headline: "Anderes Subnetz zuhause → 4 Stellen anpassen.",
  keywords: (
    ("1. Heimnetz", "Subnetz & freie IP prüfen"),
    ("2. PVE", "interfaces & hosts ändern"),
    ("3. VMs & PBS", "DHCP + Router-Reservierung"),
    ("4. Tailscale", "neue Heim-Route freigeben"),
  ),
)

#slide(
  title: "Zuhause einrichten (Heim-IP)",
  section: "Tag 4",
  badge: "Checkliste · Beamer",
  doc: "Zuhause einrichten (Heim-IP)",
  next: none,
  bullets: (
    [*Heimnetz:* Subnetz (z. B. `192.168.178.0/24`) & freie IP prüfen.],
    [*PVE:* `/etc/network/interfaces` & `/etc/hosts` ändern → Reboot.],
    [*VMs & PBS:* DHCP + Reservierung · PBS-IP in `Storage -> pbs`.],
    [*Tailscale:* Neue Route bewerben, freigeben & alte löschen.],
  ),
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("nano /etc/network/interfaces", "Heim-IP & Gateway setzen"),
    ("nano /etc/hosts", "PVE-IP aktualisieren"),
    ("systemctl restart networking", "Netzwerk neu laden"),
    ("tailscale up --advertise-routes=<Heim>/24", "Neue Route aktivieren"),
  ),
)
