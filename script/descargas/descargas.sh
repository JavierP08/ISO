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
	echo "5] Actualizar con Upgrade"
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
#se asegura de que si quiere hacer el upgrade y se asegura de que el upgrade sale bien 
		 	read -p "Quieres actualizar el sistamas [si/no]:                                     " opcion
		 	echo "Esto puede tardar un rato..."
		 	if [ $opcion == "si" ]
		 	then 
		 		echo "Actualizando Espere mientras se ejecuta todo el proceso"
				echo "============================================"
				echo "       El sistama se esta actualizando      "
				echo "============================================"
		 		sudo apt upgrade 2> /dev/null
		 		if [ $? -ne 0 ]
		 		then 
		 			echo "=========================================================="
		 			echo "Error: No se ha podido actualizar el sistema correctamente"
		 			echo "=========================================================="
		 		else
		 			echo "==================="
		 			echo "sistema actualizado"
		 			echo "==================="
		 		fi
		 	elif [ $opcion == "no" ]
		 	then 
		 		echo "No se ha actualzado el sistema "
		 	else 
		 		echo "tienes que poner si o no"
		 	fi 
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
