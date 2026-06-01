#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
backup_suffix=".bak-$(date +%Y%m%d%H%M%S)"

link_file() {
  local source="$1"
  local target="$2"

  mkdir -p "$(dirname "$target")"

  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    return
  fi

  if [ -e "$target" ] || [ -L "$target" ]; then
    mv "$target" "${target}${backup_suffix}"
  fi

  ln -s "$source" "$target"
}

link_file "$repo_dir/.bash_profile" "$HOME/.bash_profile"
link_file "$repo_dir/.bashrc" "$HOME/.bashrc"
link_file "$repo_dir/.custom_commands.sh" "$HOME/.custom_commands.sh"
link_file "$repo_dir/.gitconfig" "$HOME/.gitconfig"
link_file "$repo_dir/.p10k.zsh" "$HOME/.p10k.zsh"
link_file "$repo_dir/.tmux.conf" "$HOME/.tmux.conf"
link_file "$repo_dir/.zprofile" "$HOME/.zprofile"
link_file "$repo_dir/.zshenv" "$HOME/.zshenv"
link_file "$repo_dir/.zshrc" "$HOME/.zshrc"

for item in "$repo_dir"/.config/*; do
  link_file "$item" "$HOME/.config/$(basename "$item")"
done

printf 'Dotfiles installed from %s\n' "$repo_dir"
