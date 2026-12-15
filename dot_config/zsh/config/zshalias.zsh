# Alias for colors — GNU probe (GNU: Linux, brew coreutils; BSD: macOS stock)
if ls --color=auto / >/dev/null 2>&1; then
  alias ls='ls --color=auto' dir='dir --color=auto' vdir='vdir --color=auto'
  alias grep='grep --color=auto' fgrep='fgrep --color=auto' egrep='egrep --color=auto'
  alias diff='diff --color=auto'
else
  # BSD/macOS: CLICOLOR=1 (déjà posé dans .zshenv) colore ls/dir/vdir sans alias
  alias grep='grep --color'    # BSD grep: --color nu, pas de valeur
fi

alias vim="nvim" # Neovim FTW
alias k=kubectl
alias reset-dns-darwin="sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder"
