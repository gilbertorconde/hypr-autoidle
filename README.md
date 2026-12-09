# hypr-autoidle

A waybar button to turn automatic idle on and off on Hyprland, similar to the
Caffeine extension on GNOME.

- **Auto idle on** (󰒲): `hypridle` is running, so the screen dims, locks,
  turns off and suspends as set in your `hypridle.conf`.
- **Auto idle off** (󰅶, red): `hypridle` is stopped, so the screen stays awake
  until you click again.

Click toggles it, right-click locks the screen with `hyprlock`. Each toggle
shows a desktop notification, and the tooltip shows the current state.

## Requirements

- Hyprland with [hypridle](https://github.com/hyprwm/hypridle)
- [waybar](https://github.com/Alexays/Waybar)
- `notify-send` (libnotify) and a notification daemon
- A [Nerd Font](https://www.nerdfonts.com/) for the icons
- `hyprlock` (only for right-click lock)

On Arch:

```sh
sudo pacman -S hypridle hyprlock waybar libnotify ttf-nerd-fonts-symbols
```

## Install

```sh
git clone https://github.com/gilbertorconde/hypr-autoidle.git
cd hypr-autoidle
./install.sh
```

This copies `hypr-autoidle` to `~/.local/bin` (set `BIN_DIR` to change it).

### Waybar

1. Add the module from [`waybar/module.jsonc`](waybar/module.jsonc) to your
   waybar modules file (`modules.json` or `config`).
2. Add `"custom/hypridle"` to one of `modules-left`, `modules-center` or
   `modules-right`, for example next to `"tray"`.
3. Add the styles from [`waybar/style.css`](waybar/style.css) to your
   `style.css`.
4. Reload waybar: `pkill -SIGUSR2 waybar`

### hypridle

hypridle must start with your session, for example in `hyprland.conf`:

```ini
exec-once = hypridle
```

The toggle does not change your `hypridle.conf`; it only stops and starts the
process. After a logout or reboot, auto idle is on again.

## Usage

```sh
hypr-autoidle toggle   # turn auto idle on or off
hypr-autoidle status   # print the state as waybar JSON
```

The script refreshes waybar with signal `SIGRTMIN+9`, which matches
`"signal": 9` in the module. If another module already uses 9, change both.

## Uninstall

```sh
./uninstall.sh
```

Then remove the `custom/hypridle` module and styles from your waybar config.

## License

MIT
