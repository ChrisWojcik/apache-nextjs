#!/bin/bash

source ./local-dev/scripts/shared.sh

# docker compose for local dev
function docker_start {
  docker compose \
    -p apache-nextjs \
    -f ./local-dev/docker-compose.dev.yml \
    up --build --force-recreate -d
}

function docker_stop {
  docker compose \
    -p apache-nextjs \
    -f ./local-dev/docker-compose.dev.yml \
    stop
}

function docker_destroy {
  docker compose \
    -p apache-nextjs \
    -f ./local-dev/docker-compose.dev.yml \
    down -v
}

function docker_restart {
  docker compose \
    -p apache-nextjs \
    -f ./local-dev/docker-compose.dev.yml \
    restart
}

function docker_interactive_terminal {
  docker compose \
    -p apache-nextjs \
    -f ./local-dev/docker-compose.dev.yml \
    exec web /bin/bash
}

case $1 in
  "start")
    docker_start
    ;;
  "stop")
    docker_stop
    ;;
  "destroy")
    docker_destroy
    ;;
  "restart")
    docker_restart
    ;;
  "it")
    docker_interactive_terminal
    ;;
  "help")
    print_info "available commands: start, stop, destroy, it"
    ;;
  *)
    print_error "command not recognized"
    ;;
esac