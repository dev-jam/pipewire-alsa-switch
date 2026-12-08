# pipewire-alsa-switch

Scripts and menu entries to stop PipeWire so that ALSA clients use the
sound card directly (for example for exclusive, bit-perfect or low
latency playback and recording), and to switch back.

| Command | What it does |
| --- | --- |
| `switch2alsa` | ALSA only until the next logout or reboot |
| `switch2pipewire` | undo `switch2alsa` |
| `switch2alsa-persistent` | ALSA only, also after logout or reboot |
| `switch2pipewire-persistent` | undo `switch2alsa-persistent` (and `switch2alsa`) |
| `pipewire-restart` | restart PipeWire, WirePlumber and pipewire-pulse |

The modes are per user. `switch2alsa` stops the PipeWire, WirePlumber
and pipewire-pulse services and sockets of the user; the persistent
variant also masks them in `~/.config/systemd/user`. Each desktop entry
runs its command and shows the result with `notify-send`.

In ALSA-only mode the ALSA `default` device is routed to the sound card
instead of PipeWire. `/etc/alsa/conf.d/99z-devjam-alsa-only.conf` does
this only while one of these files exists:

* `$XDG_RUNTIME_DIR/devjam-alsa-only.conf` (written by `switch2alsa`,
  gone after logout or reboot);
* `~/.config/devjam-pipewire-scripts/alsa-only.conf` (written by
  `switch2alsa-persistent`).

## Requirements

* PipeWire with WirePlumber and pipewire-pulse, run as systemd user
  services.
* ALSA with the `conf.d` directory `/etc/alsa/conf.d`.
* `notify-send` (libnotify) for the desktop entries.

## Install

```sh
make install                                  # /usr/local/bin, /usr/local/share/applications, /etc/alsa/conf.d
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

`make check` runs `sh -n` on the scripts.

## Packages

* Debian: `devjam-pipewire-scripts` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-pipewire-scripts>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE).
