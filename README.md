# Claude Code statusline

**🇬🇧 English** · [🇨🇿 Čeština](README.cs.md) · [🇪🇸 Español](i18n/README.es.md) · [🇧🇷 Português](i18n/README.pt-BR.md) · [🇩🇪 Deutsch](i18n/README.de.md) · [🇫🇷 Français](i18n/README.fr.md) · [🇨🇳 简体中文](i18n/README.zh-CN.md) · [🇯🇵 日本語](i18n/README.ja.md) · [🇸🇪 Svenska](i18n/README.sv.md) · [🇳🇴 Norsk](i18n/README.nb.md) · [🇩🇰 Dansk](i18n/README.da.md)

A simple but information-dense **status line for [Claude Code](https://claude.com/claude-code)**: one bash script, no extra dependencies besides `jq`. It shows the model, the current folder, the git branch, context usage and subscription limit usage on a single line. For anyone who works in Claude Code every day and wants to see how much context and limit they have left before they hit the wall.

Author: [Jindřich Fáborský](https://www.faborsky.com)

> 🆕 Latest version **1.3.0**: time until each limit resets (`↻2:14`), a shortened folder path and the model colored by reasoning effort. Release history: **[CHANGELOG.md](CHANGELOG.md)**. Want to hear about new versions? Set the repo to **Watch → Custom → Releases**.

```
[Opus 5.5 (1M context) ·xhigh] | 📁 ~/Development/youtubedb | 🌿 main± | Context: ████░░░░░░ 47% | Limits: 5h:38% ↻2:14 · 7d:72% ↻3d 4h
```

> What it looks like:
>
> ![Statusline preview](assets/screenshot.png)

## What it shows

| Part | Meaning |
|---|---|
| `[Opus 5.5 (1M context) ·xhigh]` | model + reasoning effort (`·xhigh` is hidden when the environment doesn't report it, e.g. with an API key). The color follows the effort: the brighter, the more effort (`max` bold → `low` grey) |
| `📁 ~/Development/youtubedb` | current folder; `~` for your home, deeper paths shortened to the last three folders (`…/web/src/app`) |
| `🌿 main±` | git branch; `±` marks uncommitted changes (dirty working tree) |
| `Context: ████░░░░░░ 47%` | **context window usage**: a ten-segment bar that changes color as it fills |
| `Limits: 5h:38% ↻2:14 · 7d:72% ↻3d 4h` | **subscription limit usage**: the five-hour window and the weekly cap (`rate_limits` from the payload), each with the **time until it resets** (`↻2:14` = 2 h 14 min, `↻3d 4h` = 3 days 4 hours) |

Colors for context and limit usage:

- 🟢 green < 50%
- 🟡 yellow ≥ 50%
- 🟠 orange ≥ 70%
- 🔴 red ≥ 90%

The limits segment only appears on a Pro/Max subscription, and only after the first response in a session. With a Console API key the `rate_limits` field isn't sent, so the whole segment is hidden and nothing breaks.

## Requirements

- **bash**: on Windows via **Git Bash** (see [Installation → Windows](#windows))
- **[`jq`](https://jqlang.github.io/jq/)**: parses the JSON that Claude Code sends on stdin (`brew install jq`)
- **git**: optional; without git or outside a repository it shows `no-git`

> The script is defensive: if `jq` is missing or the input is invalid, it doesn't crash, it just shows empty/zero values. It only does integer math and reads git through plumbing/porcelain, so **it doesn't depend on the system language** (it works on non-English locales too).

## Installation

1. Download `statusline.sh` (for example to `~/.claude/statusline.sh`) and make it executable:

   ```bash
   curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/faborsky/claude-code-statusline/main/statusline.sh
   chmod +x ~/.claude/statusline.sh
   ```

2. Enable it in Claude Code via `~/.claude/settings.json` (global) or `.claude/settings.json` (per project):

   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline.sh"
     }
   }
   ```

   > `~` (and `$HOME`) expand correctly on macOS, Linux **and Windows**.

3. Open a new session and the status line appears at the bottom.

### Windows

On Windows the `statusLine` command runs in **Git Bash**, with PowerShell as a fallback. The bash script works unchanged as long as you have [Git for Windows](https://git-scm.com/download/win) with Git Bash installed, which you almost certainly do if you use git:

- Use **forward slashes** in paths (`~/.claude/statusline.sh` or `C:/Users/<you>/.claude/statusline.sh`), not backslashes.
- ANSI colors and emoji work (Git Bash / Windows Terminal).

Without Git Bash (PowerShell only) the script would need a PowerShell port. There isn't one yet.

## Customization

It's one short script. Where to change what:

- **Color thresholds for context and limits**: the `50 / 70 / 90` values in the `pct_color` function.
- **Layout / field order**: the final `printf` at the end of the file.
- **Bar length**: the ten-segment bar in the *"10-segment progress bar"* section.
- **Labels and emoji**: the `Context:` / `Limits:` text and `📁 🌿` in the `printf` (standard emoji, no Nerd Font needed).
- **Model colors by effort**: the `case "$EFFORT"` block.
- **Path depth**: the `awk` line in the *"Folder"* section (default: last three folders).

## How context is calculated

The script primarily uses `context_window.used_percentage` from the Claude Code payload (accurate, includes cache). If the field is missing, it falls back to computing `total_input_tokens / context_window_size`. The whole JSON is parsed in **a single** `jq` pass.

## Credit

Based on the statusline shown in **Leonardo Grigorio**'s tutorial *"My actual Claude Code workflow"* ([YouTube](https://www.youtube.com/watch?v=Hhiwq1aHK7o), channel [Build & Ship with AI](https://www.youtube.com/@leonardogrig)).

This version is **substantially modified**: one `jq` pass instead of five, the accurate `used_percentage` first with a fallback, custom color thresholds and a ten-segment bar, Context:/Limits: labels and error handling. Thanks to Leonardo for the original idea. 🙏

The reset countdown, shortened path and effort colors in 1.3.0 were inspired by **Jan Tichý**'s Claude Code configuration ([jantichy/claude](https://github.com/jantichy/claude)).

## License

[MIT](LICENSE) © 2026 Jindřich Fáborský, covering the modifications in this repository.

## Author

[Jindřich Fáborský](https://www.faborsky.com), marketer and educator from Brno, Czech Republic. I teach marketers to build their own tools with AI.
