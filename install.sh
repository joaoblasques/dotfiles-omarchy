#!/usr/bin/env bash
# Link the files in this repo into $HOME and turn on the secret-scan hook.
# Safe to run again. A real file already at the target is moved to <target>.bak first.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {  # link <repo path> <target path>
  local src="$here/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e $dst && ! -L $dst ]]; then mv "$dst" "$dst.bak"; fi
  ln -sfn "$src" "$dst"
  echo "linked $dst -> $src"
}

link zsh/aliases.zsh "$HOME/.config/zsh/aliases.zsh"

git -C "$here" config core.hooksPath .githooks
echo "hook on: .githooks/pre-commit (gitleaks)"
