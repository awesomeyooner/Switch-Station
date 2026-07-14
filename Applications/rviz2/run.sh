#!/bin/bash

NAME=ros2
TAG=jazzy

CONFIG_NAME="default.rviz"
CONFIG_PATH="/home/ubuntu/Documents"

docker run \
    -it \
    --rm \
    --hostname container \
    --name rviz2_container \
    --user $(id -u):$(id -g) \
    -e TERM=xterm-256color \
    --volume "$(pwd)/Documents":/home/ubuntu/Documents \
    --net=host \
    --env DISPLAY=$DISPLAY \
    --env QT_X11_NO_MITSHM=1 \
    --env LIBGL_ALWAYS_INDIRECT=0 \
    --volume /tmp/.X11-unix:/tmp/.X11-unix \
    ${NAME}:${TAG} \
    rviz2 -d ${CONFIG_PATH}/${CONFIG_NAME}

