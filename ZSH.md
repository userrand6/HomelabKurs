---
up: "[[Terminal Cheat Sheet]]"
aliases:
  - Oh My Zsh
  - omz
  - Zsh
tags:
---
## Installation (Zsh + Oh My Zsh)
- Zsh + Oh My Zsh machen das Terminal deutlich komfortabler (bessere Tab-Vervollständigung, praktische Aliase, Verlaufssuche)
- In unserem VM-Template ([[VM Template Aufsetzen]]) sind zsh und git schon vorinstalliert
- Installation (auf Debian-VMs mit sudo; auf Proxmox VE / PBS als root ohne sudo):
```bash
sudo apt install -y zsh git curl
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```
- Falls /sbin nicht im PATH liegt (z. B. für Admin-Befehle auf älteren Debian-Systemen), in ~/.zshrc ergänzen:
```bash
export PATH="/sbin:$PATH"
```

## Hostname als Terminaltitel
⚫️ ⚪️ 🔴 🔵 🟣 ​​🟠​ 🟡​ 🟢​ ​🟣 ​🟤​ 🔺 🔻 🔸 🔹 🔶 🔷 🔳 🔲 ▪️ ▫️ ◾️ ◽️ ◼️ ◻️ ⬛️ ⬜️ ​🟥 ​🟧​ 🟨​ 🟩​ 🟦 ​🟪​ ​🟫​

```zsh
# Vor "source $ZSH/oh-my-zsh.sh" in ~/.zshrc aktivieren
sed -i 's/^# *DISABLE_AUTO_TITLE="true"/DISABLE_AUTO_TITLE="true"/' ~/.zshrc
sed -i "s/^# *zstyle ':omz:update' frequency.*/zstyle ':omz:update' frequency 90/" ~/.zshrc

cat << 'EOF' >> ~/.zshrc

# Hostname + Icon + aktueller Ordner als Fenstertitel
export TITLE_ICON="🔷"

_set_window_title() {
  printf '\033]0;%s%s%s\007' "$HOST" "$TITLE_ICON" "${PWD##*/}"
}
_set_window_title
chpwd() {
  _set_window_title
}

# Eigenen Fenstertitel manuell setzen (wird erst beim nächsten cd überschrieben)
set-title() {
  printf '\033]0;%s\007' "$*"
}

setopt HIST_FIND_NO_DUPS
# Optional: ssh-agent automatisch starten
# if [ -z "$SSH_AUTH_SOCK" ]; then
#   eval "$(ssh-agent -s)"
# fi
EOF

[ -f ~/.bash_history ] && cat ~/.bash_history >> ~/.zsh_history
omz reload
```

## Minimal (nur doppelte Verlaufseinträge ausblenden)
```zsh
echo 'setopt HIST_FIND_NO_DUPS' >> ~/.zshrc && omz reload
```

## Wichtige Oh-My-Zsh-Befehle & Shortcuts
- omz update: Oh My Zsh aktualisieren
- omz reload: Änderungen an ~/.zshrc neu laden (immer omz reload statt source ~/.zshrc nutzen!)
- uninstall_oh_my_zsh: Oh My Zsh wieder deinstallieren
- Strg+R: Rückwärts in alten Befehlen suchen
- Strg+A / Strg+E: An den Anfang / das Ende der Zeile springen

## Praktische History- & Ordner-Shortcuts

### History-Ausdrücke
| Ausdruck | Beispiel | Bedeutung |
| --- | --- | --- |
| !! | sudo !! | Letzter Befehl (z. B. nochmal mit sudo) |
| !* | vim !* | Alle Parameter des letzten Befehls |
| !^ | | Erster Parameter des letzten Befehls |
| !$ | | Letzter Parameter des letzten Befehls |
| !?ls Tab | sudo !?mv Tab | Befehl und Parameter des letzten passenden Befehls |

### Oh-My-Zsh-Befehle & Verzeichnis-Aliase
| Befehl / Alias | Bedeutung |
| --- | --- |
| alias | Alle aktiven Aliase anzeigen |
| md ordner | mkdir -p (Ordner inkl. Unterordner anlegen) |
| rd ordner | rmdir (leeren Ordner löschen) |
| take ordner / URL | Ordner anlegen & reinwechseln (oder Git-Repo / Archiv laden & reinwechseln) |
| zsh_stats | Top 20 der am häufigsten genutzten Befehle |
| .. / ... / .... | 1 / 2 / 3 Ordner nach oben wechseln |
| - | Zum letzten besuchten Ordner zurückwechseln |
| d | Letzte besuchte Ordner mit Nummer anzeigen (dirs -v) |
| 1 bis 9 | Zu Ordner Nummer 1 bis 9 aus d wechseln (cd -1 bis cd -9) |

## Links
- Oh My Zsh Cheatsheet: https://github.com/ohmyzsh/ohmyzsh/wiki/Cheatsheet
- Oh My Zsh Git-Cheatsheet: https://kapeli.com/cheat_sheets/Oh-My-Zsh_Git.docset/Contents/Resources/Documents/index
- Bash-Cheatsheet: https://gist.github.com/2KAbhishek/9c6d607e160b0439a186d4fbd1bd81df
