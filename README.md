# System Config / Workflow
---------------------------------------------------------------------------------------
> This is my workflow for my setup for daily using KDE Plasma for my linux system for NixOS that I have been using for 3 years now
---------------------------------------------------------------------------------------
## Following the Unstable branch in nix 
* You will first need to define it in your `configuration.nix` file to follow it and you can do this by running this.

```bash
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixpkgs-unstable
sudo nix-channel --update
```

* to update and follow the unstable package. 
-------------------------------------------------------------------------------------

## Following the Stable Branch
```bash
sudo nix-channel --add https://channels.nixos.org/nixos-<version> nixos
```
--------------------------------------------------------------

## Setup Script for system


```bash
chmod +x setup.sh
./setup.sh
```
