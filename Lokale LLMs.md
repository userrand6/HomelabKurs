---
up: "[[Docker]]"
aliases:
  - Local LLM
  - LLM
  - KI
  - Ollama
  - Qwen
  - Strata
tags:
---
## Links
- Ollama: https://ollama.com
- Open WebUI Projekt: https://github.com/open-webui/open-webui
- Open WebUI Docker Getting Started: https://docs.openwebui.com/getting-started/

## Hinweis vorab: Alles ändert sich extrem schnell
- Im Bereich lokaler KI passiert aktuell in wenigen Monaten so viel wie anderswo in Jahren
- Konkrete Modellnamen, Quantisierungen und Engines unten sind eine Momentaufnahme – schaut in ein paar Monaten einfach nach den jeweils aktuellen Modellen und Engines, die Grundprinzipien bleiben aber gleich

## Warum lokale LLMs im Homelab
- 100 % privat: eure Texte, Dokumente und Fragen verlassen nie euer eigenes Netz
- Keine laufenden Abo- oder API-Kosten, funktioniert auch offline
- Realistische Erwartung auf kleinem Homelab (ohne dicke GPU): langsamer und schwächer als große Cloud-Modelle, aber für Zusammenfassungen, Entwürfe, lokale Suche und Privatsphäre erstaunlich brauchbar

## Was auf kleiner Hardware (CPU + 8 GB RAM) geht
- Quantisierung (z. B. 4-Bit / Q4 GGUF): schrumpft Modelle auf einen Bruchteil der Größe (Vergleichbar zu Modellen aus 2024)
- Beispiel Qwen 3.5 (kleine Varianten wie Qwen3.5-2B oder Qwen3.5-4B in Q4):
	- Läuft komplett auf der CPU schon ab ca. 8 GB RAM ohne Grafikkarte
	- Geschwindigkeit: je nach CPU ein paar bis ~10+ Tokens pro Sekunde (reicht gut zum Mitlesen)
	- Tipp bei 8 GB RAM: Kontextfenster klein halten (z. B. 4096 Tokens), sonst frisst der KV-Cache den RAM voll

## Größere Modelle smart ausführen: Qwen4 + Strata
- Mixture-of-Experts (MoE) wie Qwen4-35B-A3B: insgesamt riesiges Modell (~35 Mrd. Parameter plus N-gram-Wissen), aber pro Wort werden nur ca. 3 Mrd. Parameter aktiv berechnet -> viel schneller als klassische dichte Modelle
- Strata (Open-Source Inference-Engine): streamt große MoE-Modelle clever über mehrere Speicherebenen (häufig genutzte Teile bleiben im schnellen VRAM / RAM, kalte Experten werden bei Bedarf blitzschnell aus RAM oder NVMe-SSD nachgeladen)
- Macht selbst große, sehr starke Modelle auf bezahlbarer Consumer-Hardware nutzbar

## Schnellstart mit Ollama + Open WebUI
1. Ollama auf der Docker-VM (oder direkt auf dem Laptop) installieren und kleines Modell starten:
```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama run qwen3.5:2b
```
(Bei genug freiem RAM auch qwen3.5:4b testen)

2. Optional ChatGPT-ähnliche Weboberfläche (Open WebUI) per Docker Compose (~/docker/open-webui/compose.yaml):
```yaml
services:
  open-webui:
    image: ghcr.io/open-webui/open-webui:main
    restart: unless-stopped
    ports:
      - "3002:8080"
    extra_hosts:
      - "host.docker.internal:host-gateway"
    environment:
      OLLAMA_BASE_URL: http://host.docker.internal:11434
    volumes:
      - ./data:/app/backend/data
```
- Starten mit docker compose up -d -> im Browser auf Port 3002 öffnen (oder per tailscale serve)
- Alternative ohne Docker: llama.cpp (maximale Kontrolle auf CPU) oder Strata (für große MoE-Modelle wie Qwen4)
