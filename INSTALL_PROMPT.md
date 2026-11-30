# Prompt for an agent: install sway-tui-launcher on this machine

Copy everything below into an AI coding agent running on the target machine.

---

You are installing **sway-tui-launcher**, a single-file Python 3 terminal app
launcher for the Sway window manager. It lists `.desktop` applications, renders
icons as unicode blocks with `chafa`, and launches apps detached. This
repository contains everything you need: `sway-launcher` (the program),
`sway-config.snippet` (Sway config), `install.sh` (installer).

## Steps

1. **Verify the environment.** Run `echo $XDG_CURRENT_DESKTOP; which sway swaymsg python3 chafa`.
   Sway must be installed. Python must be 3.8+. Only the standard library is used.
2. **Install missing dependencies** with the system package manager
   (ask before using sudo): `chafa` (required), a terminal that supports setting
   the Wayland app_id, e.g. `foot` (recommended). `fuzzel` is optional.
3. **Detect the user's setup** in `~/.config/sway/config`:
   - the terminal variable (`set $term ...`) and the mod key (`set $mod ...`);
   - whether `$mod+d` is already bound. If it is, do NOT overwrite it. Ask the
     user which key to use (the original setup uses `$mod+d` for this launcher and
     `$mod+Shift+d` for fuzzel).
4. **Terminal compatibility.** The snippet runs `$term -a sway-launcher-tui -e ...`.
   `foot` supports `-a` as app_id. Adapt for others:
   - alacritty: `alacritty --class sway-launcher-tui -e ...`
   - kitty: `kitty --class sway-launcher-tui ...`
   - wezterm: `wezterm start --class sway-launcher-tui -- ...`
   The `for_window` rule must match the resulting app_id (`sway-launcher-tui`).
5. **Install.** Run `./install.sh` from the repo root. It symlinks
   `sway-launcher` to `~/.local/bin/sway-launcher` (backing up any existing
   file), backs up the sway config, appends the snippet if absent, and reloads
   Sway. If you adapted the snippet for another terminal or key, edit
   `sway-config.snippet` first.
6. **Ensure `~/.local/bin` is in `PATH`** (the Sway binding uses the full path,
   so this only matters for running it manually).
7. **Verify.**
   - `sway-launcher --version` prints a version.
   - `swaymsg -t get_tree | grep sway-launcher-tui` after pressing the keybinding
     shows the window, which should float centered (~62% x 68%).
   - Typing filters apps; Enter launches; Esc/Ctrl-C quits.

## Rules

- Back up files before editing them; never delete the user's config.
- Never replace an existing keybinding without asking.
- Do not run `git push` or change the remote.
- User prefs live in `~/.config/sway-launcher/config.json`; leave them alone.
