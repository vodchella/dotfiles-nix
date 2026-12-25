# Native Zsh configuration. Fish remains the default shell.

export TZ="Asia/Almaty"
export EDITOR=nvim

_zsh_config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
_zsh_data_home="${XDG_DATA_HOME:-$HOME/.local/share}"
_zsh_state_home="${XDG_STATE_HOME:-$HOME/.local/state}"
_zsh_cache_home="${XDG_CACHE_HOME:-$HOME/.cache}"

# Load the Nix environment when running outside an existing Nix session.
if [[ -z ${__ETC_PROFILE_NIX_SOURCED:-} ]]; then
    for _zsh_profile in "$HOME/.nix-profile/etc/profile.d/nix.sh" \
        /nix/var/nix/profiles/default/etc/profile.d/nix.sh \
        /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh; do
        if [[ -r "$_zsh_profile" ]]; then
            source "$_zsh_profile"
            break
        fi
    done
fi

if [[ -r "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" ]]; then
    source "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
fi
unset _zsh_profile

# Both the work Ubuntu and the Nix-managed laptop.
typeset -U path PATH
path=(
    "$HOME/opt"
    "$HOME/.local/bin"
    /opt/nvim-linux-x86_64/bin
    "${path[@]}"
    "$HOME/.nix-profile/bin"
    /run/current-system/sw/bin
    /nix/var/nix/profiles/default/bin
    "$_zsh_data_home/nvim/mason/packages/jdtls/bin"
)
export PATH

if [[ -d "$HOME/.nix-defexpr/channels/nixpkgs" ]]; then
    export NIX_PATH="${NIX_PATH:-nixpkgs=$HOME/.nix-defexpr/channels/nixpkgs}"
fi
if [[ -d "$HOME/.nix-profile/share/man" ]]; then
    export MANPATH="${MANPATH:+$MANPATH:}$HOME/.nix-profile/share/man:"
fi
if [[ -d "$HOME/.nix-profile/share/info" ]]; then
    export INFOPATH="${INFOPATH:+$INFOPATH:}$HOME/.nix-profile/share/info:"
fi

if (( $+commands[locale] )) && locale -a 2>/dev/null | grep -Eqi '^en_US\.utf-?8$'; then
    export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8
fi

if (( $+commands[nvimpager] )); then
    export PAGER=nvimpager GIT_PAGER=nvimpager
fi
if (( $+commands[nvim] )); then
    export MANPAGER='nvim +Man!'
fi

if [[ -z ${DOTFILES_CONFIG_DIR:-} ]]; then
    if [[ -d "$_zsh_config_home/home-manager" ]]; then
        export DOTFILES_CONFIG_DIR="$_zsh_config_home/home-manager"
    else
        export DOTFILES_CONFIG_DIR="$_zsh_config_home"
    fi
fi

# FZF: share the Nix configuration or use the work machine's options.
if [[ -r "$_zsh_config_home/fzf/fzfrc" ]]; then
    export FZF_DEFAULT_OPTS_FILE="$_zsh_config_home/fzf/fzfrc"
elif [[ -z ${FZF_DEFAULT_OPTS:-} ]]; then
    export FZF_DEFAULT_OPTS='--height 40% --border rounded --layout reverse --pointer "▶" --marker "⇒" --margin=1,3'
fi

# Optional machine-specific settings, outside the dotfiles repository.
if [[ -r "$_zsh_config_home/zsh/local.zsh" ]]; then
    source "$_zsh_config_home/zsh/local.zsh"
fi

# OCaml toolchain, where installed.
if (( $+commands[opam] )); then
    eval "$(opam env --shell=zsh)"
fi

# Opt in separately from Fish; opening Zsh for tests should just open Zsh.
if [[ -z ${TMUX:-} && ${RUN_TMUX_ON_ZSH_STARTUP:-0} == 1 && -n ${DISPLAY:-} ]] &&
   (( $+commands[tmux] )); then
    exec tmux new-session "${commands[zsh]}"
fi

# Persistent history, kept separate from Fish.
mkdir -p -- "$_zsh_state_home/zsh" "$_zsh_cache_home/zsh"
HISTFILE="$_zsh_state_home/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_dups hist_ignore_space hist_reduce_blanks

# Vim bindings and completion.
bindkey -v
KEYTIMEOUT=10
autoload -Uz compinit add-zsh-hook up-line-or-beginning-search down-line-or-beginning-search
typeset -U fpath
for _zsh_share in "$HOME/.nix-profile/share" /run/current-system/sw/share "$_zsh_data_home" /usr/local/share /usr/share; do
    if [[ -d "$_zsh_share/zsh/site-functions" ]]; then
        fpath=("$_zsh_share/zsh/site-functions" "${fpath[@]}")
    fi
done
zmodload -i zsh/complist
compinit -d "$_zsh_cache_home/zsh/zcompdump-$ZSH_VERSION"
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for _zsh_keymap in viins vicmd; do
    bindkey -M "$_zsh_keymap" $'\e[A' up-line-or-beginning-search
    bindkey -M "$_zsh_keymap" $'\e[B' down-line-or-beginning-search
    bindkey -M "$_zsh_keymap" $'\eOA' up-line-or-beginning-search
    bindkey -M "$_zsh_keymap" $'\eOB' down-line-or-beginning-search
done

# FZF widgets must be registered after selecting vi mode.
if (( $+commands[fzf] )); then
    if _zsh_fzf_init=$(fzf --zsh 2>/dev/null); then
        eval "$_zsh_fzf_init"
    else
        # Distribution packages predating fzf --zsh.
        for _zsh_share in "$HOME/.nix-profile/share/fzf" /usr/share/doc/fzf/examples /usr/share/fzf /usr/share/fzf/shell; do
            if [[ -r "$_zsh_share/key-bindings.zsh" ]]; then
                if [[ -r "$_zsh_share/completion.zsh" ]]; then
                    source "$_zsh_share/completion.zsh"
                fi
                source "$_zsh_share/key-bindings.zsh"
                break
            fi
        done
    fi
    if (( $+widgets[fzf-file-widget] )); then
        bindkey -M viins '^F' fzf-file-widget
        bindkey -M vicmd '^F' fzf-file-widget
    fi
fi

# Navigation. Initialize zoxide after compinit.
if (( $+commands[zoxide] )); then
    eval "$(zoxide init zsh --cmd cd)"
fi

# GBTT's official adapter keeps directory changes in this shell.
if [[ -r "$_zsh_config_home/gbtt/gbtt.zsh" ]]; then
    source "$_zsh_config_home/gbtt/gbtt.zsh"
fi

# Keep the familiar aliases from Fish.
alias 'cd..'='cd ..'
alias gc='cd "$DOTFILES_CONFIG_DIR"'
alias hms='home-manager switch'
alias gg="nvim '+Neogit kind=replace'"
alias nd='nix develop --command zsh'
alias p='run-posting'
alias s='serpl'
alias v='nvim'
alias vv='nvr -s'
alias vr='nvr'
alias reboot='sudo reboot'
alias poweroff='sudo poweroff'
alias alseco-connect='sudo swanctl --initiate --child alseco'
alias alseco-disconnect='sudo swanctl --terminate --ike alseco'

# Yazi can change the caller's directory.
y() {
    local tmp cwd result=0
    tmp=$(mktemp -t yazi-cwd.XXXXXX) || return 1
    {
        command yazi "$@" --cwd-file="$tmp" || result=$?
        if [[ -s "$tmp" ]]; then
            cwd=$(<"$tmp")
            if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
                builtin cd -- "$cwd" || result=$?
            fi
        fi
    } always {
        rm -f -- "$tmp"
    }
    return "$result"
}

# Report the working directory to the terminal (OSC 7).
_zsh_update_cwd() {
    local LC_ALL=C
    local encoded='' character escaped
    local -i index
    for (( index=1; index<=${#PWD}; index++ )); do
        character=${PWD[index]}
        if [[ "$character" == [a-zA-Z0-9/._~-] ]]; then
            encoded+="$character"
        else
            printf -v escaped '%%%02X' "'$character"
            encoded+="$escaped"
        fi
    done
    printf '\e]7;file://%s%s\e\\' "$HOST" "$encoded"
}
add-zsh-hook chpwd _zsh_update_cwd

# Fish-like autosuggestions and syntax highlighting, from system packages.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
for _zsh_share in "$HOME/.nix-profile/share" /run/current-system/sw/share "$_zsh_data_home" /usr/local/share /usr/share; do
    if [[ -r "$_zsh_share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
        source "$_zsh_share/zsh-autosuggestions/zsh-autosuggestions.zsh"
        break
    fi
done

# Reuse the prompt already installed on either machine.
PROMPT='%F{red}❯%f '
if (( $+commands[oh-my-posh] )); then
    for _zsh_theme in "$_zsh_config_home/ohmyposh/vodchella.omp.json" \
        "$_zsh_config_home/oh-my-posh/config.json" \
        "${ZDOTDIR:-$_zsh_config_home/zsh}/../oh-my-posh/config.json"; do
        if [[ -r "$_zsh_theme" ]]; then
            eval "$(oh-my-posh init zsh --config "$_zsh_theme")"
            break
        fi
    done
fi

if (( $+commands[direnv] )); then
    eval "$(direnv hook zsh)"
fi

# Fish-like cursor shapes for Vi modes (steady block / steady bar).
autoload -Uz add-zle-hook-widget
_zsh_update_cursor() {
    case ${KEYMAP:-main} in
        vicmd|visual|viopp) printf '\e[2 q' ;;
        *)                 printf '\e[6 q' ;;
    esac
}
add-zle-hook-widget line-init _zsh_update_cursor
add-zle-hook-widget keymap-select _zsh_update_cursor

# Load syntax highlighting last, after all widgets and other integrations.
typeset -A ZSH_HIGHLIGHT_STYLES
# Match Fish's ANSI colors: normal commands, cyan arguments and options.
ZSH_HIGHLIGHT_STYLES[default]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[arg0]='none'
ZSH_HIGHLIGHT_STYLES[command]='none'
ZSH_HIGHLIGHT_STYLES[hashed-command]='none'
ZSH_HIGHLIGHT_STYLES[builtin]='none'
ZSH_HIGHLIGHT_STYLES[alias]='none'
ZSH_HIGHLIGHT_STYLES[function]='none'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
ZSH_HIGHLIGHT_STYLES[comment]='fg=red'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=cyan,bold'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=green'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=cyan,underline'
for _zsh_share in "$HOME/.nix-profile/share" /run/current-system/sw/share "$_zsh_data_home" /usr/local/share /usr/share; do
    if [[ -r "$_zsh_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
        source "$_zsh_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
        break
    fi
done

unset _zsh_keymap _zsh_share _zsh_fzf_init _zsh_theme
unset _zsh_config_home _zsh_data_home _zsh_state_home _zsh_cache_home

print -r -- 'Hello, Vodchella!'
_zsh_update_cwd
