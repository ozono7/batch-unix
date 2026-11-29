#!/bin/bash
# Autor: Dr. José Juan Torres Martínez
# Docente de Ciencias Químicas
# Universidad Autónoma de San Luis Potosí (UASLP)
# México
#
# Material académico para estudiantes
# Repositorio batch-unix — Lección 07: Variables y entorno — variables.sh
#
# Este script crea la carpeta de práctica del curso, practica-batch,
# dentro de la carpeta de usuario (~/practica-batch, la misma carpeta
# de las lecciones 02, 03, 04, 05 y 06), genera archivos de ejemplo con
# datos de un experimento con Chlorella vulgaris y con Scenedesmus
# acutus, y después practica las variables: crearlas y usarlas, las
# comillas simples y dobles, la aritmética sencilla, borrarlas con
# unset, las variables que ya existen, exportarlas al entorno, ver el
# contenido de $PATH, añadir una carpeta al $PATH y cargar una
# configuración con source. Solo trabaja dentro de ~/practica-batch,
# no toca ningún otro archivo de la computadora. Se puede ejecutar dos
# veces seguidas: vuelve a generar sus archivos de ejemplo sin borrar
# el trabajo que el alumno haya guardado dentro de practica-batch.

set -e

# cd entra a la carpeta de usuario, para que la carpeta de práctica
# sea siempre ~/practica-batch, sin importar desde dónde se ejecute el script.
cd "$HOME"

# Crear la carpeta de práctica y sus subcarpetas.
# mkdir -p no se queja si ya existen.
mkdir -p practica-batch/datos/respaldo practica-batch/resultados practica-batch/scripts practica-batch/herramientas practica-batch/herramientas-a practica-batch/herramientas-b

# Crear el archivo muestras.txt con datos de 5 muestras.
# Cada línea tiene: muestra, tratamiento y OD680.
# OD680 es la densidad óptica medida a 680 nm.
cat > practica-batch/datos/muestras.txt << 'EOF'
muestra tratamiento OD680
M01 control 0.42
M02 luz_azul 0.68
M03 luz_roja 0.71
M04 luz_azul 0.65
M05 control 0.44
EOF

# Crear el archivo muestras-scenedesmus.txt con datos de 3 muestras
# de Scenedesmus acutus, con la misma forma que muestras.txt.
cat > practica-batch/datos/muestras-scenedesmus.txt << 'EOF'
muestra tratamiento OD680
S01 control 0.38
S02 luz_azul 0.61
S03 luz_roja 0.66
EOF

# Crear el archivo lecturas.txt con 10 lecturas de OD680 a lo largo del día.
cat > practica-batch/datos/lecturas.txt << 'EOF'
lectura hora OD680
1 08:00 0.40
2 09:00 0.45
3 10:00 0.51
4 11:00 0.58
5 12:00 0.63
6 13:00 0.67
7 14:00 0.70
8 15:00 0.72
9 16:00 0.73
10 17:00 0.74
EOF

# Crear el archivo notas.txt con notas del experimento.
cat > practica-batch/datos/notas.txt << 'EOF'
Experimento con Chlorella vulgaris.
Tratamientos: control, luz azul y luz roja.
La densidad óptica se mide a 680 nm (OD680).
EOF

# Crear el archivo registro.txt con el registro del día de trabajo.
# Cada línea tiene: fecha, hora y lo que se hizo.
cat > practica-batch/datos/registro.txt << 'EOF'
2026-11-10 08:00 inicio del cultivo control
2026-11-10 08:15 medicion OD680 control
2026-11-10 09:00 cambio a luz_azul
2026-11-10 09:30 medicion OD680 luz_azul
2026-11-10 10:00 cambio a luz_roja
2026-11-10 10:30 medicion OD680 luz_roja
2026-11-10 11:00 medicion OD680 luz_azul
2026-11-10 11:30 fin del dia
EOF

# Crear el archivo tratamientos.txt con un tratamiento por línea.
# Cada línea es el tratamiento que se aplicó en una medición.
# Hay tratamientos repetidos, para contarlos con sort y uniq.
cat > practica-batch/datos/tratamientos.txt << 'EOF'
control
luz_azul
luz_roja
luz_azul
control
luz_azul
luz_roja
control
EOF

# Crear una copia de respaldo de muestras.txt en datos/respaldo.
cp practica-batch/datos/muestras.txt practica-batch/datos/respaldo/muestras-2026-11-05.txt

# Crear el archivo resumen.txt con un resumen del experimento.
cat > practica-batch/resultados/resumen.txt << 'EOF'
Resumen del experimento con Chlorella vulgaris.
Muestras analizadas: 5
Tratamientos: control, luz azul y luz roja.
EOF

# Crear el script analisis.sh de la lección 04, por si se borró.
# Al crearlo con cat, el archivo nace sin permiso de ejecución.
# Se borra primero si existe de una ejecución anterior, para que
# nazca siempre con los permisos habituales de un archivo nuevo.
rm -f practica-batch/scripts/analisis.sh
cat > practica-batch/scripts/analisis.sh << 'EOF'
#!/bin/bash
# Cuenta las lineas del archivo datos/muestras.txt
echo "Lineas en muestras.txt:"
wc -l datos/muestras.txt
EOF
chmod +x practica-batch/scripts/analisis.sh

# Crear el comando saluda.sh en la carpeta herramientas.
# Es un script pequeño con permiso de ejecución, que se usará
# para practicar cómo añadir una carpeta al $PATH.
cat > practica-batch/herramientas/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola, soy un comando de tu carpeta herramientas"
EOF
chmod +x practica-batch/herramientas/saluda.sh

# Crear dos comandos con el mismo nombre, uno en herramientas-a
# y otro en herramientas-b, para ver cómo el orden del $PATH
# decide cuál de los dos se ejecuta.
cat > practica-batch/herramientas-a/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola desde la carpeta A"
EOF
chmod +x practica-batch/herramientas-a/saluda.sh
cat > practica-batch/herramientas-b/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola desde la carpeta B"
EOF
chmod +x practica-batch/herramientas-b/saluda.sh

# Crear el archivo de configuración de ejemplo config-practica.
# Tiene una variable, una línea que añade la carpeta herramientas
# al $PATH y un alias. Se carga con source en la sección 8.
cat > practica-batch/config-practica << 'EOF'
export ESPECIE="Chlorella vulgaris"
export PATH="$HOME/practica-batch/herramientas:$PATH"
alias ll="ls -l"
EOF

# 1. Guardar un valor en una variable.
# La asignación no lleva espacios alrededor del signo =.
echo "Especie guardada en la variable ESPECIE:"
ESPECIE="Chlorella vulgaris"
echo "$ESPECIE"

# Usar varias variables dentro de un mismo texto.
echo "Muestra con variables:"
TRATAMIENTO=luz_azul
OD=0.68
echo "La muestra es de $ESPECIE con $TRATAMIENTO y OD680 de $OD"

# 2. Comillas dobles y comillas simples.
# Con comillas dobles, $TRATAMIENTO se sustituye por su valor.
# Con comillas simples, el texto queda tal cual se escribió.
echo "Comillas dobles y comillas simples:"
echo "Tratamiento: $TRATAMIENTO"
echo 'Tratamiento: $TRATAMIENTO'

# Armar un nombre de archivo con el valor de una variable.
# Sin llaves, la shell buscaría una variable llamada TRATAMIENTO2026.
# Con llaves, el nombre de la variable queda claro.
echo "Nombre de archivo armado con la variable:"
ARCHIVO="muestras-$TRATAMIENTO.txt"
echo "$ARCHIVO"
echo "sin llaves: [$TRATAMIENTO2026]"
echo "con llaves: [${TRATAMIENTO}2026]"

# 3. Aritmética sencilla con $(( )) y borrar una variable con unset.
echo "Aritmetica con variables:"
N=5
echo $((N + 1))
MUESTRAS=5
TOTAL=$((MUESTRAS * 2))
echo "$TOTAL"
echo "Variable antes y despues de unset:"
TEMPORAL=prueba
echo "[$TEMPORAL]"
unset TEMPORAL
echo "[$TEMPORAL]"

# 4. Variables que ya existen: HOME y PWD.
# El valor de cada una depende de la computadora, así que en la
# tuya verás tu carpeta de usuario y tu carpeta de práctica.
# PWD se muestra desde dentro de practica-batch, en una subshell,
# para que diga la carpeta de práctica.
echo "Variables que ya existen:"
echo "HOME: $HOME"
( cd practica-batch && echo "PWD: $PWD" )
true
echo "Codigo de salida de un comando que termino bien: $?"
grep "Scenedesmus" practica-batch/datos/muestras.txt > /dev/null 2>&1 || codigo=$?
echo "Codigo de salida de una busqueda sin resultados: $codigo"

# 5. Variables de entorno y export.
# Una variable sin exportar no la ven los comandos hijos.
# Con export, la variable pasa al entorno y los hijos sí la ven.
# Lo que un hijo cambia no afecta a la variable del padre.
echo "La hija sin export no ve la variable:"
SIN_EXPORTAR="valor de prueba"
bash -c 'echo "hija sin export: [$SIN_EXPORTAR]"'
echo "La hija con export si ve la variable:"
export ESPECIE
bash -c 'echo "hija con export: [$ESPECIE]"'
echo "Lo que cambia la hija no afecta al padre:"
bash -c 'ESPECIE="Scenedesmus acutus"'
echo "padre despues: [$ESPECIE]"
echo "La variable ESPECIE esta exportada:"
env | grep '^ESPECIE='
echo "La variable HOME esta en el entorno:"
env | grep '^HOME='

# 6. Que es $PATH y como la shell busca los comandos.
# La lista completa de carpetas del $PATH cambia de una
# computadora a otra, así que aquí se muestra con una lista
# corta y fija, dentro de una subshell, para ver su forma.
echo "Forma del PATH, una carpeta por linea:"
( PATH="/usr/local/bin:/usr/bin:/bin"; echo "$PATH" | tr ':' '\n' )
echo "Donde esta el comando ls:"
which ls
type ls
echo "El orden del PATH decide cual saluda.sh se ejecuta:"
( export PATH="$HOME/practica-batch/herramientas-a:$HOME/practica-batch/herramientas-b:$PATH"; which saluda.sh; saluda.sh )
( export PATH="$HOME/practica-batch/herramientas-b:$HOME/practica-batch/herramientas-a:$PATH"; which saluda.sh; saluda.sh )

# 7. Anadir una carpeta al $PATH.
# Antes de anadirla, la shell no encuentra el comando saluda.sh.
echo "Antes de anadir herramientas al PATH, which no encuentra saluda.sh:"
which saluda.sh || echo "saluda.sh no esta en el PATH"
echo "Despues de anadir herramientas al PATH:"
export PATH="$HOME/practica-batch/herramientas:$PATH"
which saluda.sh
saluda.sh

# 8. Guardar la configuración en un archivo y cargarla con source.
# El archivo config-practica se carga con . (punto), que es lo
# mismo que source, y funciona en bash, en zsh y en sh.
echo "Configuracion cargada con source:"
. practica-batch/config-practica
echo "ESPECIE despues de cargar config-practica: [$ESPECIE]"
echo "El alias ll de config-practica solo funciona en una terminal interactiva, asi que aqui no se ejecuta."
echo "El comando saluda.sh sigue en el PATH:"
which saluda.sh
