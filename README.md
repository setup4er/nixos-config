# NIXOS CONFIGURATION


## Install
0) After generated hardware-config.lua need delete default /etc/nixos/configuration.lua.

1) Clone repository in system directory in folder:
```
/etc/nixos
```
Should be
2) Write command in console:
```bash
sudo nixos-rebuild --flake /etc/nixos#nixos
```
3) Restart a system:
```bash
reboot
``` 
]

---

## Configuration

| Parameter | Value |
| --- | --- |
| **Graphical interface** | Hyperland |
| **Boot** | GRUB2 |
| **Max gen** | 5 Generations |
| **Default redactor** | NEOVIM |

---

## System aliases
| Alias | Description |
| --- | --- |
| **rebuild** | Fast rebuild configuration (copy configuration.nix from ~/nixos-config) |
| **upgrade** | Fast upgrade components of system | 
| **cls** | Fast clear console |
| **conf** | Open **HOME** configuration file in **neovim** redactor |
