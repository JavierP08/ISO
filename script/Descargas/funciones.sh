#!/bin/bash
uso_apt() {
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
					read -p "Vas a desinstalar $programa, estas seguro [s/n]: " confirmacion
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
					read -p "Dime que aplicacion quieres comprobar si esta 	instalado: " comprobar
					apt  "$comprobar" 
						
						
				;;
				0)
					echo "Te has salido del programa"
					exit 0 
				
				;;
				esac
				read -p "Pulsa una tecla para seguir " pausa
done 
}

uso_dpkg() { 
#Preguntamos al usuario donde esta la ruta del .dev y le preguntamos si quiere desinstalar algo
			read -p "Indica la ruta del archivo .dev: " ruta
			read -p "Quieres desinstalar algo [si/no]: " desinstalar 
#Hacemos una condición para preguntar que programa quieres desinstalar

			if [ "$desinstalar" == "si" ]
			then
				read -p "Que quieres desintslar: " programa 
				sudo dpkg -r $programa
				
			elif [ "$desinstalar" == "no" ]
			then 
				echo "No se desinstalara nada"	
			fi 
			
#Instala y hace la comprobacion de que haya el archivo .dev 
			sudo dpkg -R --install $ruta 2> /dev/null
			
			if [ $? -ne 0 ]
			then 
				echo "Error: No hay ningun .dev"
			fi

}

comprimir() { 
while true 
			do 
				clear
			 	echo "============================"
			 	echo "===        Comprimir     ==="
			 	echo "============================"
			 	echo "1. gzip"
			 	echo "2. zip"
			 	echo "3. tar"
			 	echo "4. Salir"
			 	read -p "Con que extensión quieres comprimir el archivo: " opcion
			 	case $opcion in 
			 	1)
			 		read -p "Que nombre tiene el archivo: " archivo
			 		gzip -k $archivo
			 	;;
			 	2)
			 		read -p "Que carpeta quieres comprimir pon la ruta absoluta: " carpeta 
			 		read -p "Que nombre tiene el archivo: " archivo
			 		read -p "Que nombre quieres ponerle: " nombre
			 		zip $nombre.zip $carpeta$archivo
			 	;;
			 	3)
			 		read -p "Que carpeta quieres comprimir pon la ruta absoluta: " carpeta 
			 		read -p "Que nombre quieres ponerle: " nombre
			 		tar -czvf $nombre.tar $carpeta
			 	;;
			 	4)
			 		echo "Te has salido del programa"
			 		exit 0
			 	;;
			 	*)
			 	 	echo "Error: no podemos elegir otra forma de comprimir"
			 	;;
			 	esac
			 	read -p "Pulsa una tecla para seguir " pausa
		 	done

}

Descomprimir() { 
		while true 
			do 
				clear
			 	echo "============================"
			 	echo "===     Descomprimir     ==="
			 	echo "============================"
			 	echo "1. gzip"
			 	echo "2. zip"
			 	echo "3. tar"
			 	echo "4. Salir"
			 	read -p "Que extensión tiene el archivo que quieres descomprimir: " opcion
			 	case $opcion in 
			 	1)
			 		read -p "Dime el nombre del archivo, no es necesaria la estensión:" archivo
			 		gunzip $archivo.gz
			 	;;
			 	2)
			 		read -p "Dime el nombre del archivo, no es necesaria la estensión:" archivo
			 		unzip $archivo.zip
			 	;;
			 	3)
			 		read -p "Dime el archivo que quieres descomprimir:" archivo
			 		read -p "Indicame la ruta de donde lo quieres guardar en ruta absoluta: " ruta
			 		tar -xvf $archivo.tar -C $ruta
			 	;;
			 	4)
			 		echo "Te has salido del programa"
			 		exit 0
			 	;;
			 	*)
			 	 	echo "Error: no podemos elegir otra forma de comprimir"
			 	;;
			 	esac
			 	read -p "Pulsa una tecla para seguir " pausa
		 	done



}
