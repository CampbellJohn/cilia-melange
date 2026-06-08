# Cilia-Melange

A customized Fluxbox + GTK2 theme based on the original **Cilia** theme by alexsson,
re-colored with the [Melange](https://github.com/savq/melange-nvim) dark palette by savq.

## Color palette (dark variant)

| Role         | Hex       |
|--------------|-----------|
| Background   | `#292522` |
| Foreground   | `#ECE1D7` |
| Surface      | `#34302C` |
| Surface 2    | `#403A36` |
| Muted        | `#867462` |
| Accent       | `#E49B5D` |
| Cyan         | `#7B9695` |
| Blue         | `#7F91B2` |

## Repository layout

```
Fluxbox style/Cilia/        Fluxbox theme (theme.cfg + pixmaps/)
GTK2/Cilia_original/        GTK2 theme (gtk-2.0/gtkrc + PNGs)
Fluxbox configs/            init, keys, menu
Bash/                       Optional: .Xdefaults, .bashrc, .dircolors
compton/                    Optional: compton.conf
install.sh                  Installer script
```

## Installation

### Quick install

```bash
git clone <this-repo> ~/cilia-melange
cd ~/cilia-melange
chmod +x install.sh
./install.sh
```

The installer:
1. Copies the Fluxbox style to `~/.fluxbox/styles/Cilia-Melange/`
2. Copies the GTK2 theme to `~/.themes/Cilia-Melange/gtk-2.0/`
3. Installs Fluxbox configs (`init`, `keys`, `menu`) to `~/.fluxbox/`
   — backs up any existing files with a `.bak` extension first
4. Replaces the hardcoded username `alexsson` with your actual username
5. Installs the compton config to `~/.config/compton.conf`

To also install the Bash/terminal config files:

```bash
./install.sh --with-bash
```

### Manual installation

If you prefer to place files yourself:

| Source file | Destination |
|-------------|-------------|
| `Fluxbox style/Cilia/theme.cfg` | `~/.fluxbox/styles/Cilia-Melange/theme.cfg` |
| `Fluxbox style/Cilia/pixmaps/*.xpm` | `~/.fluxbox/styles/Cilia-Melange/pixmaps/` |
| `GTK2/Cilia_original/gtk-2.0/*` | `~/.themes/Cilia-Melange/gtk-2.0/` |
| `Fluxbox configs/init` | `~/.fluxbox/init` |
| `Fluxbox configs/keys` | `~/.fluxbox/keys` |
| `Fluxbox configs/menu` | `~/.fluxbox/menu` |
| `compton/compton.conf` | `~/.config/compton.conf` |
| `Bash/Xdefaults` | `~/.Xdefaults` |
| `Bash/bashrc` | `~/.bashrc` |
| `Bash/dircolors` | `~/.dircolors` |

After placing the files, open `~/.fluxbox/init` and update any paths that still
contain `/home/alexsson/` to use your own home directory:

```
session.styleFile:    /home/YOUR_USERNAME/.fluxbox/styles/Cilia-Melange
session.styleOverlay: /home/YOUR_USERNAME/.fluxbox/overlay
session.screen0.windowMenu: /home/YOUR_USERNAME/.fluxbox/windowmenu
session.slitlistFile: /home/YOUR_USERNAME/.fluxbox/slitlist
session.appsFile:     /home/YOUR_USERNAME/.fluxbox/apps
```

## Applying the GTK2 theme

After installation use **lxappearance** (installed by default on MX Linux):

1. Open lxappearance
2. Under **Widget** select `Cilia-Melange`
3. Click Apply

Alternatively, add this line to `~/.gtkrc-2.0`:

```
gtk-theme-name="Cilia-Melange"
```

## Applying the Fluxbox style

Restart Fluxbox after installing. The style is applied automatically by `init`.
You can also select it at any time via the right-click desktop menu:

**Fluxbox menu → Styles → Cilia-Melange**

## Compositing (compton/picom)

MX Linux ships with picom (a compton fork). Start it after login:

```bash
picom --config ~/.config/compton.conf &
```

Or add to `~/.fluxbox/startup`:

```bash
picom --config ~/.config/compton.conf &
```

## Dependencies

| Package | Purpose |
|---------|---------|
| `fluxbox` | Window manager |
| `gtk2-engines-murrine` | GTK2 engine for Cilia |
| `lxappearance` | GUI for selecting GTK theme |
| `picom` or `compton` | Compositor (optional) |

Install missing packages on MX Linux / Debian:

```bash
sudo apt install fluxbox gtk2-engines-murrine lxappearance picom
```

## Credits

- **Cilia** original theme by alexsson (CC BY-SA 3.0)
- **Melange** color palette by [savq](https://github.com/savq/melange-nvim)
