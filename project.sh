#!/bin/bash

## Check if OS is GNU/Linux

if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    echo "Script runs only on GNU/Linux OS. Exiting..."
    exit 1
fi

## Check if Docker compose plugin is installed

if ! docker compose version >/dev/null 2>&1; then
    echo "Compose plugin is not installed. Exiting..."
    exit 1
fi

## Variables

PROJECT_UID=$(id -u)
PROJECT_GID=$(id -g)

clean() {

    ## always in the project, wherever the script is run from: it removes the
    ## files of its folder
    cd "$(dirname "$(realpath "$0")")" || exit 1

    if [[ -f docker-compose.yml ]]; then
        docker compose --progress quiet down -v --rmi all --remove-orphans
    fi
    # only what start writes: docker-compose.yml and the empty .Xauthority
    # Docker makes to mount the real one on; the installers, the installed
    # games in GOG Games and whatever the games write to this folder, their
    # home, as saved games in .config, .local or .cache, stay
    rm -f docker-compose.yml
    if [[ -f .Xauthority && ! -s .Xauthority ]]; then
        rm -f .Xauthority
    fi

}

start() {

## Check for other .sh files than project.sh in the project folder or quit

if find ./* -maxdepth 0 -type f -name "*.sh" ! -name "project.sh" -exec false {} + ; then
    echo "No .sh file found. Exiting..."
    exit 1
fi

if [[ ! -f docker-compose.yml ]]; then
    touch docker-compose.yml
    cat <<EOF> docker-compose.yml
services:
    gogplay:
        image: aljazmc/x11-debian:1.8.12-20261217@sha256:3e11c6e2cde94cebe272f187792f6b80b5ce3cd16066fb8eab9c0c7d7eb6c9fe
        user: $PROJECT_UID:$PROJECT_GID
        working_dir: /home/x11
        volumes:
            - .:/home/x11
            - /home/$USER/.Xauthority:/home/x11/.Xauthority
            - /run/user/$PROJECT_UID:/run/user/1000
            - /tmp/.X11-unix:/tmp/.X11-unix
            - /var/lib/dbus/machine-id:/var/lib/dbus/machine-id
        devices:
            - /dev/dri:/dev/dri
            - /dev/snd:/dev/snd
        environment:
            DISPLAY: $DISPLAY
            HOME: /home/x11
            XDG_RUNTIME_DIR: $XDG_RUNTIME_DIR
        network_mode: host
EOF
fi

## if GOG Games doesn't exist, search for .sh files, make them executable and install them

  if [[ ! -d GOG\ Games ]]; then
    mkdir -p GOG\ Games 
    find ./* -maxdepth 0 -name "*.sh" -exec chmod +x {} +
    find ./* -maxdepth 0 -name "*.sh" ! -name "project.sh" -exec docker compose run --rm gogplay sh -c 'cd /home/x11 && ./"$1"' sh {} \;
  fi

## Find start.sh and run it

  find ./* -name "start.sh" -exec docker compose run --rm gogplay sh -c '"$1"' sh {} \;

}

case "$1" in
    start|clean)
        "$1"
        ;;
    *)
        echo "Usage: ./project.sh {start|clean}"
        exit 1
        ;;
esac
