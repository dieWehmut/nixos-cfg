# NixOS Configuration

This repository stores the declarative configuration for the `nixos` host.

## Layout

- `flake.nix`: flake entrypoint and auto-import wiring.
- `global/`: always-on system-wide NixOS configuration.
- `modules/`: optional NixOS modules gated by `Funktion.modules.*`.
- `devices/nixos/`: host-specific configuration and hardware config.
- `utils/files.nix`: helper used to auto-import `.nix` files.

## Deploy

```bash
./apply.sh
```

Equivalent command:

```bash
sudo nixos-rebuild switch --flake path:$PWD#nixos
```

## Secrets

Nezha Agent reads its private config from `/var/lib/nezha-agent/config.yml`.
That file is intentionally not stored in Git.
