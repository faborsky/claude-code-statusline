#!/bin/bash
# Claude Code status line — model, folder, git branch, context bar, rate limits + time to reset.
#
# Adapted from the statusline shown in Leonardo Grigorio's tutorial
#   "My actual Claude Code workflow" — https://www.youtube.com/watch?v=Hhiwq1aHK7o
#   (channel: Build & Ship with AI — https://www.youtube.com/@leonardogrig)
# Substantially modified:
#   - primarily reads .context_window.used_percentage (exact, accounts for cache),
#     with a manual fallback when the field is missing
#   - a single jq pass instead of five (faster)
#   - custom color thresholds + 10-segment progress bar
#   - labelled segments (Context:/Limits:); the rate-limit segment hides itself
#     when the fields are absent (Console API keys, or before the first API response)
#   - 1.3.0: shortened path, model colored by reasoning effort, time until each limit
#     resets (ideas from Jan Tichý's config: https://github.com/jantichy/claude)
#
# Install: point .claude/settings.json -> statusLine at this file, then chmod +x.
# Requires: jq, git (git is optional — falls back to "no-git").
# Portable: integer-only math and git plumbing/porcelain output, so it is
# independent of the system language/locale.

input=$(cat)

# One jq pass: model, effort, context %, folder, rate limits + reset times.
# Delimiter = unit separator (\u001f), not whitespace, so an empty field
# (e.g. missing effort) does not collapse into its neighbour.
# Rate limits use -1 as a "missing" sentinel (fields absent on API keys
# and until the first API response arrives).
IFS=$'\x1f' read -r MODEL EFFORT PERCENT CWD RL5 RL5_RESET RL7 RL7_RESET <<EOF
$(printf '%s' "$input" | jq -r '
  [ (.model.display_name // "?"),
    (.effort.level // ""),
    ((.context_window.used_percentage
        // (if (.context_window.context_window_size // 0) > 0
            then (.context_window.total_input_tokens // 0) * 100 / .context_window.context_window_size
            else 0 end)) | floor),
    (.workspace.current_dir // .cwd // ""),
    ((.rate_limits.five_hour.used_percentage // -1) | floor),
    ((.rate_limits.five_hour.resets_at // -1) | floor),
    ((.rate_limits.seven_day.used_percentage // -1) | floor),
    ((.rate_limits.seven_day.resets_at // -1) | floor)
  ] | map(tostring) | join("\u001f")' 2>/dev/null)
EOF

# Defaults — guard against jq being absent or failing. Only plain integers
# (or the -1 sentinel) may reach shell arithmetic.
num() { case "$1" in -1) echo -1 ;; ''|*[!0-9]*) echo "$2" ;; *) echo "$1" ;; esac; }
PERCENT=$(num "$PERCENT" 0)
RL5=$(num "$RL5" -1);             RL7=$(num "$RL7" -1)
RL5_RESET=$(num "$RL5_RESET" -1); RL7_RESET=$(num "$RL7_RESET" -1)
[ -z "$MODEL" ] && MODEL="?"
[ -z "$CWD" ]   && CWD=$(pwd)

# Model label + effort (·xhigh); effort hides itself when .effort.level is absent (e.g. API key).
if [ -n "$EFFORT" ]; then MODEL_LABEL="${MODEL} ·${EFFORT}"; else MODEL_LABEL="$MODEL"; fi

# Folder: ~ for home, deeper paths shortened to the last three folders (…/a/b/c).
P="$CWD"
[[ "$P" == "$HOME"* ]] && P="~${P#"$HOME"}"
DIR=$(printf '%s' "$P" | awk -F'/' '{ if (NF <= 4) print $0; else print "…/" $(NF-2) "/" $(NF-1) "/" $NF }')

# Git branch + dirty flag (plumbing/porcelain — not localized).
BRANCH=$(git -C "$CWD" rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ -n "$BRANCH" ]; then
  [ -n "$(git -C "$CWD" status --porcelain 2>/dev/null)" ] && GIT="${BRANCH}±" || GIT="${BRANCH}"
else
  GIT="no-git"
fi

# Colors.
C_RESET=$'\033[0m'; C_GREEN=$'\033[32m'
C_YELLOW=$'\033[33m'; C_ORANGE=$'\033[38;5;208m'; C_RED=$'\033[31m'
C_LABEL=$'\033[90m'   # dim grey for the miniature Context:/Limits: labels and reset times

# Model color by reasoning effort: the brighter, the more effort.
case "$EFFORT" in
  max)    C_MODEL=$'\033[1;96m' ;;  # bold bright cyan
  xhigh)  C_MODEL=$'\033[96m'   ;;  # bright cyan
  high)   C_MODEL=$'\033[36m'   ;;  # cyan
  medium) C_MODEL=$'\033[2;36m' ;;  # dim cyan
  low)    C_MODEL=$'\033[2;37m' ;;  # dim grey
  *)      C_MODEL=$'\033[36m'   ;;  # unknown / not reported
esac

# Shared color thresholds (context % and rate limits).
pct_color() {
  if   [ "$1" -ge 90 ]; then printf '%s' "$C_RED"
  elif [ "$1" -ge 70 ]; then printf '%s' "$C_ORANGE"
  elif [ "$1" -ge 50 ]; then printf '%s' "$C_YELLOW"
  else                       printf '%s' "$C_GREEN"; fi
}
PC=$(pct_color "$PERCENT")

# 10-segment progress bar (pure bash — no `seq` dependency).
FILLED=$((PERCENT / 10)); [ "$FILLED" -gt 10 ] && FILLED=10
BAR=""
for ((i = 1; i <= 10; i++)); do
  if [ "$i" -le "$FILLED" ]; then BAR="${BAR}█"; else BAR="${BAR}░"; fi
done

# Time until a limit resets: " ↻2:13" under a day, " ↻3d 4h" above. Empty when unknown.
until_reset() {
  [ "$1" -lt 0 ] && return
  local left=$(( $1 - $(date +%s) )); [ "$left" -lt 0 ] && left=0
  local d=$((left / 86400)) h=$(((left % 86400) / 3600)) m=$(((left % 3600) / 60))
  if [ "$d" -gt 0 ]; then printf ' ↻%dd %dh' "$d" "$h"; else printf ' ↻%d:%02d' "$h" "$m"; fi
}

# Rate-limit value — empty when both fields are missing (segment hides itself).
RL=""
if [ "$RL5" -ge 0 ]; then
  RL="$(pct_color "$RL5")5h:${RL5}%${C_RESET}${C_LABEL}$(until_reset "$RL5_RESET")${C_RESET}"
fi
if [ "$RL7" -ge 0 ]; then
  [ -n "$RL" ] && RL="${RL} · "
  RL="${RL}$(pct_color "$RL7")7d:${RL7}%${C_RESET}${C_LABEL}$(until_reset "$RL7_RESET")${C_RESET}"
fi

# Assemble: [model ·effort] | 📁 folder | 🌿 branch | Context: <bar> % | Limits: 5h/7d + reset
printf "%s[%s]%s | 📁 %s | 🌿 %s | %sContext:%s %s%s%s %s%d%%%s" \
  "$C_MODEL" "$MODEL_LABEL" "$C_RESET" "$DIR" "$GIT" \
  "$C_LABEL" "$C_RESET" "$PC" "$BAR" "$C_RESET" "$PC" "$PERCENT" "$C_RESET"
[ -n "$RL" ] && printf " | %sLimits:%s %s" "$C_LABEL" "$C_RESET" "$RL"
exit 0
