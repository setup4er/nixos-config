# NIXOS CONFIGURATION


## Install

1) Clone in home directory in folder:
```
~/nixos-config
```
2) Write command in console:
```bash
rebuild
```
3) Restart a system:
```bash
reboot
``` 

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
