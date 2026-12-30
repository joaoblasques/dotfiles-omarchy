#!/usr/bin/env bash
# Count how often each alias or function from aliases.zsh was typed as a command.
# Source of truth is atuin's shell history (first word of each command line).
# shortcut: only counts the first word of a command, not aliases used after a pipe or &&; fine for a rough answer.
set -euo pipefail
f="${1:-$HOME/.config/zsh/aliases.zsh}"
names=$(rg -o --no-line-number --replace '$1' "^alias (?:-- )?([A-Za-z0-9_-]+)=|^([A-Za-z0-9_]+)\(\) \{" "$f" | rg -v '^$' | sort -u)
hist=$(atuin history list --format '{command}' | awk '{print $1}' | sort | uniq -c | awk '{print $2"\t"$1}')
printf '%s\n' "$names" | while read -r n; do
  c=$(awk -F'\t' -v n="$n" '$1==n{print $2}' <<<"$hist"); printf '%s\t%s\n' "${c:-0}" "$n"
done | sort -rn
