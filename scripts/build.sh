#!/bin/bash

IMAGE_NAME="pixhawkros2-sitl:humble"
echo "[BUILD] Building docker image: $IMAGE_NAME"
docker build -t $IMAGE_NAME -f docker/Dockerfile .
echo "[BUILD] Success"
