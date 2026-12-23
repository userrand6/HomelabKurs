// Kein Backup, kein Mitleid! – Präsentationsgerüst + eine Demo-Folie
// Lightmode: typst compile slides/BackupKursWA2627.typ slides/BackupKursWA2627.pdf
// Darkmode:  typst compile --input dark=true slides/BackupKursWA2627.typ slides/BackupKursWA2627_dark.pdf
// Beides:    ./slides/build.sh   (oder --light / --dark)
// Live-Vorschau Darkmode: typst watch --input dark=true slides/BackupKursWA2627.typ slides/BackupKursWA2627_dark.pdf

#import "template.typ": homelab-slides, title-slide, section-slide, slide

// Optionaler Toggle direkt in der Datei: dark: true / false (Standard: auto via --input dark=true)
#show: homelab-slides.with(
  course: "Kein Backup, kein Mitleid!",
  // dark: true,
)

// ── Titelfolie ────────────────────────────────────────────────────────────────

#title-slide(
  title: "Kein Backup, kein Mitleid!",
  subtitle: "Kontrolle über eigene Fotos, Dokumente & Backups – mit Proxmox, Docker & Tailscale",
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
  next: "Proxmox PVE installieren (Demo)",
)

// Auskommentierte Platzhalter – später bei Bedarf aktivieren:
// #slide(
//   title: "Vorstellung",
//   section: "Tag 1 · Vormittag",
//   doc: "Vorstellung",
//   next: "Obsidian Installieren",
//   bullets: (
//     [*Punkt 1:* ...],
//     [*Punkt 2:* ...],
//     [*Punkt 3:* ...],
//     [*Punkt 4:* ...],
//   ),
// )
//
// #slide(
//   title: "Obsidian installieren",
//   section: "Tag 1 · Vormittag",
//   doc: "Obsidian Installieren",
//   next: "Proxmox PVE installieren",
//   bullets: (
//     [*Punkt 1:* ...],
//     [*Punkt 2:* ...],
//     [*Punkt 3:* ...],
//     [*Punkt 4:* ...],
//   ),
//   // cheatsheet: (
//   //   ("Cmd+O / Strg+O", "Quick Switcher – Notiz öffnen"),
//   // ),
// )

// ── DEMO-FOLIE (einzige inhaltlich ausgefüllte Folie) ────────────────────────

#slide(
  title: "Proxmox PVE installieren",
  section: "Tag 1 · Vormittag",
  badge: "Demo-Folie",
  doc: "Proxmox PVE installieren",
  next: "Virtualisierung und PVE Basics",
  bullets: (
    [*Boot-Stick & BIOS:* ISO flashen, UEFI aktivieren, Secure Boot aus, VT-x / AMD-V an.],
    [*Installation:* ZFS (RAID0 / RAID1) wählen, feste Kurs-IP und FQDN (`pve.home.arpa`) setzen.],
    [*Erster Login:* Web-UI per HTTPS auf Port 8006 öffnen, `root` und Passphrase nutzen.],
    [*Updates aktivieren:* Enterprise-Repo deaktivieren und `No-Subscription`-Repo hinzufügen.],
  ),
  cheatsheet-doc: "PVE Cheat Sheet",
  cheatsheet: (
    ("F2 / Entf / F12", "BIOS/UEFI oder Boot-Menü beim Start"),
    ("https://<PVE-IP>:8006", "Proxmox Web-Oberfläche im Browser"),
    ("apt update && apt dist-upgrade", "PVE-Host im Terminal aktualisieren"),
    ("qm list  |  zpool status", "VMs und ZFS-Plattenstatus prüfen"),
  ),
)

// #slide(
//   title: "Virtualisierung und PVE Basics",
//   section: "Tag 1 · Vormittag",
//   doc: "Virtualisierung und PVE Basics",
//   next: "RAID und ZFS",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "RAID und ZFS",
//   section: "Tag 1 · Vormittag",
//   doc: "RAID und ZFS",
//   next: "PBS VM installieren",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "PBS VM installieren",
//   section: "Tag 1 · Nachmittag",
//   doc: "PBS VM installieren",
//   next: "321 Backup Strategie",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "3-2-1-Backup-Strategie",
//   section: "Tag 1 · Nachmittag",
//   doc: "321 Backup Strategie",
//   next: "IP Addressen",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "IP-Adressen & Heimnetz",
//   section: "Tag 1 · Nachmittag",
//   doc: "IP Addressen",
//   next: "Tailscale Installieren",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "Tailscale installieren",
//   section: "Tag 1 · Nachmittag",
//   doc: "Tailscale Installieren",
//   next: "Port forwarding und DynDNS",
//   cheatsheet-doc: "Tailscale Cheat Sheet",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )
//
// #slide(
//   title: "Port Forwarding & DynDNS",
//   section: "Tag 1 · Nachmittag",
//   doc: "Port forwarding und DynDNS",
//   next: "Tag 2: VM-Templates, Docker & Backups",
//   bullets: (
//     // max. 4 Stichpunkte
//   ),
// )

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
  next: "VM Template Aufsetzen",
)

// #slide(
//   title: "VM Template aufsetzen",
//   section: "Tag 2 · Vormittag",
//   doc: "VM Template Aufsetzen",
//   next: "SSH",
//   bullets: (),
// )
//
// #slide(
//   title: "SSH",
//   section: "Tag 2 · Vormittag",
//   doc: "SSH",
//   next: "Docker installieren",
//   cheatsheet-doc: "Terminal Cheat Sheet",
//   bullets: (),
// )
//
// #slide(
//   title: "Docker installieren",
//   section: "Tag 2 · Vormittag",
//   doc: "Docker installieren",
//   next: "Opencloud",
//   cheatsheet-doc: "Docker Cheat Sheet",
//   bullets: (),
// )
//
// #slide(
//   title: "OpenCloud mit Docker Compose",
//   section: "Tag 2 · Vormittag",
//   doc: "Opencloud",
//   next: "PBS Erstes Backup",
//   cheatsheet-doc: "Docker Cheat Sheet",
//   bullets: (),
// )
//
// #slide(
//   title: "PBS: Erstes Backup",
//   section: "Tag 2 · Vormittag",
//   doc: "PBS Erstes Backup",
//   next: "PBS Rollback & weitere Dienste",
//   bullets: (),
// )
//
// #slide(
//   title: "PBS: Rollback & weitere Dienste",
//   section: "Tag 2 · Nachmittag",
//   doc: "PBS Erstes Backup",
//   next: "IPv6 (optional)",
//   bullets: (),
// )
//
// #slide(
//   title: "IPv6 (optional)",
//   section: "Tag 2 · Nachmittag",
//   doc: "IPv6",
//   next: "Tag 3: Offsite-Backup, Praxis & Ausblick",
//   bullets: (),
// )

// ── TAG 3 ─────────────────────────────────────────────────────────────────────

#section-slide(
  label: "Tag 3",
  title: "Offsite-Backup, Praxis & Ausblick",
  topics: (
    "Offsite-Backup einrichten",
    "Dateisystem-Backup verstehen & testen",
    "Freies Arbeiten am eigenen Setup",
    "Ausblick: TrueNAS, HexOS, Synology, Ugreen & Sicherheit",
  ),
  doc: "Kursplan",
  next: "Offsite Backup",
)

// #slide(
//   title: "Offsite Backup",
//   section: "Tag 3",
//   doc: "Offsite Backup",
//   next: "File System Backup",
//   bullets: (),
// )
//
// #slide(
//   title: "File System Backup",
//   section: "Tag 3",
//   doc: "File System Backup",
//   next: "Freies Arbeiten",
//   bullets: (),
// )
//
// #slide(
//   title: "Freies Arbeiten",
//   section: "Tag 3",
//   doc: "Freies Arbeiten",
//   next: "Ausblick: Alternativen & Sicherheit",
//   bullets: (),
// )
//
// #slide(
//   title: "Ausblick: Alternativen & Sicherheit",
//   section: "Tag 3",
//   doc: "Sicherheit",
//   next: "Tag 4: Dokumentation & Umzug ins Heimnetz",
//   bullets: (
//     // TrueNAS, HexOS, Synology, Ugreen, Sicherheit
//   ),
// )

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
  next: none,
)

// #slide(
//   title: "Dokumentation abschließen",
//   section: "Tag 4",
//   doc: "Mein Homelab",
//   next: "Zuhause einrichten (Heim-IP)",
//   bullets: (),
// )
//
// #slide(
//   title: "Zuhause einrichten (Heim-IP)",
//   section: "Tag 4",
//   doc: "Zuhause einrichten (Heim-IP)",
//   next: none,
//   cheatsheet-doc: "PVE Cheat Sheet",
//   bullets: (),
// )
