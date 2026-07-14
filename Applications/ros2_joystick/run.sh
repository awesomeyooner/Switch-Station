#!/bin/bash

NAME=polarone
TAG=joystick

docker run \
    --init \
    -it \
    --rm \
    --hostname container \
    --name joystick_container \
    --user $(id -u):$(id -g) \
    --volume "/home/aaron/Documents/Docker-Workspaces/Joystick-Workspace/Documents":/home/ubuntu/Documents \
    --net=host \
    -e TERM=xterm-256color \
    --env DISPLAY=$DISPLAY \
    -v /dev/input:/dev/input \
    --device-cgroup-rule='c 13:* rmw' \
    ${NAME}:${TAG} 
