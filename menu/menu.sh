#! /bin/bash

CHOICE=$(
whiptail --title "Operative Systems" --menu "Make your choice" 16 50 9 \
	"1)" "Manage drives."   \
	"2)" "Manage docker containers."  3>&2 2>&1 1>&3	 

case $CHOICE in
	"1)")   
	CHOICE=$(
whiptail --title "Operative Systems" --menu "Make your choice" 16 50 9 \
	"1)" "Manage drives."   \
	"2)" "Manage docker containers."  3>&2 2>&1 1>&3	 

case $CHOICE in
	"1)")   
	;;
	"2)")   
		whiptail --msgbox "Manage docker containers."  10 60 0

	;;
	"2)")   
		whiptail --msgbox "Manage docker containers."  10 60 0

esac
exit