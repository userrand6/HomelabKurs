# Kein Backup, kein Mitleid! – Homelab-Kurs

Kurs-Materialien und Dokumentations-Vorlage für einen 4-tägigen Einsteiger-Homelab-Kurs (ohne Vorkenntnisse): Weg von Google Fotos, OneDrive & Co. hin zu einem eigenen, sauber gesicherten Heimserver mit Proxmox VE, Proxmox Backup Server, Tailscale und Docker.

## Schnellstart (in Obsidian nutzen)

1. **Repo holen:** Entweder per Git klonen:
   ```bash
   git clone https://github.com/userrand6/HomelabKurs.git
   ```
   oder oben rechts auf **Code → Download ZIP** klicken und entpacken (kein Git nötig).
2. **In Obsidian öffnen:** Obsidian installieren (siehe [Obsidian Installieren](Obsidian%20Installieren.md)) → **Open folder as vault** → diesen Ordner auswählen.
   - *Ohne Obsidian:* Alle Dateien sind normales Markdown und lassen sich auch direkt hier auf GitHub, in VS Code (+ Foam) oder jedem Texteditor nutzen.
3. **Loslegen:** Starte in der [Übersicht](%C3%9Cbersicht.md) oder direkt im [Kursplan](Kursplan.md). Deine eigenen IPs, VMs und Dienste hältst du in [Mein Homelab](Mein%20Homelab.md) fest.

## Kurs-Überblick

- **Tag 1 – Grundlagen, Proxmox, Backup & Fernzugriff:**
  [Vorstellung](Vorstellung.md) · [Obsidian Installieren](Obsidian%20Installieren.md) · [Proxmox PVE installieren](Proxmox%20PVE%20installieren.md) · [Virtualisierung und PVE Basics](Virtualisierung%20und%20PVE%20Basics.md) · [RAID und ZFS](RAID%20und%20ZFS.md) · [PBS VM installieren](PBS%20VM%20installieren.md) · [321 Backup Strategie](321%20Backup%20Strategie.md) · [IP Adressen](IP%20Adressen.md) · [Tailscale Installieren](Tailscale%20Installieren.md) · [Port forwarding und DynDNS](Port%20forwarding%20und%20DynDNS.md)
- **Tag 2 – VM-Templates, SSH, Docker & erstes Backup:**
  [VM Template Aufsetzen](VM%20Template%20Aufsetzen.md) · [SSH](SSH.md) · [Docker installieren](Docker%20installieren.md) · [Opencloud](Opencloud.md) · [PBS Erstes Backup](PBS%20Erstes%20Backup.md) · Optional: [IPv6](IPv6.md)
- **Tag 3 – Offsite-Backups, Freies Arbeiten & Ausblick:**
  [Offsite Backup](Offsite%20Backup.md) · [File System Backup](File%20System%20Backup.md) · [Freies Arbeiten](Freies%20Arbeiten.md) ([Immich](Immich.md), [Paperless-ngx](Paperless-ngx.md), [Vaultwarden](Vaultwarden.md), [Syncthing](Syncthing.md), [AdGuard Home & Pi-hole](AdGuard%20Home%20%26%20Pi-hole.md), [Homepage](Homepage.md), [Uptime Kuma & Updates](Uptime%20Kuma%20%26%20Updates.md), [Lokale LLMs](Lokale%20LLMs.md), [Home Assistant](Home%20Assistant.md), [Weitere Selfhosted Tools](Weitere%20Selfhosted%20Tools.md)) · Ausblick: [TrueNAS](TrueNAS.md), [HexOS](HexOS.md), [Syno](Syno.md), [Ugreen](Ugreen.md), [Alter Laptop & Raspberry Pi](Alter%20Laptop%20%26%20Raspberry%20Pi.md), [Sicherheit](Sicherheit.md), [Heimserver Hardening](Heimserver%20Hardening.md), [Datenverschlüsselung](Datenverschl%C3%BCsselung.md), [HTTPS & Eigene Domain](HTTPS%20%26%20Eigene%20Domain.md)
- **Tag 4 – Zuhause anstecken & fertig:**
  [Zuhause einrichten (Heim-IP)](Zuhause%20einrichten%20%28Heim-IP%29.md) · Eigene Doku in [Mein Homelab](Mein%20Homelab.md) abschließen

## Cheat Sheets

- [Terminal Cheat Sheet](Terminal%20Cheat%20Sheet.md)
- [PVE Cheat Sheet](PVE%20Cheat%20Sheet.md)
- [Docker Cheat Sheet](Docker%20Cheat%20Sheet.md)
- [Tailscale Cheat Sheet](Tailscale%20Cheat%20Sheet.md)

## Eigene Notizen auf GitHub sichern (Privates Repo)

**Wichtig:** Ein GitHub-Fork eines öffentlichen Repositories kann auf GitHub **nicht** auf *Private* gestellt werden!

Wenn du deine eigenen Notizen (z. B. `Mein Homelab.md` mit deinen Heim-IPs und Diensten) auf GitHub sichern möchtest, lege stattdessen ein **neues privates Repository** an und pushe deinen Ordner dorthin (oder nutze **Use this template**, falls aktiviert):

```bash
# Nach dem Klonen das Remote auf dein neues privates Repo umbiegen:
git remote set-url origin <DEINE-PRIVATE-REPO-URL>
git push -u origin main
```

Unabhängig davon gilt immer: **niemals echte Passwörter, Private Keys oder Encryption Keys committen** (die gehören in einen Passwortmanager).

## Hinweis zur Erstellung (KI-Nutzung)

Kurskonzept, Struktur, Themenauswahl und Praxistipps stammen von der Kursleitung. Signifikante Teile der Texte, Übersichten und Beispiel-Vorlagen in diesem Repository wurden mit KI-Unterstützung erstellt bzw. ausformuliert und anschließend geprüft und angepasst.

## Lizenz

Die Kursmaterialien und Texte in diesem Repository stehen unter der [Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](https://creativecommons.org/licenses/by-sa/4.0/deed.de) Lizenz (siehe [LICENSE](LICENSE)). Du darfst die Inhalte frei verwenden, anpassen und weitergeben – bei Namensnennung und Weitergabe unter derselben Lizenz.

Enthaltene Konfigurations- und Code-Snippets (z. B. `compose.yaml` und Shell-Befehle) dürfen darüber hinaus frei ohne Einschränkung verwendet werden (MIT).
