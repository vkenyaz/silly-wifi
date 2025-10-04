#!/bin/sh
clear
sudo pkill wpa
printf "enter your wifi's name (SSID)\n"
read -r SSID
printf "enter your wifi's password (PSK)\n"
read -r PSK
echo "
ctrl_interface=/run/wpa_supplicant
ctrl_interface_group=wheel
update_config=1

network={
ssid=\"$SSID\"
psk=\"$PSK\"
proto=RSN
key_mgmt=WPA-PSK
pairwise=CCMP
auth_alg=OPEN
mesh_fwding=1
}
" >> /etc/wpa_supplicant/wpa_supplicant.conf
printf "starting daemon\n"
sudo wpa_supplicant -c /etc/wpa_supplicant/wpa_supplicant.conf -i wlan0 -B
printf "requesting IP...\n"
dhcpcd
ping google.com
