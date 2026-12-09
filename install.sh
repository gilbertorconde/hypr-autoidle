#!/usr/bin/env bash
# Install hypr-autoidle to ~/.local/bin (or $BIN_DIR).
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

for dep in hypridle waybar notify-send pgrep; do
  command -v "$dep" >/dev/null || echo "warning: '$dep' not found in PATH" >&2
done

install -Dm755 "$here/hypr-autoidle" "$bin_dir/hypr-autoidle"
echo "Installed $bin_dir/hypr-autoidle"
echo
echo "Next: add the waybar module and styles:"
echo "  $here/waybar/module.jsonc"
echo "  $here/waybar/style.css"
echo "then reload waybar:  pkill -SIGUSR2 waybar"
