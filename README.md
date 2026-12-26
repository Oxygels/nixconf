# nixconf

NixOS flake for my machines, built with [home-manager](https://github.com/nix-community/home-manager),
[disko](https://github.com/nix-community/disko) and [sops-nix](https://github.com/Mic92/sops-nix).

## Hosts

| Host     | GUI | Disk (disko) | Secrets repo |
| -------- | --- | ------------ | --------------- |
| `tower`  | yes | yes          | `nixconf-s`     |
| `laptop` | yes | yes          | `nixconf-s`     |
| `wsl`    | no  | no           | `nixconf-s-wsl` |

## Layout

```
flake.nix         inputs, mkHost builder, host definitions
hosts/<name>/     per-host NixOS config, home.nix, hardware config
modules/
  nixos/core/     system base: network, firewall, security, nix, memory
  nixos/gui/      desktop system: Hyprland, ly, Bluetooth, Steam, udev
  home/core/      user base: fish, git, neovim, lf, ssh, btop, direnv
  home/gui/       desktop user: Hyprland, quickshell, kitty, mpv, Brave
scripts/          install, switch and update helpers
wallpaper/
```

## How a host is built

Each host is a call to `mkHost` in `flake.nix`:

```nix
wsl = mkHost {
  hostname = "wsl";
  username = "oxy";
  gui = false;
  disk = false;
  secretsRepo = nixconf-s-wsl;
  extraModules = [ nixos-wsl.nixosModules.default ];
};
```

| Source   | NixOS                         | home-manager             | Included when       |
| -------- | ----------------------------- | ------------------------ | ------------------- |
| Core     | `modules/nixos/core`          | `modules/home/core`      | always              |
| Host     | `hosts/<name>`                | `hosts/<name>/home.nix`  | always              |
| Desktop  | `modules/nixos/gui`           | `modules/home/gui`       | `gui` (default)     |
| Disk     | disko + `disk-config.nix`     | -                        | `disk` (default)    |
| Secrets  | `secretsRepo` root            | `secretsRepo/home`, sops | `secrets` (default) |
| Extra    | `extraModules`                | -                        | if set              |

## Secrets

Secrets live in private repos, encrypted with sops and pulled in as flake inputs.
Evaluating a host requires SSH access to its secrets repo. Decrypting requires the
age key at `~/.config/sops/age/keys.txt`.

Each secrets repo has a root `default.nix` (NixOS module, `{ }` if unused) and a
`home/` directory (home-manager module).

## Usage

```sh
nix flake check --no-build      # evaluate all hosts
scripts/switch.sh [host]        # rebuild and switch (default: current host)
scripts/update.sh               # update inputs
nix flake update nixconf-s      # bump a secrets repo
```

### Fresh install

```sh
scripts/partition.sh /dev/xxx   # WIPES the disk, then formats (LUKS) and mounts it
scripts/install.sh <host>
```

## Updates

`scripts/update.sh` locks each public input to its newest commit that is at least 7 days
old, as a buffer against supply-chain attacks. Don't run `nix flake update` on those
inputs: it jumps to the branch head. For urgent security fixes, use `AGE=now scripts/update.sh`.
