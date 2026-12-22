# NIXOS CONFIGURATION


### WARNING!!! Before install check install pgks in `home.nix` and remove useless packages like a Minecraft.

## Install (CLEAR SYSTEM)
0) After generated `hardware-configuration.nix` you need delete default `mnt/etc/nixos/configuration.nix`.

1) Clone files repository in mount system directory in folder:
```
/mnt/etc/nixos
```
2) Configure file `flake.nix` to set user/host name.

3) Write command in console:
```bash
sudo nixos-install --flake path:/mnt/etc/nixos#nixos
```
4) Restart a system:
```bash
reboot
``` 
---

## Install (INSTALLED SYSTEM)

1) Clone files repository in system directory in folder:
```
/etc/nixos
```
2) Configure file `flake.nix` to set user/host name.

3) Write command in console:
```bash
sudo nixos-rebuild switch --flake path:/etc/nixos#nixos
```
4) Restart a system:
```bash
reboot
``` 

---

## Finally install

1) Set password your user with `passwd`.
2) Use comfortable !:)
---

---

## Internet connection !!!

You can connect via ethernet cabel or via Wi-Fi adapter. Ethernet cabel settings automatically. You can use Wi-Fi adapter via `nmcli`.

Example:
1) Check NM and interfaces:
```
sudo systemctl status NetworkManager
nmcli device status
nmcli general status
```
2) Connect to Wi-Fi:    
```
nmcli device wifi list
nmcli device wifi connect "SSID" password "PASSWORD"
```
---

## Configuration

| Parameter | Value |
| --- | --- |
| **Graphical interface** | Hyprland |
| **Boot** | GRUB2 |
| **Max gen** | 2 Generations |
| **Default redactor** | NEOVIM |

- In system using **Home Manager**. All configs located in `/etc/nixos/configs`.

- Home Manager config located in `/etc/nixos/home.nix`. It setting for connect Home Manager and transfer some config folders in home directory via symlinks.

### Config system:
| Program | Place config |
| --- | --- |
| **Hyprland** | `/etc/nixos/configs/hypr` |
| **NeoVim** | `/etc/nixos/configs/nvim` |
| **Kitty** | `/etc/nixos/configs/kitty` |
| **Quickshell** | `/etc/nixos/configs/quickshell-overview` |
---
On every config file should be create symlink in `home.nix` (like hypr or nvim).

---

## System aliases

System aliases locating in `configuration.nix`. They are need for shortcut some commands.

| Alias | Description |
| --- | --- |
| **rebuild** | Rebuild and switch to the new system configuration |
| **updade** | Update flake inputs and rebuild the system |
| **build** | Test build the system configuration without switching |
| **cls** | Fast clear console |
| **flake** | Open `flake.nix` via **neovim** with sudo |
| **conf** | Open `configuration.nix` file via **neovim** with sudo |
| **home** | Open `home.nix` file via **neovim** with sudo |
| **clean** | Clean system with garbage collector |
| **nixd** | Open conf repository dir kind `/etc/nixos`|
| **waybar_reload** | Refresh and update settings of waybar from config file: `/etc/nixos/configs/waybar` |
| **waybarconf** | Open `waybar/conig.jsonc` via **neovim** |
| **waybarstyle** | Open `waybar/style.css` via **neovim** |
---


## Install programs

We can install program in `home.nix`.

---

## Hyprland

### Hotkeys
|Hotkey | Description |
| --- | --- |
| `Super + J` | Swap windows |
| `Super + V` | Make window in 'windowed mode' |
| `Ctrl + Alt + T` | Create new terminal |
| `Ctrl + Super + Left/Right` | Swap/create workspace |
| `Ctrl + Super + Alt + Left/Right` | Swap/create workspace with swap focus window |
| `Super + Tab` | Open workspace menu |
---

## Goals

- [ ] Make fast change powermod via `powerprofilesctl` in batteru Waybar.
- [ ] Fix workspace. Empty workspaces must be removed and moved.
- [ ] Fix temperature in Waybar.
