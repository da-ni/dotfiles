# Omarchy Dotfiles

Personal, update-friendly configuration for Omarchy 4 using GNU Stow.

Omarchy owns the desktop defaults. This repository keeps only personal overrides, launchers and utilities.

## Managed configuration

| Package | Target |
|---|---|
| `bash` | `~/.bashrc` (Omarchy's rc plus personal aliases and exports) |
| `hypr` | `~/.config/hypr/{bindings,input,looknfeel,monitors,autostart}.lua`, `hyprsunset.conf` |
| `starship` | `~/.config/starship.toml` (shows the hostname over SSH) |
| `omarchy` | `~/.config/omarchy/extensions/omarchy-menu.jsonc` (menu tweaks; omaforge writes its own block) |
| `applications` | Launchers and web apps (Atrium, Netflix, Oryx, typ.ing, Syncthing, Tailscale, MuseScore) and their icons |
| `scripts` | `~/.local/bin/omarchy-work-vpn` |
| `work-vpn-shell` | `~/.config/omarchy/plugins/dn.work-vpn` (copied, not stowed) |
| `ssh` *(git-ignored)* | `~/.ssh/config`. Machine-private, because this repository is public. It's stowed only when the folder exists |

The Omarchy shell and bar layout (`shell.json`), the terminals, themes and the stock `hyprland.lua` stay package-managed.

## Usage

```bash
./bootstrap.sh --install   # back up conflicting targets, then stow everything
./bootstrap.sh --apply     # restow after editing
./bootstrap.sh --doctor    # check links, Hyprland, Work VPN and launchers
./bootstrap.sh --dry-run | --check | --uninstall
```

After Hyprland changes: `hyprctl reload && hyprctl configerrors`.

## New machine

1. Install Omarchy, then the extra packages: `yay -S --needed $(sed 's/#.*//' packages.txt)`
2. Clone this repository to `~/Repositories/dotfiles`. If you have one, copy in the private `ssh/` package, then run `./bootstrap.sh --install`.
3. Install the system files (they aren't managed by Stow):

   ```bash
   sudo install -Dm755 system/usr/local/libexec/omarchy-work-vpn-privileged /usr/local/libexec/omarchy-work-vpn-privileged
   sudo install -Dm440 system/etc/sudoers.d/omarchy-work-vpn /etc/sudoers.d/omarchy-work-vpn
   for f in system/etc/{udev/rules.d,modules-load.d,modprobe.d,sysctl.d}/*; do sudo install -Dm644 "$f" "/${f#system/}"; done
   ```

   | File | Why |
   |---|---|
   | `udev/rules.d/62-shure-mv7plus.rules` | Lets the desktop session control the Shure MV7+ DSP |
   | `modules-load.d/ntsync.conf` | Faster Wine/Proton synchronisation |
   | `modules-load.d/xpadneo.conf` | Xbox controller over Bluetooth |
   | `modprobe.d/hid_apple.conf` | F-keys first on Apple-layout keyboards |
   | `sysctl.d/99-tcp-mtu-probing.conf` | TCP MTU probing |

4. Work VPN: restore `~/.config/work-vpn/config` and the keyring password (or run `omarchy-work-vpn setup`). Put the widget on the bar with `omarchy plugin enable dn.work-vpn --section right --before omarchy.network`.
5. Run `./bootstrap.sh --doctor`.
6. Other tools: `mise use -g node@26`, `nix profile install nixpkgs#serpl`.

## Work VPN

`~/.local/bin/omarchy-work-vpn` is the controller, and `dn.work-vpn` is its bar widget. Connecting goes through the graphical Polkit prompt. Disconnecting is the only privileged action that needs no password. The configuration (`~/.config/work-vpn/config`, mode 600) and the keyring password stay outside this repository.

```bash
omarchy-work-vpn setup
$EDITOR ~/.config/work-vpn/config
```

## Dictation

The Menu key toggles `omarchy-dictation`, which follows Omarchy's default backend (Superwhisper). Omarchy's hold-Right-Alt push-to-talk is unbound.
