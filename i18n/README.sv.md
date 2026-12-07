# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · **🇸🇪 Svenska** · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

En enkel men informationstät **statusrad för [Claude Code](https://claude.com/claude-code)**: ett enda bash-skript, inga beroenden utöver `jq`. Den visar på en rad modellen, aktuell mapp, git-gren, hur fullt kontextfönstret är och hur mycket av abonnemangets gränser du har använt.

Jobbar du i Claude Code varje dag ser du hur mycket kontext och gräns du har kvar innan det tar slut, utan att lämna sessionen.

Författare: [Jindřich Fáborský](https://www.faborsky.com)

## Vad det gör

- Modell och resonemangsnivå (`·xhigh`) i en färg som följer nivån, aktuell mapp (förkortad till de tre sista mapparna) och git-gren med `±` när det finns ändringar som inte är committade.
- `Context:` en stapel i tio steg för kontextfönstret, som byter färg vid 50, 70 och 90 %.
- `Cache:` minuter tills konversationens prompt-cache går ut (en timme efter senaste svaret på ett abonnemang). Därefter bearbetar nästa meddelande hela kontexten på nytt och tar mycket mer av dina gränser. Kräver Claude Code 2.1.251+.
- `Limits:` förbrukning av 5-timmarsfönstret och veckotaket i Pro/Max-abonnemanget, var och en med tiden kvar till återställning (`↻2:14`, `↻3d 4h`). Döljs med en API-nyckel från Console.
- Tålig: saknas `jq` eller är indata ogiltiga kraschar den inte. Oberoende av systemspråk, fungerar på macOS, Linux och Windows (Git Bash).

## Snabbstart

Spara skriptet och aktivera det i `~/.claude/settings.json`:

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

Den fullständiga dokumentationen (krav, Windows, anpassning, hur kontexten räknas ut) finns på engelska: **[README.md](../README.md)**.

## Licens

MIT · [LICENSE](../LICENSE)

## Författare

[Jindřich Fáborský](https://www.faborsky.com), marknadsförare och utbildare från Prag. Jag lär marknadsförare att bygga egna verktyg med AI.
