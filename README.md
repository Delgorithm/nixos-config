# nixos-config

This repository is my first NixOS experimentation.

I'm using it to learn and explore how powerful NixOS can be.

## Current setup

- NixOS configuration managed with flakes (`flake.nix` + `flake.lock`)
- Single host for now: `nixos` (`nixosConfigurations.nixos`)
- Home Manager integrated via the NixOS module for user `delgo`
- Nix settings: flakes enabled, `nix-command` enabled, Noctalia Cachix cache configured
- Desktop stack (current): Niri (Wayland compositor) + Noctalia shell, Kitty terminal
- System config includes: Mullvad VPN
- Home Manager config includes: Zen Browser, Neovim, Git/GitHub CLI setup, Lazygit, Obsidian, OpenCode, packages, shell config

## Repository structure

```text
.
├── flake.nix                  # Flake entrypoint (inputs + nixosConfigurations.nixos)
├── flake.lock                 # Pinned flake inputs
├── hosts/
│   └── nixos/
│       ├── default.nix        # Main host config (user, services, boot, nix settings)
│       ├── hardware-configuration.nix
│       ├── fonts.nix
│       ├── mullvad.nix
│       └── niri.nix           # Enables Niri at system level
└── home/
    ├── default.nix            # Home Manager entrypoint
    ├── programs/              # Program/module configs (kitty, neovim, niri, noctalia, zen, etc.)
    ├── shell/                 # Shell config (bash, starship)
    └── wallpaper/             # Wallpaper assets and Home Manager wallpaper config
```

## What's inside

- `hosts/nixos/`: machine-specific NixOS configuration for the current host
- `home/programs/`: user applications and desktop-related Home Manager modules
- `home/shell/`: shell environment configuration
- `home/wallpaper/`: wallpaper files and the module that sets the wallpaper
- `flake.nix`: wires `nixpkgs`, `home-manager`, `zen-browser`, and `noctalia` together

## Future goals

I want this configuration to manage multiple machines/use cases in one place:

- My current laptop
- A gaming computer
- A self-hosting setup
- A VPS
- A sandbox (for dev interviews, take-home projects, and testing)
