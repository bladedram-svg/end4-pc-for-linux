# end4-pC en Ubuntu 26.04 / end4-pC on Ubuntu 26.04

[Español](#español) · [English](#english)

---

## Español

Instala [end4-pC](https://github.com/pctrade/end4-pC), una interfaz para Hyprland hecha con Quickshell, junto con [illogical-impulse](https://github.com/end-4/dots-hyprland) en Ubuntu.

> **Proyecto no oficial.** El instalador se ha probado con éxito en un solo equipo (Ubuntu 26.04, AMD RX 9070). Las opciones **Reparar** y **Desinstalar** no se han confirmado en un equipo real. Úsalo bajo tu responsabilidad y haz copia de seguridad antes.

### Archivos

| Archivo | Para qué sirve |
|---|---|
| `instalar-end4pc-ubuntu.sh` | Instalador para la terminal |
| `end4pc-gestor_1.0_all.deb` | Aplicación con menú: Instalar, Reparar y Desinstalar |

Usa **uno de los dos**.

### Requisitos

- Ubuntu **26.04**, 64 bits (x86_64)
- Sesión normal de Ubuntu (GNOME), usuario con permisos `sudo` e Internet
- Copia de seguridad de tus archivos y configuraciones

### Qué cambia en tu sistema

- Añade la PPA de terceros `ppa:cppiber/hyprland`
- Instala Hyprland y muchos paquetes (incluidos componentes de KDE)
- Si está instalado `libudis86-0` de Ubuntu, lo quita porque choca con la PPA
- Compila e instala Quickshell
- Descarga matugen, uv, fuentes y temas desde Internet
- Reemplaza configuraciones en `~/.config`
- Configura el teclado en **español**

Lee los scripts antes de ejecutarlos.

### Opción A: instalador de terminal

Descarga el archivo, abre una terminal en su carpeta y ejecuta (**sin `sudo`**):

```bash
bash instalar-end4pc-ubuntu.sh
```

### Opción B: aplicación .deb

```bash
sudo apt install ./end4pc-gestor_1.0_all.deb
```

Después abre **Gestor de end4-pC** en el menú de aplicaciones (o ejecuta `end4pc-gestor`) y elige **Instalar**.

### Durante la instalación

1. Escribe tu contraseña cuando la pida (no se ve al escribir).
2. **Revisa la lista de paquetes.** Si quiere eliminar algo importante, responde que no.
3. Cuando el instalador de illogical-impulse pregunte por la **copia de seguridad**, responde `y`.
4. Espera hasta ver `==> Terminado`.
5. Reinicia. En la pantalla de acceso, pulsa tu usuario, abre el icono de la rueda dentada y elige **Hyprland** (no «uwsm-managed»).

### Atajos de teclado

| Atajo | Acción |
|---|---|
| `Super` | Lanzador y vista general |
| `Super + Enter` o `Ctrl + Alt + T` | Terminal |
| `Super + W` | Navegador |
| `Super + E` | Archivos |
| `Super + Q` | Cerrar ventana |
| `Super + Esc` | Ajustes de end4-pC |
| `Ctrl + Super + T` | Cambiar fondo de pantalla |
| `Super + Shift + S` | Capturar una zona de la pantalla |
| `Super + /` | Ver todos los atajos |
| `Ctrl + Super + R` | Reiniciar la interfaz |
| `Ctrl + Alt + Supr` | Menú de sesión |

### Problemas frecuentes

**Solo aparece el fondo de Hyprland con un aviso de configuración.** La instalación no terminó. En esa sesión básica, `Super + Q` abre una terminal y `Super + M` sale. Vuelve a Ubuntu, ejecuta el instalador y revisa dónde se detiene.

**La interfaz se rompió tras actualizar end4-pC.** No actualices end4-pC desde su repositorio: el instalador usa una versión fija con parches. Abre la aplicación, elige **Reparar** y pulsa `Ctrl + Super + R`.

**Dejó de funcionar tras actualizar Qt.** Vuelve a compilar Quickshell:

```bash
cmake --build ~/src/quickshell/build --clean-first
sudo cmake --install ~/src/quickshell/build
```

**Otro idioma de teclado.** Edita `~/.config/hypr/custom/general.lua` y cambia `kb_layout = "es"`.

### Desinstalar

Entra en la sesión normal de **Ubuntu** (no en Hyprland), abre la aplicación y elige **Desinstalar**. Hay que escribir `SI` para confirmar. Las configuraciones se mueven a `~/end4pc-desinstalado-*`; no se borran. No elimina todos los paquetes instalados.

Si la apariencia de Ubuntu sigue cambiada, ejecuta esto y reinicia la sesión:

```bash
for k in gtk-theme icon-theme cursor-theme cursor-size font-name document-font-name monospace-font-name color-scheme accent-color; do
  gsettings reset org.gnome.desktop.interface "$k"
done
```

---

## English

Installs [end4-pC](https://github.com/pctrade/end4-pC), a Quickshell-based interface for Hyprland, together with [illogical-impulse](https://github.com/end-4/dots-hyprland) on Ubuntu.

> **Unofficial project.** The installer has been tested successfully on a single machine (Ubuntu 26.04, AMD RX 9070). The **Repair** and **Uninstall** options have not been confirmed on a real machine. Use at your own risk and back up first.
>
> Script messages and the app menu are in **Spanish**.

### Files

| File | Purpose |
|---|---|
| `instalar-end4pc-ubuntu.sh` | Terminal installer |
| `end4pc-gestor_1.0_all.deb` | Menu app: Instalar (Install), Reparar (Repair), Desinstalar (Uninstall) |

Use **one of the two**.

### Requirements

- Ubuntu **26.04**, 64-bit (x86_64)
- Regular Ubuntu (GNOME) session, a user with `sudo` rights, and Internet access
- A backup of your files and settings

### What changes on your system

- Adds the third-party PPA `ppa:cppiber/hyprland`
- Installs Hyprland and many packages (including KDE components)
- If Ubuntu's `libudis86-0` is installed, removes it because it conflicts with the PPA
- Builds and installs Quickshell
- Downloads matugen, uv, fonts and themes from the Internet
- Replaces settings in `~/.config`
- Sets the keyboard layout to **Spanish** (see below)

Read the scripts before running them.

### Option A: terminal installer

Download the file. If your keyboard is not Spanish, change the layout first (this example sets US):

```bash
sed -i 's/kb_layout = "es"/kb_layout = "us"/' instalar-end4pc-ubuntu.sh
```

Then run it (**without `sudo`**):

```bash
bash instalar-end4pc-ubuntu.sh
```

### Option B: .deb app

```bash
sudo apt install ./end4pc-gestor_1.0_all.deb
```

Open **Gestor de end4-pC** from the applications menu (or run `end4pc-gestor`) and choose **Instalar**. If your keyboard is not Spanish, edit the layout after installing (see Troubleshooting).

### During installation

1. Type your password when asked (nothing shows while typing).
2. **Review the package list.** If it wants to remove something important, answer no.
3. When the illogical-impulse installer asks about a **backup**, answer `y`.
4. Wait until you see `==> Terminado` (finished).
5. Reboot. On the login screen, click your user, open the gear icon and choose **Hyprland** (not "uwsm-managed").

### Keyboard shortcuts

| Shortcut | Action |
|---|---|
| `Super` | Launcher and overview |
| `Super + Enter` or `Ctrl + Alt + T` | Terminal |
| `Super + W` | Web browser |
| `Super + E` | Files |
| `Super + Q` | Close window |
| `Super + Esc` | end4-pC settings |
| `Ctrl + Super + T` | Change wallpaper |
| `Super + Shift + S` | Screenshot of a region |
| `Super + /` | Show all shortcuts |
| `Ctrl + Super + R` | Restart the interface |
| `Ctrl + Alt + Delete` | Session menu |

### Troubleshooting

**You only get the default Hyprland screen with a configuration warning.** The installation did not finish. In that basic session, `Super + Q` opens a terminal and `Super + M` exits. Go back to Ubuntu, run the installer and check where it stops.

**The interface broke after updating end4-pC.** Do not update end4-pC from its repository: the installer uses a pinned, patched version. Open the app, choose **Reparar** and press `Ctrl + Super + R`.

**It stopped working after a Qt update.** Rebuild Quickshell:

```bash
cmake --build ~/src/quickshell/build --clean-first
sudo cmake --install ~/src/quickshell/build
```

**Different keyboard layout.** Edit `~/.config/hypr/custom/general.lua` and change `kb_layout = "es"`.

### Uninstall

Log into the regular **Ubuntu** session (not Hyprland), open the app and choose **Desinstalar**. Type `SI` (uppercase) to confirm. At later yes/no prompts, type `s` for yes. Your settings are moved to `~/end4pc-desinstalado-*`, not deleted. Not every installed package is removed.

If Ubuntu still looks different, run this and log out:

```bash
for k in gtk-theme icon-theme cursor-theme cursor-size font-name document-font-name monospace-font-name color-scheme accent-color; do
  gsettings reset org.gnome.desktop.interface "$k"
done
```

---

## Créditos / Credits

- [end4-pC](https://github.com/pctrade/end4-pC) — pctrade
- [illogical-impulse](https://github.com/end-4/dots-hyprland) — end-4
- [VHyprland-End4-pC](https://github.com/Villaneuvo/VHyprland-End4-pC) — Villaneuvo (base del instalador / installer base)
- [Quickshell](https://git.outfoxxed.me/quickshell/quickshell)
- PPA `cppiber/hyprland`
