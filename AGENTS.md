# Repository Instructions

- This repository stores personal Linux dotfiles. Config directories mirror their target paths, e.g. `nvim/.config/nvim` maps to `~/.config/nvim`.
- There is no bootstrap/sync tool, build system, test suite, linter, or formatter configured here. Do not invent an installation workflow; syntax-check changed POSIX shell scripts with `sh -n <path>`.
- `_scripts/niri/niri-wants.sh` and `_scripts/mount/mountall.sh` use `./` paths, so run each from its own directory rather than the repository root.
- `niri-wants.sh` changes the user systemd setup and restarts `swaybg`; do not run it as a harmless verification step.
- `mountall.sh` requires `sudo`, writes units to `/etc/systemd/system`, creates and chowns `/mnt/*` directories for user `luke`, and enables automounts. The real `/etc/samba/smbcredentials-unraid` is local and ignored; only its example is tracked.
- `uninstall-hyprland.sh` runs destructive `sudo pacman -Rns`; execute it only when explicitly requested.
- `swaybg.service` currently references `/home/luke/repos/dotfiles/_wallpapers/forest.png`, which is not tracked; do not assume that wallpaper path works.
- `lazy-lock.json`, real SMB credentials, and tracked `.bak`/`.bak2` files are intentional repository state; do not add ignored files or delete backup variants as cleanup.
