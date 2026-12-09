#!/usr/bin/env bash
set -euo pipefail
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
rm -f "$bin_dir/hypr-autoidle"
echo "Removed $bin_dir/hypr-autoidle (remove the custom/hypridle module from waybar yourself)."
