# Theme-aware web app icons for Omarchy

Theme-aware Papercraft-style icons for Omarchy web apps. Each icon redraws
itself in the colors of the active Omarchy theme (on every `omarchy theme set`).

Included icons:

- `reddit.svg.tpl` — Reddit (Snoo)
- `twitch.svg.tpl` — Twitch (Glitch mark)

The templates are user overlays for the active icon set. Desktop entries and any
downloaded PNGs from `omarchy webapp install` are left alone; Omarchy prefers
the rendered SVG over a PNG of the same basename.

## Install

Copy this folder to the target machine and run the installer:

```bash
scp -r webapp-theme-icons other-machine:~
ssh other-machine bash webapp-theme-icons/install.sh
```

Or, if it's already on the machine:

```bash
# install all icons in the package
./webapp-theme-icons/install.sh

# or install specific ones
./webapp-theme-icons/install.sh reddit twitch
```

The installer copies the chosen `*.svg.tpl` files into
`~/.config/omarchy/icons/<active-set>/` and runs `omarchy-theme-set-icons` to
render them now.

## Notes

- Each web app's `.desktop` file must point at its icon basename (the default):
  - Reddit: `Icon=reddit` (`omarchy webapp install "Reddit" https://www.reddit.com`)
  - Twitch: `Icon=twitch` (`omarchy webapp install "Twitch" https://www.twitch.tv`)
- Icons are installed into the icon set that was active when you ran the
  installer. If you switch icon sets later, run the installer again.
- To keep a brand-colored look while still adapting per theme, change a
  template's gradient stops to a theme color variable (e.g. `{{ icon_red }}` /
  `{{ icon_orange }}`), then run `omarchy-theme-set-icons`.

## Uninstall

```bash
set_id=$(omarchy-icons-current --id)
rm -f ~/.config/omarchy/icons/"$set_id"/reddit.svg.tpl
rm -f ~/.config/omarchy/icons/"$set_id"/twitch.svg.tpl
omarchy-theme-set-icons
```

(Or remove only the ones you want.) The original downloaded PNGs are untouched,
so web apps fall back to them once the overlay is gone.

## Adding more icons

Drop another `<name>.svg.tpl` into this folder (matching the web app's icon
basename) and re-run the installer. Follow the same Papercraft structure as the
existing templates (disc gradient + `icon_shadow` + pale `icon_paper` mark with
cutouts).
