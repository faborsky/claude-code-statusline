# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · **🇩🇰 Dansk**

En enkel, men informationstæt **statuslinje til [Claude Code](https://claude.com/claude-code)**: ét bash-script, ingen afhængigheder ud over `jq`. Den viser på én linje modellen, den aktuelle mappe, git-grenen, hvor fyldt kontekstvinduet er, og hvor meget af abonnementets grænser du har brugt.

Arbejder du i Claude Code hver dag, kan du se, hvor meget kontekst og grænse du har tilbage, før den slipper op, uden at forlade sessionen.

Forfatter: [Jindřich Fáborský](https://www.faborsky.com)

## Hvad det gør

- Model og ræsonneringsniveau (`·xhigh`) i en farve, der følger niveauet, aktuel mappe (forkortet til de sidste tre mapper) og git-gren med `±`, når der er ændringer, som ikke er committet.
- `Context:` en bjælke i ti trin for kontekstvinduet, som skifter farve ved 50, 70 og 90 %.
- `Cache:` minutter til konversationens prompt-cache udløber (en time efter seneste svar på et abonnement). Når den er udløbet, behandler næste besked hele konteksten forfra og tager langt mere af dine grænser. Kræver Claude Code 2.1.251+.
- `Limits:` forbrug af 5-timersvinduet og ugegrænsen i Pro/Max-abonnementet, hver med tiden til nulstilling (`↻2:14`, `↻3d 4h`). Skjules med en API-nøgle fra Console.
- Robust: mangler `jq`, eller er input ugyldigt, går den ikke ned. Uafhængig af systemsprog, virker på macOS, Linux og Windows (Git Bash).

## Hurtig start

Gem scriptet, og slå det til i `~/.claude/settings.json`:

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

Den fulde dokumentation (krav, Windows, tilpasning, hvordan konteksten beregnes) er på engelsk: **[README.md](../README.md)**.

## Licens

MIT · [LICENSE](../LICENSE)

## Forfatter

[Jindřich Fáborský](https://www.faborsky.com), marketingmand og underviser fra Prag. Jeg lærer marketingfolk at bygge deres egne værktøjer med AI.
