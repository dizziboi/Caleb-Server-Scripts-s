#!/bin/bash
cowsay Ejecting all drives
service smb stop
clear
sudo umount /dev/sdb1  #mounts main samba drive
sudo umount /dev/sdb2  #mounts main navidrome drive
