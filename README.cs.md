# Claude Code statusline

[🇬🇧 English](README.md) · **🇨🇿 Čeština** · [🇪🇸 Español](i18n/README.es.md) · [🇧🇷 Português](i18n/README.pt-BR.md) · [🇩🇪 Deutsch](i18n/README.de.md) · [🇫🇷 Français](i18n/README.fr.md) · [🇨🇳 简体中文](i18n/README.zh-CN.md) · [🇯🇵 日本語](i18n/README.ja.md) · [🇸🇪 Svenska](i18n/README.sv.md) · [🇳🇴 Norsk](i18n/README.nb.md) · [🇩🇰 Dansk](i18n/README.da.md)

Jednoduchá, ale informačně hutná **status line pro [Claude Code](https://claude.com/claude-code)**: jeden bash skript, žádné závislosti navíc kromě `jq`. Ukazuje model, aktuální složku, git větev, zaplnění kontextu, odpočet mezipaměti a čerpání limitů předplatného v jednom řádku. Pro každého, kdo v Claude Code pracuje denně a chce vidět, kolik kontextu a limitů mu zbývá, dřív než na ně narazí.

Autor: [Jindřich Fáborský](https://www.faborsky.cz) · kurz [AI First](https://aifirst.cz)

> 🆕 Poslední verze **1.4.0**: odpočet mezipaměti (`Cache: 42m`), takže víš, jestli se ještě vyplatí navázat na rozdělanou session. Historie verzí: **[CHANGELOG.md](CHANGELOG.md)**. Chceš vědět o nových verzích? Dej repu **Watch → Custom → Releases**.

```
[Opus 5.5 (1M context) ·xhigh] | 📁 ~/Development/youtubedb | 🌿 main± | Context: ████░░░░░░ 47% | Cache: 42m | Limits: 5h:38% ↻2:14 · 7d:72% ↻3d 4h
```

> Náhled v reálu:
>
> ![Náhled statusline](assets/screenshot.png)

## Co to ukazuje

| Část | Význam |
|---|---|
| `[Opus 5.5 (1M context) ·xhigh]` | model + reasoning effort (`·xhigh` se skryje, když ho prostředí nehlásí, třeba při API klíči). Barva odpovídá effortu: čím jasnější, tím víc přemýšlení (`max` tučně → `low` šedě) |
| `📁 ~/Development/youtubedb` | aktuální složka; `~` za domovskou složku, hlubší cesty zkrácené na poslední tři složky (`…/web/src/app`) |
| `🌿 main±` | git větev; `±` značí necommitnuté změny (dirty working tree) |
| `Context: ████░░░░░░ 47%` | **zaplnění kontextového okna**: desetidílný bar, který mění barvu podle naplnění |
| `Cache: 42m` | **odpočet mezipaměti**: kolik minut zbývá, než vyprší mezipaměť konverzace (`prompt_cache` z payloadu). Na předplatném drží hodinu od poslední odpovědi a každá zpráva ji obnoví. Žlutě od 10 min, oranžově od 5 min, červeně `<1m` / `expired`; posledních 10 minut ukazuje i počet tokenů, které by se zpracovaly znovu (`·412k`) |
| `Limits: 5h:38% ↻2:14 · 7d:72% ↻3d 4h` | **čerpání limitů předplatného**: pětihodinové okno a týdenní strop (`rate_limits` z payloadu), u každého **čas do resetu** (`↻2:14` = 2 h 14 min, `↻3d 4h` = 3 dny 4 hodiny) |

Barvy zaplnění kontextu i limitů:

- 🟢 zelená < 50 %
- 🟡 žlutá ≥ 50 %
- 🟠 oranžová ≥ 70 %
- 🔴 červená ≥ 90 %

**Proč odpočet mezipaměti:** po vypršení zpracuje další zpráva celý kontext znovu místo čtení z mezipaměti, a v dlouhé session tím výrazně víc ukrojí z limitů (na API klíči výrazně víc stojí). Když svítí červeně, často se vyplatí spíš `/compact` nebo nová session než pokračovat. Segment potřebuje Claude Code 2.1.251 nebo novější a před první odpovědí v session se skryje.

Segment limitů se zobrazuje jen na předplatném Pro/Max a naskočí až po první odpovědi v session. Na Console API klíči pole `rate_limits` nechodí, takže se segment celý schová a nic nerozbije.

## Požadavky

- **bash**: na Windows přes **Git Bash** (viz [Instalace → Windows](#windows))
- **[`jq`](https://jqlang.github.io/jq/)**: parsování JSON, který Claude Code posílá na stdin (`brew install jq`)
- **git**: volitelně; bez gitu nebo mimo repozitář se zobrazí `no-git`

> Skript je defenzivní: když `jq` chybí nebo přijde nevalidní vstup, nespadne, jen zobrazí prázdné/nulové hodnoty. Počítá jen s celými čísly a čte git přes plumbing/porcelain, takže **nezávisí na jazyku systému** (funguje i na neanglické locale).

## Instalace

1. Stáhni `statusline.sh` (klidně do `~/.claude/statusline.sh`) a nastav mu práva ke spuštění:

   ```bash
   curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/faborsky/claude-code-statusline/main/statusline.sh
   chmod +x ~/.claude/statusline.sh
   ```

2. Zapni ho v Claude Code přes `~/.claude/settings.json` (globálně) nebo `.claude/settings.json` (per projekt):

   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline.sh",
       "refreshInterval": 60
     }
   }
   ```

   > `~` (i `$HOME`) se expanduje správně na macOS, Linuxu **i Windows**. `refreshInterval` spouští skript každých 60 sekund, aby odpočet mezipaměti ubíhal i ve chvíli, kdy v session nic neběží; bez něj se řádek obnoví až s novou zprávou.

3. Otevři novou session, status line se objeví dole.

### Windows

Příkaz ze `statusLine` se na Windows spouští v **Git Bash**, jako fallback v PowerShellu. Bash skript funguje beze změny, když máš nainstalovaný [Git for Windows](https://git-scm.com/download/win) s Git Bashem, což při práci s gitem skoro jistě máš:

- V cestách používej **lomítka dopředu** (`~/.claude/statusline.sh` nebo `C:/Users/<ty>/.claude/statusline.sh`), ne zpětná.
- ANSI barvy i emoji fungují (Git Bash / Windows Terminal).

Bez Git Bashe (čistě PowerShell) by skript potřeboval PowerShell port. Ten tu zatím není.

## Přizpůsobení

Celé je to jeden krátký skript. Co kde změnit:

- **Prahy barev kontextu a limitů**: hodnoty `50 / 70 / 90` ve funkci `pct_color`.
- **Prahy odpočtu mezipaměti**: hodnoty `600 / 300 / 60` sekund v sekci *„Prompt cache countdown“*.
- **Layout / pořadí polí**: finální `printf` na konci souboru.
- **Délka baru**: desetidílný bar v sekci *„10-segment progress bar"*.
- **Labely a emoji**: text `Context:` / `Cache:` / `Limits:` a `📁 🌿` v `printf` (standardní emoji, nepotřebuješ Nerd Font).
- **Barvy modelu podle effortu**: blok `case "$EFFORT"`.
- **Hloubka cesty**: řádek s `awk` v sekci *„Folder“* (výchozí: poslední tři složky).

## Jak se počítá kontext

Skript bere primárně `context_window.used_percentage` z payloadu Claude Code (přesné, započítá i cache). Když pole chybí, spadne na ruční výpočet `total_input_tokens / context_window_size`. Celý JSON se parsuje **jedním** průchodem `jq`.

## Atribuce / Credit

Vychází ze statusline ukázané v tutoriálu **Leonarda Grigoria** *„My actual Claude Code workflow"* ([YouTube](https://www.youtube.com/watch?v=Hhiwq1aHK7o), kanál [Build & Ship with AI](https://www.youtube.com/@leonardogrig)).

Tahle verze je **podstatně upravená**: jeden `jq` průchod místo pěti, primárně přesné `used_percentage` s fallbackem, vlastní prahy barev a desetidílný bar, labely Context:/Limits: a ošetření chyb. Díky Leonardovi za původní nápad. 🙏

Odpočet do resetu limitů, zkrácená cesta a barvy podle effortu ve verzi 1.3.0 vznikly podle konfigurace Claude Code **Jana Tichého** ([jantichy/claude](https://github.com/jantichy/claude)).

Odpočet mezipaměti ve verzi 1.4.0 vznikl podle statusline **Davida Grudla** ([LinkedIn](https://www.linkedin.com/posts/grudl_kdo-pracuje-s-claude-code-bez-vlastn%C3%ADho-stavov%C3%A9ho-activity-7525504546912071680-Ois4)).

## Licence

[MIT](LICENSE) © 2026 Jindřich Fáborský, vztahuje se na úpravy v tomto repozitáři.

## Autor

[Jindřich Fáborský](https://www.faborsky.cz), marketér a lektor. Vibe coding a AI v marketingu učím v kurzu [AI First](https://aifirst.cz).

Další appky pro foundery a marketéry najdeš na **[faborsky.cz/appky](https://www.faborsky.cz/appky)**.
