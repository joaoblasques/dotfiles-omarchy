#!/usr/bin/env bash
# Copy the live aliases file (the source of truth, tracked in dotfiles) into this repo.
set -euo pipefail
cp ~/.config/zsh/aliases.zsh "$(dirname "$0")/aliases.zsh"
git -C "$(dirname "$0")" --no-pager status -sb
