#!/bin/bash

cowsay Killing navidrome

sudo aa-remove-unknown #kills AppArmor
clear

sudo docker kill navi-navidrome-1
