# 🔧 External & System Configurations (`external/` & `etc/`)

System-wide configurations, package lists, and third-party service setups that live outside `$HOME`.

> **Note:** Because `.chezmoiroot` is set to `home/`, files in `external/` and `etc/` are **not** deployed automatically by `chezmoi apply` and must be copied or installed manually.

---

## 📂 Contents Overview

### `external/`

| File / Directory    | Target Path                                    | Description                                                                                                                |
| :------------------ | :--------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------- |
| **`packages-list`** | —                                              | Curated list of Arch Linux & AUR packages for the Wayland/Sway environment.                                                |
| **`default.conf`**  | `/usr/lib/sddm/sddm.conf.d/default.conf`       | SDDM greeter defaults (`Sugar-Candy` theme, X11 display server, user avatar settings).                                     |
| **`zapret/config`** | `/opt/zapret/config` (or `/etc/zapret/config`) | DPI circumvention settings (`nfqws` TCP/443 `fake,multidisorder`, `iptables` backend, `IFACE_LAN=eno1`, `IFACE_WAN=wlo1`). |

### `etc/`

| File              | Target Path        | Description                                                                                                 |
| :---------------- | :----------------- | :---------------------------------------------------------------------------------------------------------- |
| **`sddm.conf`**   | `/etc/sddm.conf`   | Main SDDM configuration (`Simp1e-Tokyo-Night` cursor theme, session persistence, avatars enabled).          |
| **`pamac.conf`**  | `/etc/pamac.conf`  | Pamac package manager settings (AUR support & updates enabled, 6 parallel downloads, Snap/Flatpak enabled). |
| **`byedpi.conf`** | `/etc/byedpi.conf` | Local SOCKS5 DPI circumvention daemon config (`127.0.0.1:1080` with desync flags).                          |

---

## 🚀 Manual Setup Instructions

### 1. Install Packages

Install all packages listed in `external/packages-list` using `paru` (or `yay`):

```bash
paru -S --needed - < ~/.local/share/chezmoi/external/packages-list
```

### 2. Configure SDDM & User Avatar

Copy the SDDM configs and user face icon into their system directories:

```bash
sudo cp ~/.local/share/chezmoi/etc/sddm.conf /etc/sddm.conf
sudo mkdir -p /usr/lib/sddm/sddm.conf.d /usr/share/sddm/faces
sudo cp ~/.local/share/chezmoi/external/default.conf /usr/lib/sddm/sddm.conf.d/default.conf
```

_(Note: If you use `greetd` + `tuigreet` instead of SDDM on Wayland, you can skip this step.)_

### 3. Configure Pamac (Optional)

```bash
sudo cp ~/.local/share/chezmoi/etc/pamac.conf /etc/pamac.conf
```

### 4. Configure `zapret` / `byedpi`

Review the network interface names (`IFACE_LAN=eno1`, `IFACE_WAN=wlo1`) in `external/zapret/config` before deploying to match your machine (`ip link`):

```bash
# For zapret (zapret-git)
sudo cp ~/.local/share/chezmoi/external/zapret/config /opt/zapret/config
sudo systemctl enable --now zapret

# Or for ByeDPI
sudo cp ~/.local/share/chezmoi/etc/byedpi.conf /etc/byedpi.conf
sudo systemctl enable --now byedpi
```
