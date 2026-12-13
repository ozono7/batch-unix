#!/bin/bash
# Autor: Dr. José Juan Torres Martínez
# Docente de Ciencias Químicas
# Universidad Autónoma de San Luis Potosí (UASLP)
# México
#
# Material académico para estudiantes
# Repositorio batch-unix — Lección 08: Primer script .sh — primer-script.sh
#
# Este script crea la carpeta de práctica del curso, practica-batch,
# dentro de la carpeta de usuario (~/practica-batch, la misma carpeta
# de las lecciones 02, 03, 04, 05, 06 y 07), genera archivos de
# ejemplo con datos de un experimento con Chlorella vulgaris y con
# Scenedesmus acutus, y después practica el primer script: escribirlo
# con su shebang, darle permiso de ejecución, correrlo de las dos
# formas, pasarle datos con los argumentos $1 y $2, ver cuántos
# argumentos recibió con $# y ver su código de salida. Solo trabaja
# dentro de ~/practica-batch, no toca ningún otro archivo de la
# computadora. Se puede ejecutar dos veces seguidas: vuelve a generar
# sus archivos de ejemplo sin borrar el trabajo que el alumno haya
# guardado dentro de practica-batch.

set -e

# cd entra a la carpeta de usuario, para que la carpeta de práctica
# sea siempre ~/practica-batch, sin importar desde dónde se ejecute el script.
cd "$HOME"

# Crear la carpeta de práctica y sus subcarpetas.
# mkdir -p no se queja si ya existen.
mkdir -p practica-batch/datos/respaldo practica-batch/resultados practica-batch/scripts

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

# Crear el script saludar.sh de la sección 2.
# Se borra primero si existe de una ejecución anterior, para que
# nazca siempre con los permisos habituales de un archivo nuevo.
rm -f practica-batch/scripts/saludar.sh
cat > practica-batch/scripts/saludar.sh << 'EOF'
#!/bin/bash
# Este script saluda a una persona y dice su tratamiento.
# El nombre llega como primer argumento ($1) y el tratamiento
# como segundo argumento ($2).
echo "Hola, $1"
echo "Tu tratamiento es $2"
EOF

# Crear el script argumentos.sh de la sección 4.
# Muestra el nombre del script, sus argumentos y cuántos recibió.
rm -f practica-batch/scripts/argumentos.sh
cat > practica-batch/scripts/argumentos.sh << 'EOF'
#!/bin/bash
# Este script muestra su propio nombre ($0), sus argumentos
# ($1 y $2), cuántos recibió ($#) y todos juntos ($@).
echo "El script se llama: $0"
echo "Primer argumento: $1"
echo "Segundo argumento: $2"
echo "Numero de argumentos: $#"
echo "Todos los argumentos: $@"
EOF

# Crear el script resumen-muestras.sh de la sección 5.
# Recibe un archivo de datos como primer argumento ($1) y muestra
# cuántas líneas tiene y cuántas muestras son de luz azul.
rm -f practica-batch/scripts/resumen-muestras.sh
cat > practica-batch/scripts/resumen-muestras.sh << 'EOF'
#!/bin/bash
# Este script resume el archivo de datos que se pasa como
# primer argumento ($1): cuenta sus líneas y cuenta cuántas
# muestras recibieron luz azul.
echo "Archivo: $1"
echo "Lineas:"
wc -l < "$1"
echo "Muestras con luz azul:"
grep -c luz_azul "$1"
EOF

# Crear el script contar-tratamiento.sh de la sección 5.
# Recibe un archivo como primer argumento ($1) y un tratamiento
# como segundo argumento ($2), y cuenta cuántas líneas del
# archivo tienen ese tratamiento.
rm -f practica-batch/scripts/contar-tratamiento.sh
cat > practica-batch/scripts/contar-tratamiento.sh << 'EOF'
#!/bin/bash
# Este script cuenta cuántas líneas del archivo $1 tienen
# el tratamiento $2. El archivo y el tratamiento se pasan
# como argumentos al correr el script.
echo "Archivo: $1"
echo "Tratamiento: $2"
grep -c "$2" "$1"
EOF

# Crear el script codigo.sh de la sección 7.
# Termina con el código de salida que se pasa como primer argumento.
rm -f practica-batch/scripts/codigo.sh
cat > practica-batch/scripts/codigo.sh << 'EOF'
#!/bin/bash
# Este script termina con el código de salida que se pasa
# como primer argumento ($1). Sirve para practicar cómo se
# lee el código de salida de un script con $?.
exit "$1"
EOF

# 2. Correr el primer script con bash.
echo "Primer script, corrido con bash:"
( cd practica-batch && bash scripts/saludar.sh Ana luz_azul )

# 3. Darle permiso de ejecución y correrlo con ./.
echo "Primer script, corrido con ./ despues de chmod +x:"
chmod +x practica-batch/scripts/saludar.sh
( cd practica-batch && ./scripts/saludar.sh Ana luz_azul )

# El permiso también se da a los demás scripts de la lección,
# para correrlos con ./ en las secciones que siguen.
chmod +x practica-batch/scripts/argumentos.sh practica-batch/scripts/resumen-muestras.sh practica-batch/scripts/contar-tratamiento.sh practica-batch/scripts/codigo.sh

# 4. Los argumentos del script.
echo "Argumentos del script, con dos argumentos:"
( cd practica-batch && ./scripts/argumentos.sh Ana luz_azul )
echo "Argumentos del script, con tres argumentos:"
( cd practica-batch && ./scripts/argumentos.sh Ana luz_azul 0.68 )
echo "Argumentos del script, sin argumentos:"
( cd practica-batch && ./scripts/argumentos.sh )
echo "Un argumento con espacios, entre comillas, cuenta como uno solo:"
( cd practica-batch && ./scripts/argumentos.sh "Chlorella vulgaris" luz_azul )
echo "El mismo argumento, sin comillas, cuenta como dos:"
( cd practica-batch && ./scripts/argumentos.sh Chlorella vulgaris luz_azul )

# 5. Un script útil: resumir un archivo de datos y contar un tratamiento.
echo "Resumen del archivo muestras.txt:"
( cd practica-batch && ./scripts/resumen-muestras.sh datos/muestras.txt )
echo "Resumen del archivo muestras-scenedesmus.txt:"
( cd practica-batch && ./scripts/resumen-muestras.sh datos/muestras-scenedesmus.txt )
echo "Muestras con luz azul en muestras.txt:"
( cd practica-batch && ./scripts/contar-tratamiento.sh datos/muestras.txt luz_azul )
echo "Muestras con control en muestras.txt:"
( cd practica-batch && ./scripts/contar-tratamiento.sh datos/muestras.txt control )
echo "Muestras con luz roja en muestras.txt:"
( cd practica-batch && ./scripts/contar-tratamiento.sh datos/muestras.txt luz_roja )

# 6. Las variables dentro de un script no salen de él.
# El script corre en una shell hija: lo que cambia dentro del
# script se pierde al terminar, como se vio en la lección 07.
echo "Variables dentro de un script:"
ESPECIE="Chlorella vulgaris"
echo "Antes del script, la variable vale: [$ESPECIE]"
bash -c 'ESPECIE="Scenedesmus acutus"'
echo "Despues del script, la variable sigue valiendo: [$ESPECIE]"

# 7. El código de salida de un script.
echo "Codigo de salida de un script que termina bien:"
( cd practica-batch && ./scripts/resumen-muestras.sh datos/muestras.txt > /dev/null )
echo "Codigo de salida: $?"
echo "Codigo de salida de codigo.sh 3:"
( cd practica-batch && ./scripts/codigo.sh 3 ) || codigo=$?
echo "Codigo de salida: $codigo"
echo "Codigo de salida de codigo.sh 0:"
( cd practica-batch && ./scripts/codigo.sh 0 )
echo "Codigo de salida: $?"
