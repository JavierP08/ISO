#!/bin/bash
############################
###       Funciones      ###  
############################

source ./funciones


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
	echo "5] opcional"
	echo "0] Exit"
	read -p "Que opcion quieres: " opcion 

	case $opcion in 
		1) 
#Hacemos un submenu el cual nos permite elegir que opción queremos hacer con APT.
			while true 
			do 
				clear
				
				echo "================"
				echo "       APT      "
				echo "================"
				echo "1 ] Actualizar repositorios [update]"
				echo "2 ] Instalar una aplicación"
				echo "3 ] Desinstalar una aplicación "
				echo "4 ] Comprobar si esta instalado"
				echo "0 ] Salir"
				read -p "Que opcion quieres: " opcion_apt
				case $opcion_apt in 
					1)
#Nos aseguramos de quiere actualizar los repositorios y en caso de que no lanzamos un mensaje 
#y en caso de error mostramos de que no se ha podido instalar
						read -p "Quieres seguro actualizar el sistema [s/n]: " actualizar
						if [ $actualizar == "s" ]
						then
							sudo apt update 2> /dev/null
							if [ $? -ne 0 ]
							then 
								echo "No se ha podido actualizar el sistama "
							fi
						elif [ $actualizar == "n" ]
						then 
							echo "No se actualizara el sistema"
						else 
							echo "Error: no has especificado lo que deberias"
							echo "tienes que poner si es si: s y si es no: n "
						fi
					;;
					
					2)
#Preguntamos que programa quiere instalar y nos aseguramos de que si quiere ese y en caso de error o lance un mensaje de error
						read -p "Dime que programa quieres instalar: " programa
						read -p "Vas a instalar $programa, estas seguro [s/n]: " confirmacion
						if [ $confirmacion == "s"  ]
						then
							sudo apt install $programa 2> /dev/null
							if [ $? -ne 0 ]
							then
								echo "No se ha podido instalar el programa ha habido un error"
							fi
						elif [ $confirmacion == "n" ]
						then 
							echo "No se instalara $programa"
						else 
							echo "No has puesto un parametro valido tiene que ser s o n "
						fi
					;;
					
					3)
#Desinstalamos y confirmamos de que quiere desinstalar el programa y verificamos de que se haya desinstalado con normalidad o no 
						read -p "Dime que programa quieres desinstalar: " programa
						read -p "Vas a instalar $programa, estas seguro [s/n]: " confirmacion
						if [ $confirmacion == "s"  ]
						then
							sudo apt remove $programa 2> /dev/null
							if [ $? -ne 0 ]
							then
								echo "No se ha podido desinstalar el programa ha habido un error"
							fi
						elif [ $confirmacion == "n" ]
						then 
							echo "No se desinstalara $programa"
						else 
							echo "No has puesto un parametro valido tiene que ser s o n "
						fi
					;;
#Comprobamos de que este el programa instalado en el sistema 
					4)
						read -p "Dime que aplicacion quieres comprobar si esta instalado: " comprobar
						apt  "$comprobar" 
						
						
					;;
					0)
						echo "Te has salido del programa"
						exit 0 
				
					;;
				esac
				read -p "Pulsa una tecla para seguir " pausa
			done
		;;

		2)
			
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
		 	
		;;
		
		5)
		 	echo "Instalando de github"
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
