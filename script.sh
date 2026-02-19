#!/bin/bash

# ========= FUNCTIONS =========
menu_width=22
centrar() {
  cols=$(tput cols)
  texto="$1"

  # quitar códigos ANSI para calcular longitud real
  limpio=$(echo -e "$texto" | sed 's/\x1b\[[0-9;]*m//g')

  padding=$(( (cols - ${#limpio}) / 2 ))
  ((padding<0)) && padding=0

  printf "%*s%b\n" "$padding" "" "$texto"
}

# ========== ASCII ========
ascii_art=(
"     ____"
"    |    |"
"    | .--'"
",.--| |-------------."
"|:\ | |   __       _ \\"
"|#| | |              |"
"|#| |o|  ATHENEA MENU|"
"|#| '-'              |"
"|#|                  |"
" \|__________________|"
"   [_______________]"
"          \\ \\   | |"
"           \\ \\  | |"
"           '/~\\ | | .-.-.~"
"          ~/.-.-. | '. .'"
"   ,___.-.-.'. .'~| ~/!"
"  ~/,  '. .'\\ ! |_|_/,!"
" .-.-.   !   \\! / .-.-."
" '. .'   !   ,|/| '. .'"
"   !      -_  |~| | !  _-"
"   !         ~| lc| !-"
"         ~\"\"~ | ~\"\"~"
"          ~\"~\"~\"~\"~"
)


# ========= COLORS =========
verde=$'\e[32m'
cian=$'\e[36m'
resaltado=$'\e[7m'
reset=$'\e[0m'

opciones=(
  "Vim"
  "Ranger"
  "Btop"
  "Clase"
  "Laptop Specs"
  "Hextris"
  "Salir"
)

selected=0

# ========= DIBUJAR MENU =========
dibujar_layout() {
  clear

  local left_width=60   # ancho columna izquierda
  local total_lines=${#ascii_art[@]}
  local menu_lines=${#opciones[@]}

  # altura del bloque menú
  local menu_start=$(( total_lines/2 - menu_lines/2 ))

  for ((i=0; i<total_lines; i++)); do

    # imprimir ASCII (izquierda)
    printf "%-${left_width}s" "${ascii_art[i]}"

    # imprimir menú alineado verticalmente
    menu_index=$(( i - menu_start ))

    if (( menu_index >= 0 && menu_index < menu_lines )); then
      texto="$((menu_index+1))) ${opciones[menu_index]}"
      printf -v linea "%-22s" "$texto"

      if [[ $menu_index -eq $selected ]]; then
        printf "%b\n" "${verde}${resaltado}${linea}${reset}"
      else
        printf "%b\n" "${verde}${linea}${reset}"
      fi
    else
      echo
    fi
  done

  echo
  centrar "Usa ↑ ↓ y Enter"
}


# ========= LOOP =========
while true; do
  dibujar_layout

  read -rsn1 key

  # detectar flechas
  if [[ $key == $'\e' ]]; then
    read -rsn2 key
  fi

  case $key in
    "[A") # arriba
      ((selected--))
      ((selected<0)) && selected=$((${#opciones[@]}-1))
      ;;
    "[B") # abajo
      ((selected++))
      ((selected>=${#opciones[@]})) && selected=0
      ;;
    "") # ENTER
      break
      ;;
  esac
done

# ========= ACCIONES =========
clear
case $selected in
0)
  echo
  echo "Your path is `pwd`"
  read -p "Path and File: " file
  vim "$file"
  ;;
1) ranger "$HOME" ;;
2) btop ;;
3) firefox https://aules.edu.gva.es/fp/my && firefox https://chatgpt.com ;;
4) echo "To do" ;;
5) firefox https://pepebigotes.github.io/games/html5/hextris/index.html ;;
6) exit
esac  
