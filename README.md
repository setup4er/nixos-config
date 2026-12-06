# NIXOS CONFIGURATION


## Install (CLEAR SYSTEM)
0) After generated **hardware-configuration.nix** you need delete default **mnt/etc/nixos/configuration.nix**.

1) Clone files repository in mount system directory in folder:
```
/mnt/etc/nixos
```
2) Configure file **configuration.nix**.

3) Write command in console:
```bash
sudo nixos-install --flake path:/mnt/etc/nixos#nixos
```
4) Restart a system:
```bash
reboot
``` 
---

## Install

1) Clone files repository in system directory in folder:
```
/etc/nixos
```
2) Configure file **configuration.nix**.

3) Write command in console:
```bash
sudo nixos-rebuild switch --flake path:/etc/nixos#nixos
```
4) Restart a system:
```bash
reboot
``` 

---

## Configuration

| Parameter | Value |
| --- | --- |
| **Graphical interface** | Hyprland |
| **Boot** | GRUB2 |
| **Max gen** | 5 Generations |
| **Default redactor** | NEOVIM |

---

## System aliases
| Alias | Description |
| --- | --- |
| **rebuild** | Fast rebuild configuration |
| **upgrade** | Fast upgrade components of system | 
| **cls** | Fast clear console |
| **conf** | Open configuration file in **neovim** sudo redactor |
