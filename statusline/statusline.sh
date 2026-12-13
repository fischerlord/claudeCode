#!/usr/bin/env bash
# Neon status line: model | ctx % | 5h % | wk % | session name
input=$(cat)

IFS=$'\x1f' read -r model ctx five week name < <(jq -r '[
  .model.display_name // "?",
  (.context_window.used_percentage // "" | tostring),
  (.rate_limits.five_hour.used_percentage // "" | tostring),
  (.rate_limits.seven_day.used_percentage // "" | tostring),
  .session_name // ""
] | join("\u001f")' <<<"$input")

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

# Retro synthwave LED meter: 10 segments, each lit cell shifts cyan → magenta → hot red.
grad=( "0;255;255" "0;200;255" "80;150;255" "140;100;255" "188;19;254"
       "220;20;220" "255;46;151" "255;40;110" "255;45;70" "255;49;49" )
bar() {
  local n=${1%.*} filled i out=""
  [[ -z $1 ]] && n=0
  filled=$(( (n + 5) / 10 )); (( filled > 10 )) && filled=10
  for (( i = 0; i < 10; i++ )); do
    if (( i < filled )); then out+="${esc}[38;2;${grad[i]}m▰"
    else out+="${dim}▱"; fi
  done
  printf '%s⟦%s%s⟧%s' "$purple" "$out" "$purple" "$reset"
}

sep=" ${dim}│${reset} "
out="${bold}${pink}${model}${reset}"
out+="${sep}${cyan}ctx${reset} $(bar "$ctx") $(pct "$ctx")"
out+="${sep}${cyan}5h${reset} $(pct "$five")"
out+="${sep}${cyan}wk${reset} $(pct "$week")"
[[ -n $name ]] && out+="${sep}${purple}${name}${reset}"

printf '%s\n' "$out"
