# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · **🇳🇴 Norsk** · [🇩🇰 Dansk](README.da.md)

En enkel, men informasjonstett **statuslinje for [Claude Code](https://claude.com/claude-code)**: ett eneste bash-skript, ingen avhengigheter utover `jq`. Den viser på én linje modellen, gjeldende mappe, git-gren, hvor fullt kontekstvinduet er og hvor mye av abonnementets grenser du har brukt.

Jobber du i Claude Code hver dag, ser du hvor mye kontekst og grense du har igjen før det går tomt, uten å forlate økten.

Forfatter: [Jindřich Fáborský](https://www.faborsky.com)

## Hva det gjør

- Modell og resonneringsnivå (`·xhigh`) i en farge som følger nivået, gjeldende mappe (forkortet til de tre siste mappene) og git-gren med `±` når det finnes endringer som ikke er committet.
- `Context:` en stolpe i ti trinn for kontekstvinduet, som skifter farge ved 50, 70 og 90 %.
- `Cache:` minutter til samtalens prompt-cache utløper (én time etter siste svar på et abonnement). Etter det behandler neste melding hele konteksten på nytt og tar mye mer av grensene dine. Krever Claude Code 2.1.251+.
- `Limits:` forbruk av 5-timersvinduet og ukegrensen i Pro/Max-abonnementet, hver med tiden til nullstilling (`↻2:14`, `↻3d 4h`). Skjules med en API-nøkkel fra Console.
- Robust: mangler `jq` eller er inndata ugyldige, krasjer den ikke. Uavhengig av systemspråk, fungerer på macOS, Linux og Windows (Git Bash).

## Hurtigstart

Lagre skriptet og aktiver det i `~/.claude/settings.json`:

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

Den fullstendige dokumentasjonen (krav, Windows, tilpasning, hvordan konteksten beregnes) er på engelsk: **[README.md](../README.md)**.

## Lisens

MIT · [LICENSE](../LICENSE)

## Forfatter

[Jindřich Fáborský](https://www.faborsky.com), markedsfører og underviser fra Praha. Jeg lærer markedsførere å bygge egne verktøy med AI.
