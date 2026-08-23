# AGENTS.md — NixOS Config

## Architecture

- **NixOS flake** with 3 hosts: `pc` (Hyprland desktop), `server` (headless + WireGuard), `vm` (legacy)
- For each host, `hosts/<host>/configuration.nix` sets `networking.hostName` to match the flake host name (e.g. `pc`). Pass `--flake .#pc`, `.#server`, or `.#vm`
- `update-checker` auto-detect the current host via `$(hostname)`
- Entrypoint: `flake.nix` → `hosts/<host>/configuration.nix` → modular imports
- Key dirs: `hosts/` (per-host), `modules/shared/` (system + home-manager), `modules/users/` (user profiles), `overlays/`, `pkgs/`
- Users named after DE/WM: `hyprland`, `kde`, `server`, `quan` (VM legacy)

## Build Workflow

- **`rebuild <host>`** — shell function in `custom.zsh` (sourced in zsh module). Runs `sudo nixos-rebuild switch --flake /mnt/common/nixos#<host>`
- **`update <host>`** — `nix flake update` then `rebuild <host>`
- **`clean_build <N>`** — keep N generations, garbage collect
- Raw equivalent: `sudo nixos-rebuild switch --flake /mnt/common/nixos#pc`
- **Always `git add <new-files>` before rebuild** — Nix errors with "path does not exist" for untracked files
- `FLAKE_PATH` is always `/mnt/common/nixos`
- **After cloning on a new machine**: run `ya pack -i` inside `modules/shared/home-manager/packages/yazi/config` to restore yazi plugins/flavors (git-ignored; `package.toml` is the source of truth)

## Module Toggle Pattern

- Home-manager modules enabled via boolean flags in `home-manager.sharedModules`: `batMod = true`, `neovimMod = true`, `ezaMod = true`, etc.
- System modules similarly: `fcitx5Mod = true`, `hyprlandModule = true`, `userCustom.modules.docker = { enable = true; users = [ ... ]; }`

## Secrets

- Managed with `sops-nix`; age keys in `.sops.yaml`
- Encrypted file: `modules/shared/secrets.yaml`
- Keys: age1hvmx0uevw9slx7ulpvzcxp05zwcjtexxqchmhku3u0hh8fnrf96sq0d2fh (personal), age1qkddrrqm2m6e62jxl8lgmg7dv29f5agay5zz5vdy9p4wxj5p6prsa5gxlw (server)

## Custom Packages & Overlays

- Custom pkgs in `pkgs/`: `clipse`, `llama-cpp-rocm` (currently commented out in flake inputs)
- Overlays: `overlays/additions.nix` (new pkgs), `overlays/modifications.nix` (overrides — openldap test fix + clipse)
- Submodules: `modules/shared/home-manager/packages/neovim/config` (nvim), `modules/shared/home-manager/packages/wezterm/config` (wezterm)

## Constraints

- `system.stateVersion = info.stateVersion` → set in flake.nix (currently `"26.05"`)
- KDE is commented out in pc config (not actively used)
- No CI, no tests, no pre-commit hooks

## Shell Aliases & CLI Tools

- Preferred CLI tools: `bat` over `cat`, `eza` over `ls`, `rg` over `grep`, `fd` over `find`, `z` (zoxide) over `cd`, `yazi` over ranger, `btop` over `htop`, `dust` over `du`, `tokei` over `cloc`, `tldr` over `man`, `fastfetch` over `neofetch`
- `rebuild <host>` / `update <host>` / `clean_build <N>` — shell functions in `custom.zsh`
- `check <package>` — check package status via `hydra-check`
- `nix-list` → `nixos-rebuild list-generations`; `checkbuild` → `sudo nix-env -p /nix/var/nix/profiles/system --list-generations`
- `lg` → `lazygit`; `zed` → `zeditor`; `waybarrl` → `pkill -USR2 waybar`
- `cls` → `clear`; `reboot` → `systemctl reboot`; `shutdown` → `systemctl poweroff`

## Project Structure

```
/
├── flake.nix                   # Entry point & inputs
├── hosts/                      # Host-specific configs (pc, server, vm)
├── modules/
│   ├── de-wm/                  # Desktop environments
│   │   ├── hyprland/           # Nix + Lua (see hypr/ subdir)
│   │   └── kde/                # Plasma manager & system config
│   ├── shared/                 # Shared system + home-manager modules
│   └── users/                  # User profile definitions
└── pkgs/                       # Custom packages (clipse, etc.)
```

## Important Notes

- When modifying Hyprland, check `modules/de-wm/hyprland/hypr/` for Lua logic
- HM configs are heavily modularized in `modules/shared/home-manager/packages/`
- Prefer `builtins.readFile` for external configs or `inputs.<name>` for flake-based resources