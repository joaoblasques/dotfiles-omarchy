# aliases.zsh: personal zsh aliases. Written for Omarchy (Linux), portable to macOS.
#
# Idea credit: Chris Wiggins' public aliases (https://github.com/chrishwiggins/mise).
# His file is tcsh and macOS-only, and has no license, so nothing here is copied.
# I took the ideas (date stamps, clipboard helpers, typo fixes) and wrote my own.
#
# Load it from ~/.zshrc with:   source ~/.config/zsh/aliases.zsh
# Rule for this file: every alias has a "why" comment, and no name shadows an Omarchy
# default (a c cx cy ca d r t h ic ix icx n g gcm gcam gcad ga gd) or a real program (gs).

# ------------------------------------------------------------------ clipboard
# One name for "copy" and "paste" on both Linux (Wayland) and macOS.
# The rest of this file uses `clip`, so only this block knows which OS we run on.
if (( $+commands[wl-copy] )); then
  alias clip='wl-copy'
  alias paste='wl-paste'
elif (( $+commands[pbcopy] )); then
  alias clip='pbcopy'
  alias paste='pbpaste'
fi

# ------------------------------------------------------------------ navigation
alias up='cd ..'                  # one level up, two keystrokes
alias up2='cd ../..'
alias up3='cd ../../..'
alias -- -='cd -'                 # back to the previous directory
alias path='print -l $path'       # PATH one entry per line, easy to read
alias reload='exec zsh'           # fresh shell; picks up edits to this file

mkcd() { mkdir -p -- "$1" && cd -- "$1"; }          # make a directory and enter it
cdf()  { local d; d=$(fd -t d . "${1:-.}" | fzf) && cd -- "$d"; }  # fuzzy-pick a subdirectory
groot() { cd "$(git rev-parse --show-toplevel)"; }  # jump to the git repo root

# ------------------------------------------------------------------ listing
# eza replaces ls, with a git status column. Icons stay off by default in eza 0.23, so no flag is needed.
alias l='eza -la --git'
alias ll='eza -l --git'
alias lt='eza --tree --level=2'          # quick tree view
alias ltr='eza -la --sort=modified --git' # newest file LAST, so it sits next to the prompt
alias dud='du -h --max-depth=1 | sort -h'           # which subfolder eats the disk
alias big='du -ah . 2>/dev/null | sort -rh | head -20'  # 20 biggest files and folders below here

# ------------------------------------------------------------------ search
alias rgi='rg -i'                 # case-insensitive search
alias rgl='rg -l'                 # only the file names that match
alias als='alias | rg -i'         # find an alias by name or content: als git

# ------------------------------------------------------------------ files
alias mi='mv -i'                  # ask before overwriting on move
alias cpi='cp -i'                 # ask before overwriting on copy
alias md='mkdir -pv'              # make nested directories, say what was made
alias please='sudo'               # politeness costs nothing
(( $+commands[gio] )) && alias del='gio trash'   # move to trash, never rm; undoable

# ------------------------------------------------------------------ dates and stamps
# Stamps sort correctly as file names (year first) and contain no characters that need quoting.
alias ts='date +%Y-%m-%dT%Hh%Mm%Ss'                 # 2026-12-30T14h05m09s
alias today='date +%F'                              # 2026-12-30
alias now='date "+%a, %Y-%m-%d, %H:%M"'             # Wed, 2026-12-30, 14:05
alias tsclip='ts | tr -d "\n" | clip'               # stamp straight into the clipboard
alias dump='paste > "$(ts).txt"'                    # clipboard to a time-stamped file

# ------------------------------------------------------------------ git
# Short names that do not collide with the Omarchy ones (g, ga, gd, gcm, gcam, gcad).
alias gst='git status -sb'                          # short status with branch line
alias glg='git log --oneline --graph --decorate -20'
alias gdf='git diff'
alias gds='git diff --staged'                       # what the next commit will contain
alias gpl='git pull --rebase --autostash'           # safe pull when several sessions write one repo
alias gp='git push'
alias gundo='git reset --soft HEAD~1'               # undo the last commit, keep the changes staged

# ------------------------------------------------------------------ system (Linux / Omarchy)
(( $+commands[omarchy-update] )) && alias update='omarchy-update'  # full system update
alias ipa='ip -br addr'                             # interfaces and addresses, one line each
alias ports='ss -tulpn'                             # who listens on which port
alias failed='systemctl --failed'                   # units that broke at boot
alias jerr='journalctl -p err -b --no-pager | tail -50'  # errors since boot

# ------------------------------------------------------------------ small tools
alias serve='python3 -m http.server 8000'           # share the current folder over HTTP
alias jsonp='python3 -m json.tool'                  # pretty-print JSON from a pipe: cmd | jsonp
alias ealias='${EDITOR:-nvim} ~/.config/zsh/aliases.zsh'  # edit this file

# ------------------------------------------------------------------ typo fixes
# My fingers get these wrong all the time. Cheaper than retyping.
alias gti='git'
alias claer='clear'
alias pdw='pwd'
alias grpe='grep'
alias sl='ls'
alias alais='alias'
alias mroe='less'
alias oepn='open'                 # `open` is an Omarchy function that wraps xdg-open
