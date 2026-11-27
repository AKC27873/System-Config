#!/usr/bin/env bash

set -euo pipefail

# Resolve everything relative to this script so it works from any directory.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

NVIM_DIR="$CONFIG/nvim"
TPM_DIR="$HOME/.tmux/plugins/tpm"
THEMEPACK_DIR="$CONFIG/tmux/plugins/tmux-themepack"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m==>\033[0m %s\n' "$*" >&2; }
die() {
    printf '\033[1;31mxx\033[0m %s\n' "$*" >&2
    exit 1
}

backup() {
    local target="$1"
    [[ -e "$target" || -L "$target" ]] || return 0
    local rel="${target#"$HOME"}"
    mkdir -p "$BACKUP_DIR/$(direname "$rel")"
    mv "$target" "$BACKUP_DIR/$rel"
    warn "Backed up $target -> $BACKUP_DIR/$rel"
}

install_file() {
    local src="$SCRIPT_DIR/$1" dest="$2"
    [[ -f "$src" ]] || die "Source file not found: $src"

    if [[ -f "$dest" ]] && cmp -s "$src" "$dest"; then
        info "Up to date: $dest"
        return 0
    fi
    backup "$dest"
    mkdir -p "$(dirname "$dest")"
    cp "$src" "$dest"
    info "Installed: $dest"
}

clone_or_update() {
    local url="$1" dest="$2"

    if [[ -d "$dest/.git" ]]; then
        info "Updating $(basename "$dest")"
        git -C "$dest" pull --ff-only --quiet || warn "Could not update $dest"
    else
        backup "$dest"
        mkdir -p "$(dirname "$dest")"
        info "Cloning $url"
        git clone --depth 1 --quiet "$url" "$dest"
    fi
}

command -v git >/dev/null 2>&1 || die "git is required"
for cmd in nvim tmux fish; do
    command -v "$cmd" >/dev/null 2>&1 || warn "$cmd is not installed (config can not be copied)"
done

if [[ -f "$NVIM_DIR/lua/config/lazy.lua" ]]; then
    info "LazyVim already installed, skipping Neovim Install"
else
    backup "$NVIM_DIR"
    info "Installing LazyVim Starter"
    git clone --depth 1 --quiet https://github.com/LazyVim/starter "$NVIM_DIR"
    rm -rf "$NVIM_DIR/.git"
fi

install_file luafiles/core.lua "$NVIM_DIR/lua/plugins/core.lua"
install_file luafiles/keymaps.lua "$NVIM_DIR/lua/config/keymaps.lua"

# Installing Tmux config
install_file dotfiles/.tmux.conf "$HOME/.tmux.conf"
clone_or_update https://github.com/tmux-plugins/tpm.git "$TPM_DIR"
clone_or_update https://github.com/jimeh/tmux-themepack.git "$THEMEPACK_DIR"

# Fish Setup for shell
install_file dotfiles/config.fish "$CONFIG/fish/config.fish"
install_file dotfiles/config.ghostty "$CONFIG/ghostty/config.ghostty"

echo 
info "All done"

[[ -d "$BACKUP_DIR"]] && info "Previous configs saved in: $BACKUP_DIR"
