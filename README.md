# zsh-aliases

About 50 zsh aliases and helper functions for Omarchy (Linux, Wayland). They also work on macOS: one `clip` alias picks `wl-copy` or `pbcopy`.

Every alias has a comment that says why it exists. No name shadows an Omarchy default.

## Use it

```zsh
git clone https://github.com/joaoblasques/zsh-aliases ~/.config/zsh-aliases
echo 'source ~/.config/zsh-aliases/aliases.zsh' >> ~/.zshrc
```

Needs `eza`, `rg`, `fd` and `fzf` for the listing, search and `cdf` aliases. The Linux-only aliases (`del`, `update`) turn on only when `gio` or `omarchy-update` exist.

## Groups

clipboard, navigation, listing, search, files, dates and stamps, git, system, small tools, typo fixes. Run `als <word>` to search the aliases.

## Do I use them?

`usage.sh` counts how often each alias appears in your atuin shell history, most used first. Needs `atuin` and `rg`.

## Credit

The idea comes from Chris Wiggins' public aliases ([chrishwiggins/mise](https://github.com/chrishwiggins/mise)). His file is tcsh and macOS-only and has no license, so I copied none of it. I took the ideas (date stamps, clipboard helpers, typo fixes) and wrote my own.

## License

MIT. See `LICENSE`.

The live copy of this file sits in my dotfiles. `sync.sh` copies it here.
