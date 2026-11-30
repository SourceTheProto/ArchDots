#!/bin/bash

action () {
	if [ x"$1" = x"Logout" ]; then
		post_cmd=""
	fi
	if [ x"$1" = x"Shutdown" ]; then
		post_cmd="systemctl poweroff"
	fi
	if [ x"$1" = x"Reboot" ]; then
		post_cmd="systemctl reboot"
	fi
	if [ x"$1" = x"Soft-Reboot" ]; then
		post_cmd="systemctl soft-reboot"
	fi
	if [ x"$1" = x"" ]; then
		return 0
	fi


	if command -v hyprshutdown >/dev/null 2>&1; then
		if [ -z $1 ]; then
			hyprshutdown >/dev/null 2>&1
			exit 0
		else
			hyprshutdown --post-cmd "$post_cmd" >/dev/null 2>&1
			exit 0
		fi
	else
		hyprctl dispatch 'hl.dsp.exit()' >/dev/null 2>&1
		$post_cmd >/dev/null 2>&1 &
		exit 0
	fi
}

action $@
echo -en "Logout\0icon\x1fsystem-log-out-symbolic\n"
echo -en "Shutdown\0icon\x1fsystem-shutdown-symbolic\n"
echo -en "Reboot\0icon\x1fsystem-reboot-symbolic\n"
echo -en "Soft-Reboot\0icon\x1fbtsync-gui-0\n"
