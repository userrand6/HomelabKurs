---
up: "[[Übersicht]]"
aliases:
  - Terminal
  - Shell
  - Bash
  - CLI
tags:
  - cheatsheet
---
## Navigation & Dateien
| Befehl | Bedeutung |
| --- | --- |
| pwd | Aktuellen Ordner anzeigen |
| ls / ls -la | Dateien anzeigen (-la inkl. versteckte & Details) |
| cd ordner | In Ordner wechseln |
| cd .. | Einen Ordner nach oben |
| cd ~ | Ins Home-Verzeichnis |
| mkdir ordner | Neuen Ordner erstellen |
| cp quelle ziel | Datei kopieren (Ordner: cp -r) |
| mv alt neu | Verschieben oder umbenennen |
| rm datei | Datei löschen (Ordner: rm -r, kein Papierkorb!) |

## Dateien ansehen & bearbeiten
| Befehl | Bedeutung |
| --- | --- |
| cat datei | Kompletten Inhalt ausgeben |
| less datei | Seitenweise lesen (q zum Beenden) |
| nano datei | Einfacher Editor (Strg+O speichern, Strg+X beenden) |
| tail -f logfile | Log live mitlesen (Strg+C stoppt) |

## SSH, Netzwerk & System
| Befehl | Bedeutung |
| --- | --- |
| ssh user@IP | Per SSH auf Server verbinden (siehe [[SSH]]) |
| ping IP | Prüfen ob Server erreichbar ist (Strg+C stoppt) |
| ip a | Eigene IP-Adressen anzeigen |
| df -h | Freien Speicherplatz anzeigen |
| htop | CPU- und RAM-Auslastung live (q zum Beenden) |
| sudo befehl | Befehl mit Admin-Rechten ausführen |
| sudo apt update && sudo apt upgrade | System updaten (Debian / Ubuntu) |

## Nützliche Shortcuts im Terminal
| Taste | Bedeutung |
| --- | --- |
| Tab | Autovervollständigen (Befehle & Dateinamen) |
| Pfeil hoch / runter | Letzte Befehle durchblättern |
| Strg+R | In alten Befehlen suchen |
| Strg+C | Laufenden Befehl abbrechen |
| Strg+L | Bildschirm aufräumen |

## Siehe auch
- [[ZSH]] - Oh My Zsh, Hostname im Fenstertitel & weitere Shortcuts
- [[VIM]] - Vim-Kurzübersicht
