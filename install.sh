#!/usr/bin/env bash

set -e

if ! command -v stow >/dev/null 2>&1; then
    echo "Error: GNU Stow is not installed."
    exit 1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*)
        target_dir="$HOME/AppData/Roaming"
        ;;
    *)
        target_dir="$HOME"
        ;;
esac

mkdir -p "$target_dir"

# Refresh existing links and add links for newly managed files/configs.
# This also lets renamed configs (such as nvim -> nvim_lazy) switch cleanly.
stow --dir="$script_dir" --target="$target_dir" --restow home
