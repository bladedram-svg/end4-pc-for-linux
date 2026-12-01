#!/usr/bin/env bash
# Hyprland + illogical-impulse + end4-pC en Ubuntu 26.04 (x86_64).
# Basado en el instalador de la comunidad github.com/Villaneuvo/VHyprland-End4-pC,
# sin sus ajustes personales (tema, monitores, apps, portatil Intel/NVIDIA).
# Ejecutar como usuario normal desde la sesion GNOME:  bash instalar-end4pc-ubuntu.sh
set -euo pipefail

DOTS="$HOME/dots-hyprland"
E4="$HOME/.config/quickshell/end4-pC"
SRC="$HOME/src"
DOTS_REF=2f2a376fdb2ad738bf55f693dd0b474b64bb0ab8   # versiones que ese instalador
E4_REF=96b45aaf6ca5a439812f60e508775a0a1e954b63     # declara probadas en 26.04

paso() { printf '\n\033[1;35m==> %s\033[0m\n' "$*"; }
fin()  { printf '\033[1;31mxx %s\033[0m\n' "$*"; exit 1; }

[ "$(id -u)" -ne 0 ] || fin "No lo ejecutes con sudo."
. /etc/os-release
[ "$VERSION_ID" = "26.04" ] && [ "$(uname -m)" = x86_64 ] || fin "Solo Ubuntu 26.04 x86_64."

paso "1/7 PPA con Hyprland reciente (de terceros, no oficial de Ubuntu)"
sudo apt-get update
sudo apt-get install -y software-properties-common
sudo add-apt-repository -y ppa:cppiber/hyprland
sudo apt-get update
ver=$(apt-cache policy hyprland | awk '/Candidat/{print $2}')
dpkg --compare-versions "$ver" ge 0.55 || fin "Candidato de Hyprland: $ver (se necesita 0.55 o superior)."

paso "2/7 Paquetes. REVISA la lista antes de aceptar: si quiere ELIMINAR algo importante, di que no"
paquetes=(
  hyprland hypridle hyprlock hyprpicker hyprsunset hyprshutdown xdg-desktop-portal-hyprland xwayland
  cava pavucontrol-qt wireplumber pipewire-pulse playerctl libdbusmenu-gtk3-4 easyeffects
  geoclue-2-demo brightnessctl ddcutil bc cliphist curl wget ripgrep jq xdg-user-dirs rsync git unzip
  breeze breeze-icon-theme eza fish kitty foot starship fontconfig fonts-space-grotesk fonts-noto-color-emoji bibata-cursor-theme
  wl-clipboard bluez bluedevil gnome-keyring network-manager plasma-nm polkit-kde-agent-1 dolphin systemsettings kde-cli-tools libkf6config-bin
  xdg-desktop-portal xdg-desktop-portal-kde xdg-desktop-portal-gtk plasma-integration
  slurp grim swappy tesseract-ocr tesseract-ocr-eng tesseract-ocr-spa wf-recorder upower wtype ydotool fuzzel imagemagick translate-shell wlogout qalc
  libglib2.0-bin libnotify-bin ffmpeg zenity pulseaudio-utils gnome-system-monitor
  qt6-wayland qt6-svg-plugins kimageformat6-plugins qt6-image-formats-plugins qt6-translations-l10n
  qml6-module-qtquick qml6-module-qtquick-controls qml6-module-qtquick-layouts qml6-module-qtquick-shapes
  qml6-module-qtquick-effects qml6-module-qtquick-window qml6-module-qtquick-templates qml6-module-qtqml
  qml6-module-qtqml-models qml6-module-qtqml-workerscript qml6-module-qtcore qml6-module-qt-labs-folderlistmodel
  qml6-module-qt-labs-synchronizer qml6-module-qt5compat-graphicaleffects qml6-module-qtmultimedia
  qml6-module-qtpositioning qml6-module-qtsensors qml6-module-qtquick-timeline qml6-module-qtquick-virtualkeyboard
  qt6-virtualkeyboard-plugin qml6-module-org-kde-kirigami qml6-module-org-kde-syntaxhighlighting kdialog
  build-essential cmake ninja-build pkg-config spirv-tools libcli11-dev
  qt6-base-dev qt6-base-private-dev qt6-declarative-dev qt6-declarative-private-dev qt6-shadertools-dev qt6-wayland-dev
  libdrm-dev libgbm-dev libvulkan-dev libwayland-dev libwayland-bin wayland-protocols
  libpipewire-0.3-dev libxcb1-dev libpam0g-dev libpolkit-agent-1-dev libglib2.0-dev libjemalloc-dev
  clang python3-dev python3-venv libcairo2-dev libdbus-1-dev libgirepository-2.0-dev gobject-introspection
  libgtk-4-dev libadwaita-1-dev libsoup-3.0-dev libportal-gtk4-dev
)
# El libudis86 de la PPA choca con el de Ubuntu (solo esta si ya instalaste el Hyprland de Ubuntu)
if dpkg -s libudis86-0 >/dev/null 2>&1; then
  sudo dpkg -r libudis86-0 || fin "No pude quitar libudis86-0; copia el error."
fi
sudo apt-get install "${paquetes[@]}"

paso "3/7 Compilar Quickshell (version fijada por illogical-impulse)"
[ -d "$DOTS/.git" ] || git clone https://github.com/end-4/dots-hyprland.git "$DOTS"
git -C "$DOTS" checkout -q "$DOTS_REF"
git -C "$DOTS" submodule update --init --recursive
qs_ref=$(grep -oP "^_commit='\K[0-9a-f]+" "$DOTS/sdata/dist-arch/illogical-impulse-quickshell-git/PKGBUILD")
if ! { command -v qs >/dev/null && qs --version | grep -q "$qs_ref"; }; then
  mkdir -p "$SRC"
  [ -d "$SRC/quickshell/.git" ] || git clone https://git.outfoxxed.me/quickshell/quickshell.git "$SRC/quickshell"
  git -C "$SRC/quickshell" checkout -q "$qs_ref"
  cmake -S "$SRC/quickshell" -B "$SRC/quickshell/build" -GNinja \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=/usr \
    -DINSTALL_QML_PREFIX=lib/x86_64-linux-gnu/qt6/qml -DCRASH_HANDLER=OFF \
    -DDISTRIBUTOR="Ubuntu (manual build)"
  cmake --build "$SRC/quickshell/build"
  sudo cmake --install "$SRC/quickshell/build"
fi

paso "4/7 uv, matugen, fuentes y temas"
export PATH="$HOME/.local/bin:$PATH"
command -v uv >/dev/null || curl -fLsS https://astral.sh/uv/install.sh | sh
command -v matugen >/dev/null ||
  curl -fL https://github.com/InioX/matugen/releases/download/v4.2.0/matugen-4.2.0-x86_64.tar.gz |
  sudo tar -xz -C /usr/local/bin matugen
f="$HOME/.local/share/fonts/ii-extra"
mkdir -p "$f"
g=https://github.com/google
bajar() { [ -s "$f/$1" ] || { curl -fL -o "$f/$1.tmp" "$2" && mv "$f/$1.tmp" "$f/$1"; }; }
bajar MaterialSymbolsRounded.ttf  "$g/material-design-icons/raw/master/variablefont/MaterialSymbolsRounded%5BFILL,GRAD,opsz,wght%5D.ttf"
bajar MaterialSymbolsOutlined.ttf "$g/material-design-icons/raw/master/variablefont/MaterialSymbolsOutlined%5BFILL,GRAD,opsz,wght%5D.ttf"
bajar Rubik.ttf     "$g/fonts/raw/main/ofl/rubik/Rubik%5Bwght%5D.ttf"
bajar ReadexPro.ttf "$g/fonts/raw/main/ofl/readexpro/ReadexPro%5BHEXP,wght%5D.ttf"
ls "$f"/JetBrainsMono*.ttf >/dev/null 2>&1 ||
  curl -fL https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.tar.xz |
  tar -xJ -C "$f" --wildcards '*.ttf'
fc-cache -f
if [ ! -d "$HOME/.local/share/themes/adw-gtk3" ]; then
  mkdir -p "$HOME/.local/share/themes"
  curl -fL https://github.com/lassekongo83/adw-gtk3/releases/download/v6.5/adw-gtk3v6.5.tar.xz |
    tar -xJ -C "$HOME/.local/share/themes"
fi
if ! dpkg -s darkly >/dev/null 2>&1; then
  curl -fL -o /tmp/darkly.deb https://github.com/Bali10050/Darkly/releases/download/v0.5.41/darkly-0.5.41_kubuntu-26.04_amd64.deb
  sudo apt-get install -y /tmp/darkly.deb
fi

paso "5/7 illogical-impulse. Responde 'y' cuando pregunte por la COPIA DE SEGURIDAD"
# Su instalador no soporta Ubuntu: se le indica 'arch' y se omiten las dependencias (ya puestas con apt)
printf 'ID=arch\n' > "$DOTS/os-release"
(cd "$DOTS" && ./setup install --skip-alldeps)
# Arreglos para Qt 6.10 y Hyprland 0.57
sed -i '/^import QtQuick.Controls.FluentWinUI3$/d' "$HOME/.config/quickshell/ii/modules/waffle/looks/WTextField.qml"
sed -i 's/render_power = 10,/render_power = 4,/' "$HOME/.config/hypr/hyprland/general.lua"

paso "6/7 end4-pC"
[ -d "$E4/.git" ] || git clone https://github.com/pctrade/end4-pC.git "$E4"
git -C "$E4" checkout -q "$E4_REF" ||
  fin "end4-pC tiene cambios locales; borra $E4 y vuelve a ejecutar."
# Qt 6.10 rechaza una variable llamada 'double'
sed -i -E 's/\bvar double\b/var dbl/; s/\) double = (true|false)/) dbl = \1/g; s/if \(double\)/if (dbl)/' \
  "$E4/modules/ii/background/widgets/images/ImageCardWidget.qml"
# Cerrar sesion limpiamente
sed -i 's#Quickshell.execDetached(\["pkill", "-i", "Hyprland"\]);#Quickshell.execDetached(["hyprshutdown"]);#' \
  "$E4/modules/common/functions/Session.qml"

paso "7/7 Ajustes de usuario"
c="$HOME/.config/hypr/custom"
anadir() { grep -qF -- "$2" "$c/$1" 2>/dev/null || printf '\n%s\n' "$2" >> "$c/$1"; }
anadir variables.lua 'hl.env("qsConfig", "end4-pC")'
anadir general.lua   'hl.config({ input = { kb_layout = "es" } })'
anadir keybinds.lua  'hl.bind("SUPER + escape", hl.dsp.global("quickshell:settingsToggle"), {description = "Toggle settings"})'

paso "Terminado"
echo "Reinicia y en la pantalla de acceso elige 'Hyprland' (NO 'uwsm-managed')."
