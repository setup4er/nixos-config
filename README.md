# NixOS Configuration

> [!WARNING]
> Before installing, review `home.nix` and remove or comment out packages you don't need (e.g., FreesmLauncher/Minecraft, KiCad, etc.).

## System Requirements

| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **Architecture & CPU** | x86_64, 2 cores (2.0 GHz+) | x86_64, 4–6+ cores / 8–12+ threads |
| **Memory (RAM)** | 4 GB (+ swap) | 16 GB (8 GB minimum for comfortable multitasking) |
| **Storage** | 40 GB free space (SSD) | 100+ GB NVMe SSD |
| **Graphics (GPU)** | Integrated GPU with OpenGL 3.3+ | Modern integrated (Intel UHD/Iris, AMD) or dedicated GPU (OpenGL 4.x) |
| **Firmware & Boot** | 64-bit UEFI | 64-bit UEFI (GPT, 256–512 MB EFI partition) |
| **Connectivity & Ports** | Ethernet / Wi-Fi, USB 2.0 | Wi-Fi, Bluetooth, USB 2.0/3.0 ports |

---

## Installation

### 1. Clean System (Fresh Install)

1. Generate your hardware configuration (`nixos-generate-config --root /mnt`) and remove the default `/mnt/etc/nixos/configuration.nix` (keep `hardware-configuration.nix`!).
2. Clone this repository into `/mnt/etc/nixos`.
3. Edit `flake.nix` to set your `userName` and `hostName`.
4. Install NixOS:
   ```bash
   sudo nixos-install --flake path:/mnt/etc/nixos#nixos
   ```
5. Set a password for your user before or after rebooting (`passwd <username>`), then reboot:
   ```bash
   reboot
   ```

### 2. Existing NixOS System

1. Back up your current `/etc/nixos/hardware-configuration.nix` and clone this repository into `/etc/nixos` (restoring `hardware-configuration.nix` inside it).
2. Edit `flake.nix` to set your `userName` and `hostName`.
3. Apply the configuration:
   ```bash
   sudo nixos-rebuild switch --flake path:/etc/nixos#nixos
   ```
4. Reboot the system:
   ```bash
   reboot
   ```

---

## Post-Install & Network Setup

* **User password:** If you haven't set a password during installation, log in as `root` and run:
  ```bash
  passwd ivan-thecat # replace with your userName
  ```
* **Network (Ethernet / Wi-Fi):** Ethernet connects automatically via `NetworkManager`. To connect to Wi-Fi from the terminal, use `nmcli`:
  ```bash
  nmcli device status
  nmcli device wifi list
  nmcli device wifi connect "SSID" password "PASSWORD"
  ```

---

## System Overview

| Parameter | Value |
| :--- | :--- |
| **Desktop / Compositor** | Hyprland (Wayland) |
| **Bootloader** | GRUB2 (with Windows dual-boot support) |
| **Boot Generations Limit** | 2 generations |
| **Default Editor** | Neovim |
| **Dotfiles Management** | Home Manager (symlinked from `/etc/nixos/configs`) |

### Configuration Paths

All application dotfiles live in `/etc/nixos/configs` and are automatically symlinked to `~/.config` via `home.activation.linkDotfiles` in `home.nix`:

| Program | Repository Path |
| :--- | :--- |
| **Hyprland** | `/etc/nixos/configs/hypr` |
| **Neovim** | `/etc/nixos/configs/nvim` |
| **Kitty** | `/etc/nixos/configs/kitty` |
| **Waybar** | `/etc/nixos/configs/waybar` |
| **Quickshell** | `/etc/nixos/configs/quickshell-overview` |

> **Tip:** User packages are managed in `home.nix`, while system services, hardware rules (`udev`), and `nix-ld` are configured in `configuration.nix`.

---

## Shell Aliases

Defined in `configuration.nix` for quick system management:

| Alias | Command / Description |
| :--- | :--- |
| `rebuild` | Rebuild and switch to the new system configuration |
| `update` | Update flake inputs and rebuild the system |
| `build` | Test-build the configuration without switching |
| `clean` | Run Nix garbage collector (`nix-collect-garbage`) |
| `rollback` | Roll back to the previous NixOS generation |
| `nixd` | Navigate to `/etc/nixos` |
| `conf` | Open `/etc/nixos/configuration.nix` in Neovim |
| `home` | Open `/etc/nixos/home.nix` in Neovim |
| `flake` | Open `/etc/nixos/flake.nix` in Neovim |
| `hypr` | Open `/etc/nixos/configs/hypr/hyprland.lua` in Neovim |
| `waybarconf` | Open `/etc/nixos/configs/waybar/config.jsonc` in Neovim |
| `waybarstyle` | Open `/etc/nixos/configs/waybar/style.css` in Neovim |
| `waybar_reload` | Reload Waybar without restarting the session |
| `cls` | Clear the terminal screen |

---

## Hyprland Keybindings

| Hotkey | Action |
| :--- | :--- |
| `Ctrl + Alt + T` | Open new terminal (Kitty) |
| `Super + J` | Swap windows |
| `Super + V` | Toggle floating / windowed mode |
| `Super + Tab` | Open workspace overview menu |
| `Ctrl + Super + Left/Right` | Switch to previous / next workspace |
| `Ctrl + Super + Alt + Left/Right` | Move active window to previous / next workspace |

---

## Roadmap / TODO

- [X] Add quick power profile switching via `powerprofilesctl` in the Waybar battery module.
- [ ] Fix workspace behavior so empty workspaces are automatically removed and shifted.
- [X] Fix CPU/sensor temperature display in Waybar.
- [X] Add peripheral button handling. 
- [ ] Fix peripherial button 'off touchpad'
- [X] Add "charge warning" when battery is low
- [ ] Write app-setting that will be save config in home directory.
