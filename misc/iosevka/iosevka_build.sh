#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
build_dir="${XDG_CACHE_HOME:-$HOME/.cache}/iosevka-build"
font_dir="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/Carbonsevka"

if command -v doas >/dev/null; then priv=doas; else priv=sudo; fi

declare -A pacman_deps=( [git]=git [node]=nodejs [npm]=npm [fc-cache]=fontconfig )
declare -A aur_deps=( [ttfautohint]=ttfautohint-cli )

missing_pacman=()
missing_aur=()
for cmd in "${!pacman_deps[@]}"; do
  command -v "$cmd" >/dev/null || missing_pacman+=("${pacman_deps[$cmd]}")
done
for cmd in "${!aur_deps[@]}"; do
  command -v "$cmd" >/dev/null || missing_aur+=("${aur_deps[$cmd]}")
done

if (( ${#missing_pacman[@]} + ${#missing_aur[@]} > 0 )); then
  echo "missing packages:"
  if (( ${#missing_pacman[@]} )); then echo "  pacman: ${missing_pacman[*]}"; fi
  if (( ${#missing_aur[@]} )); then echo "  aur:    ${missing_aur[*]}"; fi

  read -rp "install them? [y/N] " ans
  [[ $ans == [yY]* ]] || { echo "aborting.." >&2; exit 1; }

  if (( ${#missing_pacman[@]} )); then
    "$priv" pacman -S --needed "${missing_pacman[@]}"
  fi
  if (( ${#missing_aur[@]} )); then
      command -v yay >/dev/null || { echo "use yay (or install urself)" >&2; exit 1; }
    yay -S --needed "${missing_aur[@]}"
  fi
fi
