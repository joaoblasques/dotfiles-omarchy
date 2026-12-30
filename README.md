> **Moved.** This repo is frozen. Active dotfiles now live in a private repo.

# dotfiles-omarchy

Public dotfiles for an Omarchy (Linux, Wayland) laptop. Each file is commented, and no secrets are in here.

For now the repo has one thing: about 50 zsh aliases and helper functions. They also work on macOS, because one `clip` alias picks `wl-copy` or `pbcopy`.

## Use it

```zsh
git clone https://github.com/joaoblasques/dotfiles-omarchy ~/Dev/dotfiles-omarchy
~/Dev/dotfiles-omarchy/install.sh
echo 'source ~/.config/zsh/aliases.zsh' >> ~/.zshrc
```

`install.sh` links the files into `$HOME`. The repo is the source of truth, so edit the files here. The aliases need `eza`, `rg`, `fd` and `fzf`. The Linux-only ones (`del`, `update`) turn on only when `gio` or `omarchy-update` exist.

## What is in it

| Path | What |
|---|---|
| `zsh/aliases.zsh` | The aliases. Run `als <word>` to search them. |
| `zsh/usage.sh` | Counts how often you typed each alias, from your atuin history. Needs `atuin` and `rg`. |
| `install.sh` | Links files into `$HOME` and turns on the secret-scan hook. |
| `.githooks/pre-commit` | Runs gitleaks on every commit. Needs `gitleaks`. |

## Rule for new files

Nothing goes in without a check for secrets, personal paths and device IDs. The private part of my setup lives in a separate private repo.

## Credit

The idea for the aliases comes from Chris Wiggins' public aliases ([chrishwiggins/mise](https://github.com/chrishwiggins/mise)). His file is tcsh and macOS-only and has no license, so I copied none of it. I took the ideas (date stamps, clipboard helpers, typo fixes) and wrote my own.

## License

MIT. See `LICENSE`.
