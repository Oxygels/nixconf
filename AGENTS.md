# AGENTS.md

Personal NixOS flake for three hosts (`tower`, `laptop`, `wsl`), using home-manager and disko.

## Rules

- **Never run `nix flake update` without an input name, or on any input except `nixconf-s`/`nixconf-s-wsl`.** It jumps to branch head and bypasses the cooldown (see Updating).
- Only run `scripts/switch.sh` when explicitly asked. Never run it under sudo; it elevates itself.
- `scripts/partition.sh` **destroys the target disk**. Fresh installs only, with explicit user confirmation.
- After creating a file, run `git add -N <file>`. Flakes only see git-tracked files, so the build silently lacks it otherwise (e.g. "X is not a type" for a new QML component).
- Never rewrite QML/config files wholesale; use targeted edits. Nerd Font icons are private-use glyphs that look blank in agent output and get dropped. Write glyphs as escapes (`"\uf017"`) and check `git diff` for lost ones.
- Never put secrets in this repo or in Nix options: both git and the Nix store expose them.

## Commands

- `nix flake check --no-build`: evaluates all hosts and packages. Run after any change to `flake.nix` or modules. There is no test suite; this is the correctness gate.
- `scripts/switch.sh [host]`: regenerates the hardware config (except on `wsl`), points `~/.local/state/nixconf` at this checkout, then `nh os switch`. Defaults to the current hostname.
- `scripts/update.sh`: updates the cooled flake inputs (see Updating).
- `scripts/partition.sh /dev/xxx`: disko partition, format (LUKS) and mount.
- `scripts/install.sh <host>`: `nixos-install` onto the disk mounted by `partition.sh`.
- `scripts/ui/reset_launcher.sh`: clears the quickshell launcher's launch counts.

## Layout

| Path | Contents | Used by |
|---|---|---|
| `flake.nix` | inputs, `mkHost`, host definitions | all |
| `hosts/<name>/` | `default.nix` (NixOS), `home.nix` (home-manager), generated `hardware-configuration.nix` where applicable | that host |
| `modules/nixos/core`, `modules/home/core` | networking, security, shell, git, lf, fish, nvim, btop, direnv, claude-code, ssh | all |
| `modules/nixos/gui`, `modules/home/gui` | Hyprland, quickshell, hyprlock, easyeffects, brave-origin, udev rules | `gui = true` |
| `modules/nixos/core/disk-config.nix` | disko layout | `disk = true` |

`modules/home/unstable/` is an empty, untracked leftover. Ignore it.

### `mkHost` (`flake.nix`)

Flags decide which modules a host gets: `gui`, `disk` and `secrets` (all default `true`), `secretsRepo` (default `nixconf-s`), `extraModules`. Follow this pattern for new optional subsystems.

- `tower`, `laptop`: defaults.
- `wsl`: `gui = false`, `disk = false`, `secretsRepo = nixconf-s-wsl`, plus the NixOS-WSL module.

Module arguments differ:

- NixOS modules get `inputs`, `hostname`, `username`.
- home-manager modules get each input directly by name (no `inputs`), plus `hostname`, `username`.

home-manager uses `useGlobalPkgs`, `useUserPackages` and `backupFileExtension = "bak"`. There is no separate `nixpkgs-unstable`; use `pkgs` everywhere.

## Conventions

- Prefer one file per program when it makes sense: config for tool `foo` goes in its own `foo.nix`, imported by the folder's `default.nix` (or the host's `home.nix`), not appended to an unrelated file. Example: `hosts/tower/retroarch.nix`.
- Prefer home-manager options. If a config file can't be expressed that way, put it in `config/<program>/` next to the program's module and link it with `xdg.configFile`. Example: `modules/home/core/lf.nix`.
- The disko `device` in the flake is a placeholder. The real one only comes from `partition.sh`.

## Program notes

### Quickshell (`modules/home/gui/quickshell/qml/`)

- No hot reload: `~/.config/quickshell/default` links to the Nix store. Edits need a switch, then a shell restart (`quickshell kill` and relaunch, or relog).
- If a change "isn't working", first check that `~/.config/quickshell/default/` contains it.
- Check for load/parse errors without switching: `cd modules/home/gui/quickshell/qml && timeout 6 quickshell -p .`. The "Could not register notification server" warning is expected while the real shell runs. Popups need a click, so this doesn't exercise them.

### Neovim (`modules/home/core/neovim.nix`)

LazyVim. `init.lua`, `lua/` and `snippets/` are linked individually so `~/.config/nvim` stays writable. `lazy-lock.json` links to the repo checkout through `~/.local/state/nixconf` (set by `scripts/switch.sh`, so rerun it if the repo moves), so `:Lazy update` shows up in `git diff`; commit it. On another host, run `:Lazy restore` after pulling. Treesitter is fully managed by lazy (plugin, parsers, queries); parsers compile at runtime with the `gcc` and `tree-sitter` from `extraPackages`.

### Claude Code (`modules/home/core/claude-code.nix`)

- The global `CLAUDE.md` comes from `modules/home/core/claude/CLAUDE.md` on every host.
- On `wsl`, sops owns `~/.claude/settings.json`, so `hosts/wsl/home.nix` forces `settings` to `{ }` to stop home-manager writing it.

### RetroArch (`hosts/tower/retroarch.nix`)

- `settings` become a read-only store file passed with `--appendconfig`. It overrides the writable `~/.config/retroarch/retroarch.cfg` on each launch.
- RetroArch saves the merged result to `retroarch.cfg` on exit. Removing a key from Nix therefore leaves its old value there; delete that line by hand.
- Settings not listed in Nix (e.g. RetroAchievements) are managed in the UI.
- Core options are not merged: `core_options_path` points at a store file, so edit them in Nix only.

## Updating (7-day cooldown)

`flake.nix` tracks branches (`nixos-unstable`, `master`, ...), but `flake.lock` holds commits at least 7 days old. This lags behind supply-chain attacks, most of which are caught within days.

1. Run `scripts/update.sh`. It locks each `github:` input to the newest old-enough commit and leaves `flake.nix` alone.
2. Review the `flake.lock` diff.
3. Skim `git log <old>..<new>` in nixpkgs and home-manager, only for packages/options used here.

- Urgent security fix: `AGE=now scripts/update.sh` (or `AGE="2 days ago"`).
- Some packages may build locally, since a picked commit may not be a Hydra-evaluated channel head.
- Not cooled: `nixconf-s`, `nixconf-s-wsl`, and transitive inputs that don't follow `nixpkgs` (`flake-utils`, `flake-compat`, `systems`).
- A new non-GitHub input must be added to `SKIP` in `scripts/update.sh`, or the script fails.

## Secrets

Secrets live in two private repos, `git+ssh://git@github.com/Oxygels/<repo>.git`, pulled in as `flake = false` inputs:

- `nixconf-s` (`tower`, `laptop`): home-manager sops setup, rclone secret.
- `nixconf-s-wsl` (`wsl`): NixOS DNS settings, home-manager sops and Claude config, `secrets/claude.yaml` (encrypted `settings.json` with the API token).

Each repo needs a root `default.nix` (NixOS module, `{ }` if unused), a `home/` (home-manager module), and its own `.sops.yaml` with its hosts' age keys.

To change a secret:

1. Clone the repo and run `sops secrets/<file>.yaml` there.
2. Commit and push. The inputs read from GitHub, not a local clone.
3. Here, run `nix flake update nixconf-s` or `nix flake update nixconf-s-wsl`.

The target machine decrypts with `~/.config/sops/age/keys.txt`, which must exist there.
