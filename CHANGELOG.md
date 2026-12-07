# Changelog

Formát vychází z [Keep a Changelog](https://keepachangelog.com/), verze podle [SemVer](https://semver.org/). Ke každé verzi existuje git tag `vX.Y.Z` a [GitHub Release](https://github.com/faborsky/claude-code-statusline/releases) — dej repu **Watch → Custom → Releases** a o nových verzích se dozvíš notifikací.

## [1.4.0] — 2026-12-07 — Odpočet mezipaměti ⏱

- **Nový segment `Cache: 42m`**: kolik minut zbývá, než vyprší mezipaměť konverzace. Na předplatném drží hodinu od poslední odpovědi, každá další zpráva ji obnoví. Po vypršení zpracuje další zpráva celý kontext znovu a výrazně víc ukrojí z limitu, takže víš, jestli se ještě vyplatí na rozdělanou session navázat, nebo ji raději zkompaktovat či začít novou.
- Barvy: zelená → žlutá od 10 min → oranžová od 5 min → červená `<1m` / `expired`. Posledních 10 minut a po vypršení se šedě přidá, kolik tokenů se bude zpracovávat znovu (`Cache: 3m ·412k`).
- Čte pole `prompt_cache` z payloadu (Claude Code 2.1.251+). Na starší verzi a před první odpovědí v session se segment sám skryje.
- Instalace doporučuje `"refreshInterval": 60`, aby odpočet ubíhal i ve chvíli, kdy v session nic neběží.
- Inspirace: statusline [Davida Grudla](https://www.linkedin.com/posts/grudl_kdo-pracuje-s-claude-code-bez-vlastn%C3%ADho-stavov%C3%A9ho-activity-7525504546912071680-Ois4).

## [1.3.0] — 2026-10-25 — Čas do resetu limitů ↻

- **Čas do resetu u obou limitů**: `Limits: 5h:38% ↻2:14 · 7d:72% ↻3d 4h`. Hned vidíš, jestli se pětihodinové okno uvolní za 20 minut, nebo až za dvě hodiny, a podle toho rozhodneš, jestli těžkou práci pustit teď.
- **Zkrácená cesta ke složce**: `~` za domovskou složku, hlubší cesty jen poslední tři složky (`…/web/src/app`). Ve vnořeném adresáři víš, kde jsi, a řádek se nenafoukne.
- **Barva modelu podle reasoning effortu**: čím jasnější, tím víc přemýšlení (`max` tučně → `low` šedě).
- Složka a git se čtou z `workspace.current_dir` v payloadu, ne z pracovního adresáře procesu.
- Číselná pole z payloadu projdou do výpočtů jen jako celá čísla (ochrana proti podvrženému vstupu).
- Inspirace: konfigurace Claude Code [Jana Tichého](https://github.com/jantichy/claude).

## [1.2.0] — 2026-07-09 — Zjednodušení: labely Context/Limits, bez ceny a času ✂️

- **Vypnuté segmenty ceny session (`$`) a délky (`🕐`)** — méně vizuálního šumu; řádek teď nese jen to, podle čeho se reálně rozhoduješ.
- **Šedé labely `Context:` / `Limits:`** — metriky jsou samovysvětlující i pro někoho, kdo statusline vidí poprvé.
- Čistý bash místo `seq`, nezávislost na jazyku systému (git přes plumbing), ošetřená přenositelnost.
- README: nový layout, cross-platform instalace (macOS / Linux / Windows přes Git Bash), reálná raw URL, nový screenshot.

## [1.1.0] — 2026-07-09 — Čerpání limitů předplatného ⏳

- **Nový segment `⏳ 5h:38% · 7d:72%`** — čerpání pětihodinového okna a týdenního stropu předplatného, čtené z `rate_limits` v payloadu Claude Code. Konečně vidíš, kolik ti zbývá, přímo ve status line.
- Segment se **sám skryje**, když payload pole nemá (Console API klíč, nebo před první odpovědí API) — nic nerozbije.
- Barevné prahy stejné jako u kontextu: 🟢 < 50 % → 🟡 → 🟠 → 🔴 ≥ 90 %.

## [1.0.0] — 2026-06-18 — První verze 🎉

Jeden bash skript (jediná závislost `jq`), který do status line Claude Code dá:

- **model + reasoning effort** (`[Opus 4.8 (1M context) ·xhigh]`),
- **zaplnění kontextového okna** — desetidílný barevný bar; primárně čte přesné `context_window.used_percentage` (počítá i s cache), s ručním fallbackem,
- **cenu session v USD** (kolik by session stála přes API),
- **délku session**, **aktuální složku** a **git větev** s indikací necommitnutých změn (`±`),
- jeden průchod `jq` místo pěti — rychlé i na pomalejších strojích.

Vychází ze statusline z tutoriálu Leonarda Grigoria ([Build & Ship with AI](https://www.youtube.com/@leonardogrig)), podstatně přepracováno.
