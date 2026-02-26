#!/bin/bash
# ===================================
# Create By Diyan Santoso
# Belajar Bash Script
# October 2021
# ===================================

# Warna Text
mer='\033[1;31m]' #merah muda
hij='\033[1;32m]' #hijau muda
kun='\033[1;33m]' #kuning
aaa='\033[1;34m]' #biru	tua
ung='\033[1;35m]' #ungu
bir='\033[1;36m]' #biru muda
put='\033[1;37m]' #putih
ccc='\033[1;38m]' #putih


# Installer
echo -e "${bir}=================================================="
echo -e "${hij}=====================  MENU ======================"
echo -e " Cek Koneksi			: 1"
echo -e " Speedtest			: 2"
echo -e " Install Nano			: 3"
echo -e "${ccc}=================================================="
echo -e "${kun}Tekan Apapun Untuk Keluar "
echo -n " Pilih Pilihanmu :"
read -r jawab
echo "===================================================="


function cek_internet() {
	echo "Cek Koneksi Internet "
	#wget -q --spider http://google.com
	echo -e "GET http://google.com HTTP/1.0\n\n" | nc google.com 80 > /dev/null 2>&1
	if [ $? -eq 0 ]; then
    		echo "Online"
	else
    		echo "Offline"
	fi
}

function speedtest() {
	echo " Speedtest"
	echo -e "${kun}  $(speedtest-cli)"
}

function install_nano() {
	echo " Instal Nano "
	sudo apt install nano
}



# cek internet
if [[ $jawab == "1" || $jawab == "q" ]]; then
	clear
	cek_internet 
	echo "================================"

elif [[ $jawab == "2" || $jawab == "w" ]]; then
	clear 
	speedtest
	echo "================================"

elif [[ $jawab == "3" || $jawab == "e" ]]; then
	clear
	install_nano
	echo "================================"

else 
	echo " Exit "
	exit
fi
