---
up: "[[Kursplan]]"
aliases:
  - Intro
  - Einführung
  - Kursstart
tags:
next: "[[Obsidian Installieren]]"
---
## Wer bist du?
## Warum hast du den Kurs gewählt?
## Wünsche?
## Was hast du an Hardware dabei?

# Grundlegende idee von dem Kurs:
- Haben extrem viel für die Kurze Zeit vor
- Hauptziel ist es, das ihr einen Sicheren und funktionierenden Server am ende habt
- Beware: Ihr werdet auch nach dem Kurs noch Anfänger sein, aber grade mit LLMs könnt ihr trotzdem Extrem viel erreichen. Das ist OK! Aber Achtung: Je weniger ihr wisst was ihr tut, desto wichtiger sind backups
- Architektur die ich mit euch aufbauen werde:
	- Ziel: Es euch möglichst einfach machen das richtige zu tun
	- Alternative: HexOS: einmalig teuer, macht dann das meiste was wir hier machen für euch
	- Proxmox Server
		- Warum?
			- Gute UI, hervorragende Inkrementelle Backups, Viele Community Ressourcen
			- Drawbacks: Minimal mehr Overhead als alternativen (Für euch absolut egal), aber einiges Robuster, insbesondere durch die Backups
	- Proxmox Backup Server
		- Intuitive Verwaltung von Inkrementellen backups -> Ihr könnt viel ausprobieren und Wenig kaputt machen
	- Docker für dienste
	- Tailscale für zugriff
- Hoffentlich guter middle ground für Alle:
	- Wenn ihr so ein Setup wollt, perfekt
	- Wenn ihr nen einfacheres setup wollt, kriegt ihr gute Grundlagen, und einfach bleibt auch oft nicht einfach
## Alle Mal aufstellen nach vorwissen, Sitzordnung 2er Teams nicht durchmischt, Teams mit viel Erfahrung bitte neben Teams mit weniger setzen


# [[Kursplan]] Vorstellen, dann Obsidian installieren
