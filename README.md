# dotfiles

Arch Linux / X11 desktop: i3, polybar, rofi, picom, alacritty, plus a VSCodium
config and my pi agent settings. Expects to live in `~/dotfiles` (hardcoded in
`i3/config` for the wallpaper and in `install_dotfiles.sh`).

## Packages

```sh
sudo pacman -S i3-wm polybar rofi ttf-adwaitamono-nerd picom feh alacritty \
               i3lock-color xss-lock brightnessctl xorg-xrandr \
               pasystray network-manager-applet
```

`vscodium-bin` (or any `codium` in `$PATH`) is needed for the VSCodium half,
`pipewire-pulse`/`pulseaudio` for the volume keys (`pactl`).

## Install

```sh
git clone <repo> ~/dotfiles
~/dotfiles/install_dotfiles.sh
```

The script regenerates colours, then symlinks the config folders into
`~/.config/` and `pi/` to `~/.pi`. It refuses to overwrite anything that is not
already a symlink, so move existing configs out of the way first.

## Colours

`palette` is the single source of truth:

```
name   #RRGGBB   note     # colours
alpha  0-100     note     # the one opacity for every translucent surface
```

`alpha` drives everything transparent: polybar's bar background and its
alternate, rofi's backgrounds and window, and alacritty's window opacity.

Everything else is generated from it — edit the palette, then:

```sh
./gen_colors.sh          # also runs from install_dotfiles.sh
```

| Generated | Consumed by |
|---|---|
| `i3/colors.conf` | `include colors.conf` in `i3/config` |
| `i3/colors.sh` | sourced by `i3/lock.sh` |
| `polybar/colors.ini` | `include-file = colors.ini` in `polybar/config.ini` |
| `rofi/colors.rasi` | `@import "colors.rasi"` in `rofi/config.rasi` |
| `alacritty/colors.toml` | `[general] import` in `alacritty/alacritty.toml` (colours + `window.opacity`) |

Do not edit the generated files: they carry a `GENERATED ... do not edit` header
and get overwritten. Reload with `i3-msg reload`, `polybar-msg cmd restart`;
alacritty and rofi pick changes up on their own.

## Layout

```
palette  gen_colors.sh  install_dotfiles.sh  bg.png
i3/          config, colors.conf, colors.sh, lock.sh
polybar/     config.ini, colors.ini
rofi/        config.rasi, colors.rasi
picom/       picom.conf
alacritty/   alacritty.toml, colors.toml
pi/          agent/AGENTS.md, settings.json, models.json, web-search.json
vscodium-settings.json, vscodium-extensions.txt
```

## Not tracked

`pi/agent/` runtime state (sessions, auth, model cache, search cache) and
`pi/agent/bin/` are ignored — see `.gitignore`.
