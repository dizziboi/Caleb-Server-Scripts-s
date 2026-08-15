#!/bin/bash

cowsay starting navidrome

sudo lsof -t -i tcp:4533 -s tcp:listen | sudo xargs kill #kills whatever the fuck is running on that port

sudo mount /dev/sdb2 /mnt/music/ #mounts main navidrome drive

sudo docker start navi-navidrome-1
