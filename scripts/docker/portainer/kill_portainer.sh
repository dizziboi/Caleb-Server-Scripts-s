#!/bin/bash

cowsay Killing portainer

sudo aa-remove-unknown #kills AppArmor
clear

sudo docker kill portainer 
