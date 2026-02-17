#!/bin/bash

#Functions
centrar() {
  cols=$(stty size | cut -d' ' -f2)
  texto="$1"
  padding=$(( (cols - ${#texto}) / 2 ))
  printf "%*s%s\n" "$padding" "" "$texto"
}


clear

# Colors
verde=$'\e[32m'
cian=$'\e[36m'
reset=$'\e[0m'


#First menu
centrar "${cian}ATHENEA MENU${reset}"
echo

centrar "${verde}1) Vim           ${reset}"
centrar "${verde}2) Ranger        ${reset}"
centrar "${verde}3) Btop          ${reset}"
centrar "${verde}4) Aules         ${reset}"
centrar "${verde}5) Laptop Specs  ${reset}"
centrar "${verde}6) Hextris       ${reset}"

echo
read -p "Escoge una opción [1-6]: " opt

case $opt in
1)
    echo
    echo "Your path is $(pwd)"
    read -p "Path and File: " file
    vim "$file"
;;
2) ranger "$HOME" ;;
3) btop ;;
4) firefox https://aules.edu.gva.es/fp/my ;;
5) echo "To do" ;;
6) firefox https://pepebigotes.github.io/games/html5/hextris/index.html ;;
*) echo "Opción inválida" ;;
esac
