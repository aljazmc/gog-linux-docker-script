# gog-linux-docker-script

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ed?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![Image](https://img.shields.io/badge/image-aljazmc%2Fx11--debian-0a7bbb?logo=docker&logoColor=white)](https://hub.docker.com/r/aljazmc/x11-debian)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)

**Play GOG's Linux games in a Docker container.** A single script installs a game
together with its DLCs and starts it with access to your display, graphics card
and sound. The game stays in one folder, and nothing is installed on the host.

![The GOG installer of DEFCON, running in the container](printscreen.png)

## Quick start

```sh
# clone into a folder named after the game
git clone https://github.com/aljazmc/gog-linux-docker-script.git defcon
cd defcon

# add the game's Linux installer from GOG, and those of its DLCs
mv ~/Downloads/gog_defcon_2.0.0.5.sh .

# install and play
./project.sh start
```

The first start opens GOG's installer. **Keep the installation location it
suggests**, so that the game is installed into `GOG Games` in this folder.
Subsequent runs of `./project.sh start` launch the game directly.

> [!IMPORTANT]
> Use one folder per game: clone the repository once for every game.

## Requirements

| Requirement | Notes |
| --- | --- |
| GNU/Linux with Bash | The script exits on other operating systems. |
| [Docker](https://docs.docker.com/engine/install/) with the [Compose plugin](https://docs.docker.com/compose/install/linux/) | Running, and usable without `sudo`. |
| X11, or Wayland with XWayland | `DISPLAY` is set and `~/.Xauthority` exists. |
| A graphics card and a sound card | `/dev/dri` and `/dev/snd` exist. |
| A D-Bus machine ID | `/var/lib/dbus/machine-id` exists. |
| The game's Linux installer | A `.sh` file from your GOG library. |

## Usage

| Command | Description |
| --- | --- |
| `./project.sh start` | Installs the game if `GOG Games` does not exist yet, then starts it. |
| `./project.sh clean` | Removes the container, its image and `docker-compose.yml`. The installers, the installed games in `GOG Games` and saved games are kept. |

## How it works

1. `start` writes `docker-compose.yml` for the image
   [aljazmc/x11-debian](https://hub.docker.com/r/aljazmc/x11-debian), pinned
   by tag and digest. The container runs as your user, with this folder as its
   home directory.
2. If `GOG Games` does not exist, it creates the folder and runs every `.sh`
   file next to `project.sh`: the game's installer and those of its DLCs.
3. It locates the game's `start.sh` and runs it.

`docker-compose.yml` is written only when it does not exist. After updating the
script, run `./project.sh clean` once, so that the next start uses the newly
pinned image.

The container shares your X server, runtime directory and network. It keeps the
host system tidy, but it is not a sandbox for untrusted software.

## Troubleshooting

| Symptom | Solution |
| --- | --- |
| `Compose plugin is not installed. Exiting...` | Install the [Compose plugin](https://docs.docker.com/compose/install/linux/); `docker compose version` must succeed. |
| `No .sh file found. Exiting...` | Move the game's installer into this folder. |
| No window opens | Check that `DISPLAY` is set and `~/.Xauthority` exists. On some systems, run `xhost +local:` first. |
| `start` exits without launching a game | The installation was cancelled or installed the game elsewhere. Delete `GOG Games` and start again. |
| A DLC added later is missing | Installers run only when `GOG Games` does not exist. Back up your saved games, delete the folder and start again. |

## License

The script is released under the [MIT License](LICENSE). The games are subject to
their own licenses.
