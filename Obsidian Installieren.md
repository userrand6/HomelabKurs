---
up: "[[Kursplan]]"
aliases:
  - Obsidian
  - Dokumentation
tags:
next: "[[Proxmox PVE installieren]]"
---
## Dokumentation
Eins der wichtigsten Dinge an einem Homelab ist die Dokumentation. Ihr werdet vergessen was ihr getan habt, da kann euch eine ausreichende dokumentation sehr viel Zeit und nerven sparen.

Daher meine Empfehlung: Probiert Obsidian für diesen Kurs aus.

# Obsidian Installieren
Im Kurs am schnellsten direkt vom lokalen Fileserver laden (spart LTE): http://10.0.2.10:8080/files/

### Mac
```bash
brew install obsidian
```
oder .dmg von http://10.0.2.10:8080/files/ (zuhause: https://obsidian.md/download)
### Linux
```bash
# Flatpak (funktioniert auf fast jeder Distro)
flatpak install flathub md.obsidian.Obsidian

# Arch

sudo pacman -S obsidian
```

oder AppImage / .deb von http://10.0.2.10:8080/files/ (zuhause: https://obsidian.md/download)
### Windows
```powershell
winget install Obsidian.Obsidian
```
oder Installer (.exe) von http://10.0.2.10:8080/files/ (zuhause: https://obsidian.md/download)

# Dieses Repo Klonen
Im Kurs am schnellsten als ZIP vom Fileserver: http://10.0.2.10:8080/files/HomelabKurs.zip (entpacken und fertig)

oder über GitHub / Git:
https://github.com/userrand6/HomelabKurs.git - Code - Download ZIP

oder

```
git clone https://github.com/userrand6/HomelabKurs.git
```



# In Obsidian öffnen: (File-Open Vault)
![[Pasted image 20261218201129.png|160]]

# Wichtige Shortcuts
| Mac | Windows / Linux | Funktion |
| --- | --- | --- |
| Cmd+O | Strg+O | Quick Switcher: blitzschnell jede Notiz suchen & öffnen (wichtigster Shortcut!) |
| Cmd+P | Strg+P | Command Palette: alle Obsidian-Befehle suchen |
| Cmd+Shift+F | Strg+Shift+F | Volltextsuche im ganzen Vault |
| Cmd+F | Strg+F | In aktueller Notiz suchen |
| Cmd+N | Strg+N | Neue Notiz erstellen |
| Cmd+E | Strg+E | Zwischen Bearbeiten und Leseansicht wechseln |
| Cmd+W | Strg+W | Aktuellen Tab schließen |
| Cmd+Klick | Strg+Klick | Link in neuem Tab öffnen |
| Zweimal [ tippen | Zweimal [ tippen | Link zu anderer Notiz einfügen |
| / tippen | / tippen | Slash-Command (Tabelle, Codeblock, Callout einfügen) |

# Alternativen (Open Source / ohne Obsidian)
- Alles hier ist normales Markdown -> ihr könnt den Ordner auch einfach direkt in einem anderen Editor öffnen
- Ein paar Obsidian-Extras fallen dann weg (Graph View, klickbare up/next-Properties, ggf. Bildvorschauen)
- Gute Alternativen:
	- VS Code / VSCodium + [Foam](https://foambubble.github.io/foam/): Repo als Ordner öffnen, bringt Wikilinks, Backlinks und Graph View mit
	- Neovim + [obsidian.nvim](https://github.com/epwalsh/obsidian.nvim): für alle, die schon Neovim nutzen (Wikilinks, Frontmatter, aliases im Terminal)