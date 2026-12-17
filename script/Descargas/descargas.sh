#!/bin/bash
############################
###       Validación     ###  
############################



############################
###       Funciones      ###  
############################

source ./funciones.sh

############################
###       Estructura     ###  
############################

while true 
do	
	clear
	echo "==========================="
	echo "           MENU            "
	echo "==========================="
	echo "1] Gestionar Repositorios con apt"
	echo "2] Instalar archivos .dev con dpkg"
	echo "3] Abrir Synaptic"
	echo "4] Comprimir archivos"
	echo "5] Descomprimir archivos"
	echo "0] Exit"
	read -p "Que opcion quieres: " opcion 

	case $opcion in 
		1) 
			uso_apt
		;;

		2)
			uso_dpkg
		;;

		3)
			read -p "Quieres abrir synaptic [s/n]: " abrir
			if [ $abrir == "s" ]
			then
				sudo synaptic 2> /dev/null
				if [ $? -ne 0 ]
				then 
					echo "No se ha podido abrir synaptic... "
				fi
			elif [ $abrir == "n" ]
			then 
				echo "No se abrira synaptic"
			else 
				echo "Error: no has especificado lo que deberias"
				echo "tienes que poner si es si: s y si es no: n "
			fi
		;;

		4)
			comprimir
		 	
		;;
		
		5)
#Le doy al usuario la opcion de descomprimir el archivos
		 	Descomprimir
		;;

		0)
			echo "Te has salido del programa"
			exit 0
			
		;;
		
		*)
			echo "Elige otro número dentro de las opciones del menú"
			
		;;
	esac
	
	read -p "Pulsa una tecla para seguir " pausa
done
exit 0 
