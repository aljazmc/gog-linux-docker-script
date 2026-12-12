# gog-linux-docker-script

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Docker Compose](https://img.shields.io/badge/Docker-Compose-2496ed?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![Image](https://img.shields.io/badge/image-aljazmc%2Fx11--debian-0a7bbb?logo=docker&logoColor=white)](https://hub.docker.com/r/aljazmc/x11-debian)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)

**Play GOG's Linux games in a Docker container.** One script installs the game
with its DLCs and starts it with your display, graphics card and sound. The game
stays in one folder, and nothing is installed on your system.

![The GOG installer of DEFCON, running in the container](printscreen.png)

## Quick start

```sh
# clone into a folder named after the game
git clone https://github.com/aljazmc/gog-linux-docker-script.git defcon
cd defcon

# add the Linux installer from GOG, and those of the DLCs
mv ~/Downloads/gog_defcon_2.0.0.5.sh .

# install and play
./project.sh start
```

The first start opens GOG's installer. **Keep the install location it suggests**,
so the game lands in `GOG Games` in this folder. From then on,
`./project.sh start` goes straight to the game.

> [!IMPORTANT]
> One folder, one game. Clone the repository once for every game.

## Requirements

| You need | Notes |
| --- | --- |
| GNU/Linux with bash | The script stops on other systems. |
| [Docker](https://docs.docker.com/engine/install/) with the [Compose plugin](https://docs.docker.com/compose/install/linux/) | Running, and usable without `sudo`. |
| X11, or Wayland with XWayland | `DISPLAY` is set and `~/.Xauthority` exists. |
| A graphics card and sound | `/dev/dri` and `/dev/snd` exist. |
| The game's Linux installer | A `.sh` file from your GOG library. |

## Usage

| Command | What it does |
| --- | --- |
| `./project.sh start` | installs the game if there is no `GOG Games` folder yet, then starts it |
| `./project.sh clean` | removes the container, its image, the game and all other files, except the installers |

> [!CAUTION]
> `clean` deletes everything in the folder but the files of this repository and
> the `.sh` files, **including saved games** kept there. Back them up first.

## How it works

1. `start` writes `docker-compose.yml` for the image
   [aljazmc/x11-debian](https://hub.docker.com/r/aljazmc/x11-debian). The
   container runs as your user, with this folder as its home.
2. Without a `GOG Games` folder, it runs every `.sh` file next to `project.sh`:
   the game's installer and those of the DLCs.
3. It finds the game's `start.sh` and runs it.

The container shares your X server, runtime directory and network. It keeps your
system tidy, but it is not a sandbox for software you don't trust.

## Troubleshooting

| What you see | What to do |
| --- | --- |
| `Compose plugin is not installed. Exiting...` | Install the [Compose plugin](https://docs.docker.com/compose/install/linux/); `docker compose version` must work. |
| `No .sh file found. Exiting...` | Move the game's installer into this folder. |
| No window opens | Check that `DISPLAY` is set and `~/.Xauthority` exists. On some systems, run `xhost +local:` first. |
| `start` ends without a game | The installation was cancelled or went elsewhere. Delete `GOG Games` and start again. |
| A DLC you added later is missing | Installers run only without a `GOG Games` folder. Back up your saves, delete it and start again. |

## License

The script is under the [MIT License](LICENSE). The games have licenses of their
own.
