---
up: "[[Backup]]"
aliases:
  - 3-2-1 Backup
  - 3-2-1 Regel
  - Backup Strategie
tags:
next: "[[PBS VM installieren]]"
---
## Kurzzusammenfassung: Ein Fehler darf nur eine der 3 Datenkopien zerstören
- Was ist Problematisch an:
	- Separate Backupplatte im PC
	- Backuplatte und Offsite Backup Platte zusammen kaufen
	- Daten sind zwischen Laptop und Server Live Synchronisiert
	- weitere ideen


## 321 LLM
**Die 3-2-1-Backup-Regel**

Ein Backup schützt immer nur vor den Katastrophen, die es selbst überlebt. Die 3-2-1-Regel ist das Minimum, damit kein einzelner Fehler deine Daten dauerhaft vernichtet:

- **3 Kopien deiner Daten:** Das Original plus **zwei** Backups. _(Schützt vor versehentlichem Löschen, kaputten Updates und einzelnen Dateifehlern.)_
    
- **2 verschiedene Medien bzw. Systeme:** Die Kopien dürfen nicht auf derselben Festplatte oder demselben Rechner liegen – z. B. Server-SSD und separate externe Platte/NAS. _(Schützt vor Hardware-Defekt, kaputtem Netzteil oder Host-Crash.)_
    
- **1 Kopie räumlich getrennt (Offsite):** Mindestens ein Backup liegt an einem anderen physischen Ort – z. B. verschlüsselt in der Cloud oder bei Freunden/Familie. _(Schützt vor Feuer, Wasserschaden, Einbruch und Blitzschlag.)_

