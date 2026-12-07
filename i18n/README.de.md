# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · **🇩🇪 Deutsch** · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

Eine schlichte, aber informationsdichte **Statuszeile für [Claude Code](https://claude.com/claude-code)**: ein einziges Bash-Skript, außer `jq` keine weiteren Abhängigkeiten. Sie zeigt in einer Zeile das Modell, den aktuellen Ordner, den Git-Branch, die Auslastung des Kontextfensters und den Verbrauch deiner Abo-Limits.

Wer täglich mit Claude Code arbeitet, sieht so, wie viel Kontext und Limit noch übrig ist, bevor es knapp wird, ohne die Session zu verlassen.

Autor: [Jindřich Fáborský](https://www.faborsky.com)

## Was es kann

- Modell und Reasoning-Stufe (`·xhigh`) in einer Farbe je nach Stufe, aktueller Ordner (gekürzt auf die letzten drei Ordner) und Git-Branch mit `±` bei nicht committeten Änderungen.
- `Context:` zehnteiliger Balken für die Auslastung des Kontextfensters, der bei 50, 70 und 90 % die Farbe wechselt.
- `Cache:` Minuten, bis der Prompt-Cache der Unterhaltung abläuft (im Abo eine Stunde nach der letzten Antwort). Danach verarbeitet die nächste Nachricht den gesamten Kontext neu und zieht deutlich mehr vom Limit ab. Benötigt Claude Code 2.1.251+.
- `Limits:` Verbrauch des 5-Stunden-Fensters und des Wochenlimits im Pro/Max-Abo, jeweils mit der Zeit bis zum Reset (`↻2:14`, `↻3d 4h`). Wird mit einem Console-API-Key ausgeblendet.
- Robust: Fehlt `jq` oder ist die Eingabe ungültig, stürzt nichts ab. Unabhängig von der Systemsprache, läuft auf macOS, Linux und Windows (Git Bash).

## Schnellstart

Skript speichern und in `~/.claude/settings.json` aktivieren:

```bash
curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/faborsky/claude-code-statusline/main/statusline.sh
chmod +x ~/.claude/statusline.sh
```

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "refreshInterval": 60
  }
}
```

Die vollständige Dokumentation (Voraussetzungen, Windows, Anpassung, wie der Kontext berechnet wird) gibt es auf Englisch: **[README.md](../README.md)**.

## Lizenz

MIT · [LICENSE](../LICENSE)

## Autor

[Jindřich Fáborský](https://www.faborsky.com), Marketer und Dozent aus Prag. Ich bringe Marketern bei, mit KI eigene Tools zu bauen.
