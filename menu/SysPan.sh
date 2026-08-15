#!/bin/bash

HEIGHT=15
WIDTH=40
CHOICE_HEIGHT=4
BACKTITLE="Sharon Apple System Panel" 
TIME=$(date '+%R %a %D');
TITLE="Control Panel"
MENU="Choose what to do"

OPTIONS=(1 "Manage System"
	2 "Manage Docker Containers")

CHOICE=$(dialog --clear \
	--backtitle "$BACKTITLE   $TIME" \
	--title "$TITLE" \
	--menu "$MENU" \
	$HEIGHT $WIDTH $CHOICE_HEIGHT \
	"${OPTIONS[@]}" \
	2>&1 >/dev/tty)
clear
case $CHOICE in

1)
	OPTIONS=(1 "Manage Drives"
		2 "Update Files" 3 "Empty Buffer Cache")

	CHOICE=$(dialog --clear \
		--backtitle "$BACKTITLE" \
		--title "System" \
		--menu "$MENU" \
		$HEIGHT $WIDTH $CHOICE_HEIGHT \
		"${OPTIONS[@]}" \
		2>&1 >/dev/tty)
	clear
	case $CHOICE in
	
	1)
		OPTIONS=(1 "Mount Drives"
			2 "Eject Drives" )

		CHOICE=$(dialog --clear \
			--backtitle "$BACKTITLE" \
			--title "Mount Drives" \
			--menu "$MENU" \
			$HEIGHT $WIDTH $CHOICE_HEIGHT \
			"${OPTIONS[@]}" \
			2>&1 >/dev/tty)
		clear
		case $CHOICE in
		1)
			OPTIONS=(1 "Mount All"
			2 "Mount Navidrome" 3 "Mount Samba")

		CHOICE=$(dialog --clear \
			--backtitle "$BACKTITLE" \
			--title "Mount Drives" \
			--menu "$MENU" \
			$HEIGHT $WIDTH $CHOICE_HEIGHT \
			"${OPTIONS[@]}" \
			2>&1 >/dev/tty)
		clear
		case $CHOICE in
		1)
			'/home/caleb_b/scripts/drives/mount_all.sh'
			;;
		2)
			'/home/caleb_b/scripts/drives/mount_navidrome.sh'
			;;
		3)
			'/home/caleb_b/scripts/drives/mount_Samba.sh'
			;;
		esac
		;;
		2)
			OPTIONS=(1 "Eject All"
			2 "Eject Navidrome" 3 "Eject Samba")

		CHOICE=$(dialog --clear \
			--backtitle "$BACKTITLE" \
			--title "Eject Drives" \
			--menu "$MENU" \
			$HEIGHT $WIDTH $CHOICE_HEIGHT \
			"${OPTIONS[@]}" \
			2>&1 >/dev/tty)
		clear
		case $CHOICE in
		1)
			'/home/caleb_b/scripts/drives/eject_all.sh'
			;;
		2)
			'/home/caleb_b/scripts/drives/eject_navidrome.sh'
			;;
		3)
			'/home/caleb_b/scripts/drives/eject_Samba.sh'
			;;
		esac
		;;
		esac
		;;
	
	2)
		'/home/caleb_b/scripts/update.sh'
		esac
		;;
	
	3)
		'/home/caleb_b/scripts/CC.sh'
		;;

2)

	OPTIONS=(1 "Start Containers" 2 "Kill Containers" 3 "Update portainer" )

	CHOICE=$(dialog --clear \
		--backtitle "$BACKTITLE" \
		--title "Containers" \
		--menu "$MENU" \
		$HEIGHT $WIDTH $CHOICE_HEIGHT \
		"${OPTIONS[@]}" \
		2>&1 >/dev/tty)
	clear
	case $CHOICE in
	1)
		OPTIONS=(1 "Start Navidrome" 2 "Start Portainer" 3 "Start Nginx Proxy Manager" 4 "Start All")

		CHOICE=$(dialog --clear \
			--backtitle "$BACKTITLE" \
			--title "Start Container" \
			--menu "$MENU" \
			$HEIGHT $WIDTH $CHOICE_HEIGHT \
			"${OPTIONS[@]}" \
			2>&1 >/dev/tty)
		clear
		case $CHOICE in
		1)
			'/home/caleb_b/scripts/docker/navidrome/start_navidrome.sh'
			;;
		2)
			'/home/caleb_b/scripts/docker/portainer/start_portainer.sh'
			;;
		3)
			'/home/caleb_b/scripts/docker/nginxpm/start_nginxpm.sh'
			;;
		4)
			'/home/caleb_b/scripts/docker/start_all.sh'
			;;
		esac
		;;
	2)
		OPTIONS=(
			1 "Kill Navidrome" 2 "Kill Portainer" 3 "Kill Nginx Proxy Manager" 4 "Kill All")

		CHOICE=$(dialog --clear \
			--backtitle "$BACKTITLE" \
			--title "Kill Container" \
			--menu "$MENU" \
			$HEIGHT $WIDTH $CHOICE_HEIGHT \
			"${OPTIONS[@]}" \
			2>&1 >/dev/tty)
		clear
		case $CHOICE in
		1)
			'/home/caleb_b/scripts/docker/navidrome/kill_navidrome.sh'
			;;
		2)
			/home/caleb_b/scripts/docker/portainer/kill_portainer.sh
			;;
		3)
			/home/caleb_b/scripts/docker/nginxpm/kill_nginxpm.sh
			;;
		4)
			/home/caleb_b/scripts/docker/kill_all.sh
			;;
		esac
		;;

	3)
	'/home/caleb_b/scripts/docker/portainer/update_portainer.sh'
	;;
	esac #keep this line
	;;   #keep this line

esac
