# SPDX-License-Identifier: MIT
# Amelia Linux CLI Enhancements
# Automatically loaded for interactive shells

if [ -n "${PS1:-}" ] && [ -z "${AMELIA_CLI_LOADED:-}" ]; then
    export AMELIA_CLI_LOADED=1

    # Aliases for modern CLI tools
    if command -v batcat >/dev/null 2>&1; then
        alias bat='batcat'
    fi
    if command -v fdfind >/dev/null 2>&1; then
        alias fd='fdfind'
    fi
    if command -v eza >/dev/null 2>&1; then
        alias ls='eza --icons'
        alias ll='eza -la --icons'
        alias lt='eza --tree --level=2 --icons'
    fi

    # Convenient maintenance shortcuts
    alias sys-update='sudo apt update && sudo apt upgrade -y && flatpak update -y'
    alias sys-clean='sudo apt autoremove --purge -y && sudo apt clean && flatpak uninstall --unused -y'

    # Display fastfetch on new terminal sessions
    if [ -t 1 ] && command -v fastfetch >/dev/null 2>&1 && [ -z "$FASTFETCH_SHOWN" ]; then
        export FASTFETCH_SHOWN=1
        fastfetch
    fi

    # Initialize Starship prompt for interactive bash sessions
    if [ -n "${BASH_VERSION:-}" ] && command -v starship >/dev/null 2>&1 && [ -z "${STARSHIP_SESSION_KEY:-}" ]; then
        if [ ! -f "${XDG_CONFIG_HOME:-$HOME/.config}/starship.toml" ] && [ -f /etc/skel/.config/starship.toml ]; then
            export STARSHIP_CONFIG="/etc/skel/.config/starship.toml"
        fi
        eval "$(starship init bash)"
    fi
fi
