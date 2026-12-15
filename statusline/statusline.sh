#!/usr/bin/env bash
# Neon status line: model/effort | ctx % | 5h % | wk % | session name
input=$(cat)

IFS=$'\x1f' read -r model effort ctx five week name < <(jq -r '[
  .model.display_name // "?",
  .effort.level // "",
  (.context_window.used_percentage // "" | tostring),
  (.rate_limits.five_hour.used_percentage // "" | tostring),
  (.rate_limits.seven_day.used_percentage // "" | tostring),
  .session_name // ""
] | join("\u001f")' <<<"$input")
name=${name%$'\r'}  # Windows jq.exe ends lines with CRLF

esc=$'\e'
pink="${esc}[38;2;255;46;151m"
cyan="${esc}[38;2;0;255;255m"
green="${esc}[38;2;57;255;20m"
yellow="${esc}[38;2;255;240;31m"
red="${esc}[38;2;255;49;49m"
purple="${esc}[38;2;188;19;254m"
dim="${esc}[38;2;90;90;120m"
bold="${esc}[1m"
reset="${esc}[0m"

# Color a percentage by level; "--" when absent.
pct() {
  [[ -z $1 ]] && { printf '%s--%s' "$dim" "$reset"; return; }
  local n=${1%.*} c=$green
  (( n >= 50 )) && c=$yellow
  (( n >= 80 )) && c=$red
  printf '%s%s%%%s' "$c" "$n" "$reset"
}

# 10-segment meter, colored by level like the percentage.
bar() {
  local n=${1%.*} filled i out="" c=$green
  [[ -z $1 ]] && n=0
  (( n >= 50 )) && c=$yellow
  (( n >= 80 )) && c=$red
  filled=$(( (n + 5) / 10 )); (( filled > 10 )) && filled=10
  for (( i = 0; i < 10; i++ )); do
    (( i < filled )) && out+="▰" || out+="▱"
  done
  printf '%s%s%s' "$c" "$out" "$reset"
}

sep=" ${dim}│${reset} "
# Effort shorthand: low/medium/high -> L/M/H, xhigh -> XH, max -> MAX.
case $effort in
  low) eff=L ;; medium) eff=M ;; high) eff=H ;; xhigh) eff=XH ;; max) eff=MAX ;; *) eff=$(tr '[:lower:]' '[:upper:]' <<<"$effort") ;;
esac
out="${bold}${pink}${model}${reset}"
[[ -n $eff ]] && out+="${dim}/${reset}${pink}${eff}${reset}"
out+="${sep}${cyan}ctx${reset} $(bar "$ctx") $(pct "$ctx")"
# Usage limits only exist on subscription plans. Enterprise sends none, so hide them.
[[ -n $five ]] && out+="${sep}${cyan}5h${reset} $(pct "$five")"
[[ -n $week ]] && out+="${sep}${cyan}wk${reset} $(pct "$week")"
[[ -n $name ]] && out+="${sep}${purple}${name}${reset}"

printf '%s\n' "$out"
