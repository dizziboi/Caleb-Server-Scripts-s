#!/bin/bash

cowsay Killing everything

sudo aa-remove-unknown #kills AppArmor
clear

sudo docker kill nginxpm-db-1
sudo docker kill nginxpm-app-1
sudo docker kill navi-navidrome-1
sudo docker kill portainer  