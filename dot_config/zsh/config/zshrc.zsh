#! /usr/bin/env zsh

# History

HISTFILE="$ZDOTDIR/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

### BEGIN OPTIONS ###

setopt EXTENDED_HISTORY # Timestamps
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FCNTL_LOCK # Can provide better performance when writing to the history file
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE # Command that start with a whitespace are not stored in the history
setopt HIST_LEX_WORDS # Treat quoted argument as single words. Can reduce performance on large history file
setopt HIST_NO_STORE # Do not store the history command in history
setopt HIST_REDUCE_BLANKS
setopt HIST_SAVE_NO_DUPS
setopt HIST_VERIFY # When using history expansion (!!), you have to press enter to execute the command
setopt SHARE_HISTORY

# Changing Directories

setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS

# Completion

setopt ALWAYS_TO_END
setopt GLOB_COMPLETE # Add a menu selecter for globing

# Expansion and Globbing

setopt BAD_PATTERN # Warning if a pattern seems not correct
setopt EXTENDED_GLOB
setopt NOMATCH

# Input/Output

setopt PATH_DIRS # You can execute command from a subdirectory that is in the path
setopt PRINT_EXIT_VALUE
setopt RC_QUOTES # You can type 'it''s a nice day' instead of escaping the quote

# Job Control

setopt NOTIFY

# Prompting

setopt PROMPT_SUBST

# Zle

unsetopt BEEP

### END OPTIONS ###

# Keybinds

bindkey -e

# Completion

zmodload zsh/complist
autoload -Uz compinit
compinit # the dump IS the cache: auto-invalidated on fpath file-count or zsh version change
# Byte-compile the dump only when it's newer than its .zwc (pattern zcompare/zimfw)
() {
    local dump="${ZDOTDIR}/.zcompdump"
    if [[ -s $dump && ( ! -s $dump.zwc || $dump -nt $dump.zwc ) ]]; then
        zcompile -R -- "$dump"
    fi
}

zstyle ':completion:*' use-cache on
zstyle ':completion:*:*:*:*:commands' ignored-patterns '_*'
zstyle ':completion:*' completer _complete
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Za-z}' '+l:|=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:warnings' format '%F{red}-- no matches found --%f'
zstyle ':completion:*:corrections' format '%F{33}-- %d (errors: %e) --%f'
zstyle ':completion:*:options' auto-description '%.30'

bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char

autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey "^[[A" history-beginning-search-backward-end
bindkey "^[[B" history-beginning-search-forward-end
bindkey "^[OA" history-beginning-search-backward-end
bindkey "^[OB" history-beginning-search-forward-end
[[ -n $terminfo[kcuu1] ]] && bindkey "$terminfo[kcuu1]" history-beginning-search-backward-end
[[ -n $terminfo[kcud1] ]] && bindkey "$terminfo[kcud1]" history-beginning-search-forward-end

# Keychain
eval "$(keychain --eval --quiet)"

# Fuzzy Search
source <(fzf --zsh)

# Zoxide
eval "$(zoxide init zsh --cmd cd)"
