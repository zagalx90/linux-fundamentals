#!/bin/bash

USUARIOS=("juan" "maria" "pedro")

for u in "${USUARIOS[@]}"; do
    # Crear usuario si no existe
    if id "$u" &>/dev/null; then
        echo "El usuario $u ya existe"
    else
        sudo useradd -m -s /bin/bash "$u"
        echo "Usuario $u creado"
        echo "Creando nueva password para usuario $u"
        sudo passwd "$u"
    fi

    # Crear estructura de proyectos
    sudo -u "$u" mkdir -p /home/"$u"/Proyectos/{linux,microinformatica,programacion,monitoreo,gen_wizard,infraestructura,data_management}
    echo "Estructura de directorios creada para $u"
done
