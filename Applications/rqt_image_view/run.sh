#!/bin/bash

NAME=ros2
TAG=jazzy

docker run \
    -it \
    --rm \
    --hostname container \
    --name rqt_image_view_container \
    --user $(id -u):$(id -g) \
    -e TERM=xterm-256color \
    --volume "$(pwd)/Documents":/home/ubuntu/Documents \
    --net=host \
    --env DISPLAY=$DISPLAY \
    --env QT_X11_NO_MITSHM=1 \
    --env LIBGL_ALWAYS_INDIRECT=0 \
    --volume /tmp/.X11-unix:/tmp/.X11-unix \
    ${NAME}:${TAG} \
    ros2 run rqt_image_view rqt_image_view

