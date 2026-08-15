#!/bin/bash

cowsay Starting everything

sudo mount /dev/sdb2 /mnt/music/ #mounts main navidrome drive

sudo docker start nginxpm-db-1
sudo docker start nginxpm-app-1
sudo docker start navi-navidrome-1
sudo docker start portainer  