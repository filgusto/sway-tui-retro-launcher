# sway-tui-launcher

A terminal app launcher for Sway. Lists `.desktop` apps, shows icons rasterized
into unicode blocks via [chafa](https://hpjansson.com/chafa/), launches detached.
Single-file Python 3, standard library only.

![sway-tui-launcher screenshot](docs/screenshot.png)

Features: list/grid view (Tab), type-to-filter, user sections (Ctrl-N),
hide apps (Ctrl-X), reorder (Ctrl-G), single instance (re-focuses if open).

## Install

    ./install.sh

Needs `python3`, `chafa`, and a terminal with app_id support (e.g. `foot`).
Agents: see [INSTALL_PROMPT.md](INSTALL_PROMPT.md).

Preferences: `~/.config/sway-launcher/config.json`

## License

Public domain (Unlicense).
