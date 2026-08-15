#!/bin/bash
cowsay Ejecting samba drive
service smb stop
clear
sudo umount /dev/sdb1 #mounts main samba drive
