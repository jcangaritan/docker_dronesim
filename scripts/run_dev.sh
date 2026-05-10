#!/bin/bash

IMAGE_NAME="pixhawkros2-sitl:humble"
CONTAINER_NAME="px4ros_dev"

docker run -it --rm \
	--name $CONTAINER_NAME \
	--net=host \
	--ipc=host \
	--privileged \
	--runtime nvidia \
	--gpus all \
	--env="DISPLAY=$DISPLAY" \
	--env="QT_X11_NO_MITSHM=1" \
	--env="NVIDIA_VISIBLE_DEVICES=all" \
	--volume="/tmp/.x11-unix:/tmp/.x11-unix:rw" \
	--volume="$HOME/workspaces/PX4-Autopilot:/root/PX4-Autopilot" \
	$IMAGE_NAME \
	/bin/bash
