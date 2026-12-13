# Autor: Dr. José Juan Torres Martínez
# Docente de Ciencias Químicas
# Universidad Autónoma de San Luis Potosí (UASLP)
# México
#
# Material académico para estudiantes
# Repositorio batch-unix — Lección 08: Primer script .sh

# Lección 08: Primer script `.sh`

En esta lección vas a guardar varios comandos en un archivo de
texto, que es lo que se llama un **script**, y a correrlo como
un solo comando. Vas a escribir su primera línea, el **shebang**,
a darle permiso de ejecución con `chmod +x`, a correrlo de las
dos formas que se explican en el README y a pasarle datos con
los **argumentos** `$1` y `$2`. Al terminar sabrás escribir un
archivo `.sh` que agrupe varios comandos, ejecutarlo de las dos
formas explicadas en el README y pasarle datos como argumentos.

Todo lo que hagas aquí ocurre dentro de la carpeta de práctica
`~/practica-batch`, la misma de las lecciones 02, 03, 04, 05, 06
y 07, así que puedes equivocarte sin riesgo: nada de lo que
cambies aquí afecta al resto de tu computadora.

Primero, algunas palabras que usaremos en toda la lección:

- **Script**: un archivo de texto que guarda varios comandos en
  orden, para que la shell los ejecute uno tras otro sin tener
  que escribirlos a mano cada vez. Un script es un programa
  pequeño: recibe datos, hace un trabajo y termina. En inglés
  se llama *script*, y el archivo suele terminar en `.sh`.
- **Shebang**: la primera línea de un script, que empieza por
  `#!` y dice con qué programa se debe ejecutar el archivo.
  Por ejemplo, `#!/bin/bash` dice que el script se ejecuta con
  bash. La palabra viene de *sharp* (`#`) y *bang* (`!`), los
  nombres en inglés de esos dos signos.
- **Argumento**: un dato que se escribe después del nombre de
  un comando o de un script al correrlo, separado por un
  espacio. Por ejemplo, en `./scripts/saludar.sh Ana luz_azul`,
  `Ana` y `luz_azul` son los argumentos del script. En inglés
  se llama *argument*.
- **Parámetro posicional**: la forma en la que un script lee
  sus argumentos, según el lugar que ocupa cada uno: `$1` es el
  primer argumento, `$2` es el segundo, y así sucesivamente.
  `$0` es el nombre del propio script, tal como se escribió al
  llamarlo. `$#` es cuántos argumentos recibió, y `$@` son
  todos los argumentos juntos.
- **Comentario**: una línea de un script que empieza por `#` y
  que la shell no ejecuta: solo sirve para explicar lo que hace
  el código. Los comentarios se escriben para quien lee el
  script después, que puede ser otra persona o uno mismo meses
  más tarde.
- **Permiso de ejecución**: el permiso que necesita un archivo
  para correrse como un comando, como se vio en la lección 04.
  Se da con `chmod +x` y se ve con `ls -l` como una `x` en los
  permisos.
- **Código de salida**: el número con el que termina un comando
  o un script, como se vio en la lección 04: `0` si terminó
  bien y otro número si algo falló. Se lee con `$?`, como se
  vio en la lección 07. Un script puede elegir su propio código
  de salida con la orden `exit`, como se ve en la sección 7.

## 0. Antes de empezar

Entra a la carpeta de práctica:

```bash
cd ~/practica-batch
```

En esta lección se usan los archivos de datos de las lecciones
anteriores (`muestras.txt`, `muestras-scenedesmus.txt`,
`lecturas.txt`, `notas.txt`, `registro.txt` y
`tratamientos.txt`). Si no los tienes, el script de la sección
8 los crea todos de nuevo. Los scripts de esta lección,
`saludar.sh`, `argumentos.sh`, `resumen-muestras.sh`,
`contar-tratamiento.sh` y `codigo.sh`, se crean en las
secciones 2, 4, 5 y 7, dentro de la carpeta `scripts`, que es
la misma carpeta donde vive `analisis.sh` desde la lección 04.

Dos avisos sobre las salidas de esta lección. Primero: la
carpeta de usuario (`$HOME`) en una Mac es `/Users/tu-nombre`
y en Ubuntu es `/home/tu-nombre`, así que en la tuya las rutas
llevarán tu nombre de usuario en lugar de `/home/hatch`.
Segundo: los mensajes de error aparecen en inglés, porque la
computadora donde se preparó está configurada con el idioma en
inglés. En una Mac configurada en español, los mismos mensajes
aparecen en español, por ejemplo "permiso denegado" en lugar
de "Permission denied". La shell de esta computadora es bash,
así que los mensajes de error empiezan por `bash:`. En una
Mac, la shell habitual es zsh, y los mismos errores empiezan
por `zsh:` y se escriben de otra forma, por ejemplo `zsh:
permission denied: ./scripts/saludar.sh` en lugar de `bash:
./scripts/saludar.sh: Permission denied`.

## 1. Qué es un script y para qué sirve

Hasta ahora, cada comando se escribió a mano en la terminal.
Eso funciona para un comando, pero no para un análisis que se
repite: cada vez que llega una tanda nueva de muestras, habría
que volver a escribir los mismos comandos, en el mismo orden,
sin equivocarse en ninguno. Un script guarda esa serie de
comandos en un archivo, para correrla entera con una sola
orden.

Por ejemplo, para resumir el archivo de muestras hay que hacer
tres cosas: mostrar el nombre del archivo, contar sus líneas
con `wc -l` y contar las muestras de luz azul con `grep -c`.
Escritos a mano, son tres comandos:

```bash
echo "Archivo: datos/muestras.txt"
wc -l < datos/muestras.txt
grep -c luz_azul datos/muestras.txt
```

Salida:

```text
Archivo: datos/muestras.txt
6
2
```

El archivo tiene 6 líneas (el encabezado y 5 muestras) y 2 de
las muestras recibieron luz azul, como se vio en las
lecciones 03 y 05. Si mañana llega otro archivo de muestras,
habría que escribir los tres comandos de nuevo, cambiando el
nombre del archivo en cada uno. En la sección 5, esos tres
comandos quedan guardados en un script que recibe el archivo
como argumento, así que el mismo script sirve para cualquier
archivo de muestras: solo cambia el argumento.

Un script no es más que un archivo de texto con comandos, uno
por línea, en el orden en que se ejecutan. No hace nada
distinto de lo que harías a mano: la shell lee el archivo
línea por línea y ejecuta cada comando como si lo hubieras
escrito tú. Por eso todo lo aprendido en las lecciones 01 a
07 vale dentro de un script: variables, comillas, redirecciones,
pipes y códigos de salida funcionan igual.

## 2. Escribir el primer script

El primer script saluda a una persona y dice su tratamiento.
El nombre llega como primer argumento (`$1`) y el tratamiento
como segundo argumento (`$2`). Se crea con `cat` y un bloque
`<< 'EOF'`, como se hizo con los archivos de datos en las
lecciones anteriores. Entra a la carpeta de práctica y crea el
script dentro de la carpeta `scripts`:

```bash
cat > scripts/saludar.sh << 'EOF'
#!/bin/bash
# Este script saluda a una persona y dice su tratamiento.
# El nombre llega como primer argumento ($1) y el tratamiento
# como segundo argumento ($2).
echo "Hola, $1"
echo "Tu tratamiento es $2"
EOF
```

El archivo tiene cinco líneas. La primera, `#!/bin/bash`, es
el shebang: dice que el script se ejecuta con bash, que vive
en `/bin/bash`. La segunda y la tercera son comentarios: empiezan
por `#` y la shell no las ejecuta, solo explican lo que hace el
script. La cuarta y la quinta son los comandos: `echo` escribe
un texto, y `$1` y `$2` se sustituyen por los argumentos que se
pasen al correr el script, como se explica en la sección 4.

El archivo se creó sin permiso de ejecución, como cualquier
archivo nuevo. Para correrlo, se le pasa a bash como argumento,
escribiendo `bash` y después el nombre del archivo:

```bash
bash scripts/saludar.sh Ana luz_azul
```

Salida:

```text
Hola, Ana
Tu tratamiento es luz_azul
```

La shell ejecutó los dos `echo` del script, sustituyendo `$1`
por `Ana` y `$2` por `luz_azul`. El script también funciona
con `sh`, que es la shell básica del sistema:

```bash
sh scripts/saludar.sh Ana luz_azul
```

Salida:

```text
Hola, Ana
Tu tratamiento es luz_azul
```

La salida es la misma con `bash` y con `sh`, porque el script
solo usa construcciones que valen en las dos. En las
lecciones de este curso, los scripts se escriben así, con
construcciones que funcionan en bash, en zsh y en `sh`, para
que corran igual en Linux y en Mac. La primera línea del
script, el shebang, es la que decide con qué programa se
ejecuta cuando se corre con `./`, como se ve en la sección 3.

### Si el script no recibe argumentos

Si se corre el script sin argumentos, `$1` y `$2` valen vacío,
como una variable que no existe, según se vio en la lección 07:

```bash
bash scripts/saludar.sh
```

Salida:

```text
Hola, 
Tu tratamiento es 
```

El saludo queda con el nombre vacío y el tratamiento vacío.
El script no se quejó: simplemente sustituyó `$1` y `$2` por
nada. En la lección 09 se verá cómo comprobar si llegó un
argumento y avisar cuando falta. Por ahora, basta saber que
un argumento que no se pasa vale vacío.

## 3. El shebang y el permiso de ejecución

Correr un script con `bash script.sh` funciona, pero es la
forma larga. La forma habitual es correrlo como un comando,
escribiendo `./script.sh`. Para eso hacen falta dos cosas: el
shebang en la primera línea y el permiso de ejecución en el
archivo. El shebang ya está: `#!/bin/bash` es la primera línea
de `saludar.sh`. Falta el permiso de ejecución, que se da con
`chmod +x`, como se vio en la lección 04.

Prueba primero sin el permiso. El archivo se creó sin permiso
de ejecución, así que la shell se niega a correrlo con `./`:

```bash
./scripts/saludar.sh Ana luz_azul
```

Salida:

```text
bash: ./scripts/saludar.sh: Permission denied
```

La shell dice "Permission denied", permiso denegado, y el
script no se ejecuta. En una Mac con zsh, el mensaje sería
`zsh: permission denied: ./scripts/saludar.sh`. El código de
salida de ese intento es `126`, que es el código que usa la
shell cuando un archivo no se puede ejecutar por falta de
permiso. Comprueba los permisos del archivo con `ls -l`, como
se vio en la lección 04:

```bash
ls -l scripts/saludar.sh
```

Salida:

```text
-rw-rw---- 1 root root 207 Dec 13 15:48 scripts/saludar.sh
```

En tu computadora, el nombre de usuario, el grupo y la fecha
serán los tuyos: lo importante son las letras de permisos,
`-rw-rw----`. El primer guion dice que es un archivo normal,
`rw-` dice que el propietario puede leerlo y escribirlo, pero
no ejecutarlo: no hay ninguna `x`. El archivo tiene 207 bytes
y se creó el 13 de diciembre. Ahora dale permiso de ejecución
con `chmod +x`:

```bash
chmod +x scripts/saludar.sh
```

El comando no muestra nada: el permiso se dio en silencio.
Mira los permisos de nuevo:

```bash
ls -l scripts/saludar.sh
```

Salida:

```text
-rwxrwx--- 1 root root 207 Dec 13 15:48 scripts/saludar.sh
```

Ahora las letras son `-rwxrwx---`: aparecieron las `x` de
ejecución. El tamaño sigue siendo 207 bytes y la fecha no
cambió, porque `chmod` solo cambia los permisos, no el
contenido. Con el permiso dado, el script ya se corre con `./`:

```bash
./scripts/saludar.sh Ana luz_azul
```

Salida:

```text
Hola, Ana
Tu tratamiento es luz_azul
```

Al escribir `./scripts/saludar.sh`, la shell lee la primera
línea del archivo, ve `#!/bin/bash` y ejecuta el script con
bash, pasándole los argumentos `Ana` y `luz_azul`. Sin el
shebang, la shell intentaría ejecutar el archivo con la shell
actual, y en la mayoría de los casos también funcionaría, pero
el resultado depende de qué shell se esté usando. Con el
shebang, el script siempre se ejecuta con el programa que dice
su primera línea, sin importar desde qué shell se llame.

### Por qué se escribe `./` delante

El `./` delante del nombre no es un adorno: dice que el script
está en la carpeta actual. La shell solo busca los comandos por
su nombre en las carpetas del `$PATH`, como se vio en la
lección 07, y la carpeta actual no está en el `$PATH`. Si se
escribe solo el nombre, la shell no lo encuentra:

```bash
saludar.sh
```

Salida:

```text
bash: saludar.sh: command not found
```

La shell buscó un comando llamado `saludar.sh` en las carpetas
del `$PATH` y no lo encontró, porque el script está en
`scripts/`, que no es una carpeta del `$PATH`. El código de
salida de ese intento es `127`, que es el código que usa la
shell cuando no encuentra el comando. Con `./scripts/
saludar.sh`, en cambio, se le da la ruta del archivo y la shell
no tiene que buscarlo. Para correr un script propio por su
nombre, sin escribir su ruta, su carpeta tiene que estar en el
`$PATH`, como se hizo en la lección 07 con la carpeta
`herramientas`.

### Las dos formas de correr un script

| Forma | Qué se escribe | Necesita `chmod +x` | Necesita shebang |
| --- | --- | --- | --- |
| Con el intérprete | `bash scripts/saludar.sh Ana luz_azul` | No | No |
| Como comando | `./scripts/saludar.sh Ana luz_azul` | Sí | Sí |

La primera forma le dice a bash que ejecute el archivo, así
que no importa si tiene permiso de ejecución o shebang: bash
lee el archivo y ejecuta sus líneas. La segunda forma le dice
a la shell que ejecute el archivo como un comando, y para eso
el archivo necesita el permiso de ejecución y el shebang que
dice con qué programa correrlo. En este curso se usa la segunda
forma, `./script.sh`, porque es la forma habitual de correr
los scripts propios, y porque así el script se comporta como
cualquier otro comando.

## 4. Los argumentos: `$0`, `$1`, `$2`, `$#` y `$@`

Un script recibe datos por sus argumentos, y los lee con los
parámetros posicionales: `$0` es el nombre del propio script,
`$1` es el primer argumento, `$2` es el segundo, `$#` es
cuántos argumentos recibió y `$@` son todos los argumentos
juntos. Crea el script `argumentos.sh`, que muestra cada uno
de esos valores:

```bash
cat > scripts/argumentos.sh << 'EOF'
#!/bin/bash
# Este script muestra su propio nombre ($0), sus argumentos
# ($1 y $2), cuántos recibió ($#) y todos juntos ($@).
echo "El script se llama: $0"
echo "Primer argumento: $1"
echo "Segundo argumento: $2"
echo "Numero de argumentos: $#"
echo "Todos los argumentos: $@"
EOF
chmod +x scripts/argumentos.sh
```

El permiso de ejecución se da con `chmod +x` justo después de
crear el archivo, para correrlo con `./`. Ahora corre el
script con dos argumentos:

```bash
./scripts/argumentos.sh Ana luz_azul
```

Salida:

```text
El script se llama: ./scripts/argumentos.sh
Primer argumento: Ana
Segundo argumento: luz_azul
Numero de argumentos: 2
Todos los argumentos: Ana luz_azul
```

`$0` vale `./scripts/argumentos.sh`, que es la ruta tal como
se escribió al llamar al script. `$1` vale `Ana`, `$2` vale
`luz_azul`, `$#` vale `2` y `$@` vale `Ana luz_azul`. Ahora
corre el mismo script con tres argumentos:

```bash
./scripts/argumentos.sh Ana luz_azul 0.68
```

Salida:

```text
El script se llama: ./scripts/argumentos.sh
Primer argumento: Ana
Segundo argumento: luz_azul
Numero de argumentos: 3
Todos los argumentos: Ana luz_azul 0.68
```

Con tres argumentos, `$#` vale `3` y `$@` vale `Ana luz_azul
0.68`. El tercer argumento, `0.68`, está en `$3`, aunque el
script no lo muestra: el script solo muestra `$1` y `$2`, pero
puede leer `$3`, `$4` y los que sigan, cada uno en su lugar.
Y sin argumentos, todos valen vacío y `$#` vale `0`:

```bash
./scripts/argumentos.sh
```

Salida:

```text
El script se llama: ./scripts/argumentos.sh
Primer argumento: 
Segundo argumento: 
Numero de argumentos: 0
Todos los argumentos: 
```

Sin argumentos, `$1` y `$2` valen vacío, `$#` vale `0` y `$@`
vale vacío. El nombre del script, `$0`, sigue valiendo lo
mismo: el script siempre sabe cómo se llamó, aunque no reciba
ningún argumento.

### Un argumento con espacios, entre comillas, cuenta como uno solo

Los argumentos se separan por espacios. Si un argumento lleva
un espacio dentro, como el nombre de la especie *Chlorella
vulgaris*, hay que escribirlo entre comillas dobles, para que
la shell lo trate como un solo argumento. Pásale la especie
como primer argumento, entre comillas:

```bash
./scripts/argumentos.sh "Chlorella vulgaris" luz_azul
```

Salida:

```text
El script se llama: ./scripts/argumentos.sh
Primer argumento: Chlorella vulgaris
Segundo argumento: luz_azul
Numero de argumentos: 2
Todos los argumentos: Chlorella vulgaris luz_azul
```

Con las comillas, `$#` vale `2`: `Chlorella vulgaris` contó
como un solo argumento y llegó entero a `$1`. Sin las
comillas, la shell parte el texto por el espacio y el script
recibe tres argumentos:

```bash
./scripts/argumentos.sh Chlorella vulgaris luz_azul
```

Salida:

```text
El script se llama: ./scripts/argumentos.sh
Primer argumento: Chlorella
Segundo argumento: vulgaris
Numero de argumentos: 3
Todos los argumentos: Chlorella vulgaris luz_azul
```

Sin las comillas, `$1` vale solo `Chlorella`, `$2` vale
`vulgaris` y `luz_azul` pasó a ser `$3`. El valor de `$@`
se ve igual en los dos casos, porque `$@` junta todos los
argumentos con espacios, pero `$#` dice la verdad: con
comillas son 2 argumentos y sin comillas son 3. La regla es la
misma que se vio en la lección 07 con las variables: cuando un
valor lleva espacios, se escribe entre comillas dobles.

## 5. Un script útil para los datos del experimento

Los tres comandos de la sección 1 quedan guardados en el
script `resumen-muestras.sh`, que recibe el archivo de datos
como primer argumento (`$1`):

```bash
cat > scripts/resumen-muestras.sh << 'EOF'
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
chmod +x scripts/resumen-muestras.sh
```

Fíjate en que `$1` va entre comillas dobles, `"$1"`, en los dos
comandos que lo usan. Las comillas protegen el nombre del
archivo por si algún día lleva un espacio, como se vio en la
lección 07. El comando `wc -l < "$1"` cuenta las líneas del
archivo que llega en `$1`, y `grep -c luz_azul "$1"` cuenta
cuántas de esas líneas tienen `luz_azul`, como se vio en la
lección 05. Corre el script con el archivo de *Chlorella*:

```bash
./scripts/resumen-muestras.sh datos/muestras.txt
```

Salida:

```text
Archivo: datos/muestras.txt
Lineas:
6
Muestras con luz azul:
2
```

El archivo tiene 6 líneas y 2 muestras de luz azul. Ahora
corre el mismo script, sin cambiarlo, con el archivo de
*Scenedesmus*:

```bash
./scripts/resumen-muestras.sh datos/muestras-scenedesmus.txt
```

Salida:

```text
Archivo: datos/muestras-scenedesmus.txt
Lineas:
4
Muestras con luz azul:
1
```

El mismo script, con otro argumento, resume otro archivo: 4
líneas y 1 muestra de luz azul. Esa es la ventaja de los
argumentos: el script no cambia, solo cambia el dato que se le
pasa. Si el experimento crece y llega un archivo con 50
muestras, el mismo script lo resume sin escribir nada nuevo.

### Contar cualquier tratamiento, con dos argumentos

El script anterior solo cuenta la luz azul, porque el
tratamiento está escrito dentro del script. Para contar
cualquier tratamiento, el tratamiento también tiene que llegar
como argumento. Crea `contar-tratamiento.sh`, que recibe el
archivo como `$1` y el tratamiento como `$2`:

```bash
cat > scripts/contar-tratamiento.sh << 'EOF'
#!/bin/bash
# Este script cuenta cuántas líneas del archivo $1 tienen
# el tratamiento $2. El archivo y el tratamiento se pasan
# como argumentos al correr el script.
echo "Archivo: $1"
echo "Tratamiento: $2"
grep -c "$2" "$1"
EOF
chmod +x scripts/contar-tratamiento.sh
```

El comando `grep -c "$2" "$1"` busca el tratamiento que llega
en `$2` dentro del archivo que llega en `$1`, y cuenta cuántas
líneas lo tienen. Corre el script con los tres tratamientos del
archivo de *Chlorella*:

```bash
./scripts/contar-tratamiento.sh datos/muestras.txt luz_azul
```

Salida:

```text
Archivo: datos/muestras.txt
Tratamiento: luz_azul
2
```

```bash
./scripts/contar-tratamiento.sh datos/muestras.txt control
```

Salida:

```text
Archivo: datos/muestras.txt
Tratamiento: control
2
```

```bash
./scripts/contar-tratamiento.sh datos/muestras.txt luz_roja
```

Salida:

```text
Archivo: datos/muestras.txt
Tratamiento: luz_roja
1
```

En el archivo de *Chlorella* hay 2 muestras de luz azul, 2 de
control y 1 de luz roja, que son las 5 muestras del archivo.
El script es el mismo en los tres casos: solo cambian los
argumentos. Con un solo script se cuentan todos los
tratamientos de todos los archivos, sin escribir el comando de
nuevo cada vez.

## 6. Comentarios y variables dentro de un script

Las líneas que empiezan por `#` son comentarios: la shell las
salta y no las ejecuta. En `saludar.sh`, las dos líneas de
comentario explican qué recibe el script y en qué orden. Los
comentarios no cambian lo que hace el script, pero hacen que
se entienda sin tener que leer cada comando. Conviene escribir
al principio de cada script un comentario corto que diga qué
hace y qué argumentos recibe, como hacen los scripts de esta
lección.

Las variables también funcionan dentro de un script, igual que
en la terminal: se crean con `nombre=valor` y se leen con
`$nombre`, como se vio en la lección 07. Pero hay algo que no
hay que olvidar: un script corre en una shell hija, y lo que
cambia dentro de una shell hija no afecta a la shell que la
llamó, como se vio en la lección 07, sección 5. Guarda la
especie en una variable en la terminal:

```bash
ESPECIE="Chlorella vulgaris"
echo "Antes del script, la variable vale: [$ESPECIE]"
```

Salida:

```text
Antes del script, la variable vale: [Chlorella vulgaris]
```

Ahora corre un comando que cambia esa variable dentro de una
shell hija, como hace un script al ejecutarse:

```bash
bash -c 'ESPECIE="Scenedesmus acutus"'
echo "Despues del script, la variable sigue valiendo: [$ESPECIE]"
```

Salida:

```text
Despues del script, la variable sigue valiendo: [Chlorella vulgaris]
```

La hija cambió su copia a *Scenedesmus acutus*, pero al
cerrarse, su copia se perdió y la terminal sigue guardando
*Chlorella vulgaris*. Por eso, si un script guarda un
resultado en una variable, ese resultado se pierde al terminar
el script. Para que el resultado quede guardado, el script
tiene que escribirlo en un archivo, con `>` o con `>>`, como
se vio en la lección 06, o escribirlo en la pantalla con
`echo`, para que quien corre el script lo lea. Los scripts de
esta lección escriben sus resultados en la pantalla con
`echo`, y en la lección 09 se verá cómo guardarlos en
archivos desde dentro de un script.

## 7. El código de salida de un script

Un script termina con un código de salida, igual que un
comando: `0` si terminó bien y otro número si algo falló, como
se vio en la lección 04. El código de salida de un script es el
código del último comando que ejecutó, y se lee con `$?`,
como se vio en la lección 07. Corre el script de resumen y
mira su código de salida:

```bash
./scripts/resumen-muestras.sh datos/muestras.txt > /dev/null
echo "Codigo de salida: $?"
```

Salida:

```text
Codigo de salida: 0
```

La salida del script fue a `/dev/null`, como se vio en la
lección 06, y solo queda el código `0`, que dice que terminó
bien. Un script también puede elegir su propio código de
salida con la orden `exit`, seguida del número que se quiere.
Crea `codigo.sh`, que termina con el código que se le pasa
como primer argumento:

```bash
cat > scripts/codigo.sh << 'EOF'
#!/bin/bash
# Este script termina con el código de salida que se pasa
# como primer argumento ($1). Sirve para practicar cómo se
# lee el código de salida de un script con $?.
exit "$1"
EOF
chmod +x scripts/codigo.sh
```

Corre el script con el código `3` y lee su código de salida:

```bash
./scripts/codigo.sh 3
echo "Codigo de salida: $?"
```

Salida:

```text
Codigo de salida: 3
```

El script terminó con el código `3`, porque `exit "$1"`
terminó el script con el valor que llegó en `$1`. Y con el
código `0`, el script termina bien:

```bash
./scripts/codigo.sh 0
echo "Codigo de salida: $?"
```

Salida:

```text
Codigo de salida: 0
```

El código de salida sirve para que un script diga si lo que
hizo terminó bien o no, y para que otro script o la terminal
puedan decidir qué hacer según ese código. En la lección 09 se
verá cómo decidir con `if` según el código de salida de un
comando. Por ahora, basta saber que `exit` elige el código con
el que termina el script, y que si no se escribe `exit`, el
script termina con el código de su último comando.

## 8. El script `primer-script.sh`

El archivo `primer-script.sh`, que acompaña a esta lección,
reúne todo lo aprendido en un solo script: crea la estructura
de carpetas, genera los archivos de ejemplo con datos del
experimento con *Chlorella vulgaris* y con *Scenedesmus
acutus*, crea los scripts `saludar.sh`, `argumentos.sh`,
`resumen-muestras.sh`, `contar-tratamiento.sh` y `codigo.sh`,
corre el primer script con `bash` y con `./` después de
`chmod +x`, muestra los argumentos con dos, con tres y sin
argumentos, muestra la diferencia entre un argumento con
espacios entre comillas y sin comillas, resume los dos archivos
de muestras, cuenta los tres tratamientos y muestra los códigos
de salida.

Para ejecutarlo, entra a la carpeta donde guardaste el script
y ejecútalo con `bash` (el script entra solo a tu carpeta de
usuario, así que funciona sin importar desde dónde lo llames):

```bash
bash primer-script.sh
```

El script solo trabaja dentro de la carpeta de práctica de tu
carpeta de usuario, `~/practica-batch`, la misma de esta
lección. No toca ningún otro archivo de la computadora, salvo
las variables de su propia shell hija, que se pierden al
terminar. Además, se puede ejecutar dos veces seguidas: vuelve
a generar sus archivos de ejemplo sin borrar el trabajo que
tú hayas guardado dentro de `practica-batch`.

Salida de `bash primer-script.sh`:

```text
Primer script, corrido con bash:
Hola, Ana
Tu tratamiento es luz_azul
Primer script, corrido con ./ despues de chmod +x:
Hola, Ana
Tu tratamiento es luz_azul
Argumentos del script, con dos argumentos:
El script se llama: ./scripts/argumentos.sh
Primer argumento: Ana
Segundo argumento: luz_azul
Numero de argumentos: 2
Todos los argumentos: Ana luz_azul
Argumentos del script, con tres argumentos:
El script se llama: ./scripts/argumentos.sh
Primer argumento: Ana
Segundo argumento: luz_azul
Numero de argumentos: 3
Todos los argumentos: Ana luz_azul 0.68
Argumentos del script, sin argumentos:
El script se llama: ./scripts/argumentos.sh
Primer argumento: 
Segundo argumento: 
Numero de argumentos: 0
Todos los argumentos: 
Un argumento con espacios, entre comillas, cuenta como uno solo:
El script se llama: ./scripts/argumentos.sh
Primer argumento: Chlorella vulgaris
Segundo argumento: luz_azul
Numero de argumentos: 2
Todos los argumentos: Chlorella vulgaris luz_azul
El mismo argumento, sin comillas, cuenta como dos:
El script se llama: ./scripts/argumentos.sh
Primer argumento: Chlorella
Segundo argumento: vulgaris
Numero de argumentos: 3
Todos los argumentos: Chlorella vulgaris luz_azul
Resumen del archivo muestras.txt:
Archivo: datos/muestras.txt
Lineas:
6
Muestras con luz azul:
2
Resumen del archivo muestras-scenedesmus.txt:
Archivo: datos/muestras-scenedesmus.txt
Lineas:
4
Muestras con luz azul:
1
Muestras con luz azul en muestras.txt:
Archivo: datos/muestras.txt
Tratamiento: luz_azul
2
Muestras con control en muestras.txt:
Archivo: datos/muestras.txt
Tratamiento: control
2
Muestras con luz roja en muestras.txt:
Archivo: datos/muestras.txt
Tratamiento: luz_roja
1
Variables dentro de un script:
Antes del script, la variable vale: [Chlorella vulgaris]
Despues del script, la variable sigue valiendo: [Chlorella vulgaris]
Codigo de salida de un script que termina bien:
Codigo de salida: 0
Codigo de salida de codigo.sh 3:
Codigo de salida: 3
Codigo de salida de codigo.sh 0:
Codigo de salida: 0
```

El script también funciona con `sh`:

```bash
sh primer-script.sh
```

La salida es idéntica con `bash` y con `sh`, y es idéntica
cada vez que se ejecuta. Eso se comprobó ejecutando el script
varias veces seguidas con los dos intérpretes.

Lee el script línea por línea y fíjate en los comentarios:
cada paso explica directamente lo que hace el comando que
sigue. En los pasos en los que un comando termina con un
código distinto de cero, como `codigo.sh 3`, el script guarda
el código en una variable, para que el script no se detenga a
la mitad. Eso pasa porque el script empieza con `set -e`, que
detiene el script cuando un comando falla, como se vio en la
lección 04.

## Ejercicios

Haz estos ejercicios dentro de `practica-batch`, después de
haber ejecutado el script de la sección 8. Primero entra a la
carpeta de práctica:

```bash
cd ~/practica-batch
```

### Ejercicio 1: un script que se despide

Crea un script llamado `despedir.sh` que se despida de la
persona cuyo nombre llega como primer argumento (`$1`), dale
permiso de ejecución con `chmod +x` y córrelo con `./`:

```bash
cat > scripts/despedir.sh << 'EOF'
#!/bin/bash
# Este script se despide de la persona cuyo nombre llega
# como primer argumento ($1).
echo "Adios, $1"
EOF
chmod +x scripts/despedir.sh
./scripts/despedir.sh Ana
```

Resultado esperado:

```text
Adios, Ana
```

El script es igual que `saludar.sh`, pero con un solo
argumento y un solo `echo`. Si lo corres sin argumento,
`$1` vale vacío y la despedida queda sin nombre, como pasó
con `saludar.sh` en la sección 2.

### Ejercicio 2: contar las líneas de cualquier archivo

Crea un script llamado `contar.sh` que reciba un archivo como
primer argumento (`$1`) y cuente sus líneas con `wc -l`, y
córrelo con los archivos `lecturas.txt` y `registro.txt`:

```bash
cat > scripts/contar.sh << 'EOF'
#!/bin/bash
# Este script cuenta las líneas del archivo que se pasa como
# primer argumento ($1).
echo "Archivo: $1"
echo "Lineas:"
wc -l < "$1"
EOF
chmod +x scripts/contar.sh
./scripts/contar.sh datos/lecturas.txt
./scripts/contar.sh datos/registro.txt
```

Resultado esperado:

```text
Archivo: datos/lecturas.txt
Lineas:
11
Archivo: datos/registro.txt
Lineas:
8
```

El archivo de lecturas tiene 11 líneas (el encabezado y 10
lecturas) y el registro tiene 8 líneas (una por cada apunte
del día). El mismo script cuenta las líneas de cualquier
archivo: solo cambia el argumento.

### Ejercicio 3: contar los tratamientos de *Scenedesmus*

Usa el script `contar-tratamiento.sh` de la sección 5 con el
archivo de *Scenedesmus acutus* y los tratamientos `luz_roja`
y `luz_azul`:

```bash
./scripts/contar-tratamiento.sh datos/muestras-scenedesmus.txt luz_roja
./scripts/contar-tratamiento.sh datos/muestras-scenedesmus.txt luz_azul
```

Resultado esperado:

```text
Archivo: datos/muestras-scenedesmus.txt
Tratamiento: luz_roja
1
Archivo: datos/muestras-scenedesmus.txt
Tratamiento: luz_azul
1
```

En el archivo de *Scenedesmus* hay 1 muestra de luz roja y 1
de luz azul. El script es el mismo de la sección 5: solo
cambiaron los argumentos.

## Ayuda de los comandos

Cada comando trae su propia ayuda con la opción `--help`. Por
ejemplo, `bash --help` muestra cómo se usa bash y qué opciones
tiene. Sus primeras líneas son:

```text
GNU bash, version 5.2.21(1)-release-(x86_64-pc-linux-gnu)
Usage:	bash [GNU long option] [option] ...
	bash [GNU long option] [option] script-file ...
GNU long options:
	--debug
```

La versión de bash cambia de una computadora a otra, así que en
la tuya el número de versión será distinto. Para `exit`, que
es una orden propia de la shell y no un comando aparte, la
ayuda se consulta con `help exit` en bash. Sus primeras líneas
son:

```text
exit: exit [n]
    Exit the shell.
    
    Exits the shell with a status of N.  If N is omitted, the exit status
    is that of the last command executed.
```

La frase está en inglés: "Exits the shell with a status of N",
"termina la shell con el código N". Para `$0`, `$1`, `$#` y
`$@`, que también son parte de la shell, la ayuda está en el
manual de bash, que se consulta con `man bash` en la terminal.
En zsh, la ayuda de las órdenes propias de la shell está en el
manual de la shell.

## Qué aprendimos

- Un script es un archivo de texto con comandos en orden, que
  la shell ejecuta uno tras otro. Su primera línea es el
  shebang, `#!/bin/bash`, que dice con qué programa se ejecuta
  el archivo. Las líneas que empiezan por `#` son comentarios:
  la shell las salta y solo sirven para explicar el código.
- Un script se corre de dos formas: con el intérprete, `bash
  script.sh`, que no necesita permiso de ejecución ni shebang,
  y como comando, `./script.sh`, que necesita las dos cosas.
  El permiso de ejecución se da con `chmod +x` y se ve con
  `ls -l` como una `x` en los permisos. Sin el permiso, la
  shell dice "Permission denied" y termina con el código 126.
  Sin `./`, la shell busca el script en el `$PATH`, no lo
  encuentra y dice "command not found", con el código 127.
- Un script recibe datos por sus argumentos, y los lee con los
  parámetros posicionales: `$0` es el nombre del propio script,
  `$1` es el primer argumento, `$2` es el segundo, `$#` es
  cuántos argumentos recibió y `$@` son todos los argumentos
  juntos. Un argumento que no se pasa vale vacío. Un argumento
  con espacios, entre comillas dobles, cuenta como uno solo;
  sin comillas, la shell lo parte por el espacio y cuenta como
  varios.
- Con los argumentos, el mismo script sirve para datos
  distintos sin cambiarlo: `resumen-muestras.sh` resume
  cualquier archivo de muestras y `contar-tratamiento.sh`
  cuenta cualquier tratamiento en cualquier archivo. El
  argumento se escribe entre comillas dobles, `"$1"`, para que
  el nombre del archivo no se parta si lleva un espacio.
- Las variables funcionan dentro de un script, igual que en la
  terminal, pero un script corre en una shell hija: lo que
  cambia dentro del script se pierde al terminar. Para que un
  resultado quede guardado, el script tiene que escribirlo en
  un archivo con `>` o con `>>`, o escribirlo en la pantalla
  con `echo`.
- Un script termina con un código de salida: el código de su
  último comando, o el número que se elige con `exit`. El
  código se lee con `$?`: `0` si terminó bien y otro número si
  algo falló. Con `exit "$1"`, un script termina con el código
  que se le pasa como primer argumento.
- El script `primer-script.sh` reúne todo esto: crea la
  estructura, genera los archivos de ejemplo con datos del
  experimento con *Chlorella vulgaris* y con *Scenedesmus
  acutus*, crea los scripts `saludar.sh`, `argumentos.sh`,
  `resumen-muestras.sh`, `contar-tratamiento.sh` y `codigo.sh`,
  corre el primer script con `bash` y con `./` después de
  `chmod +x`, muestra los argumentos con dos, con tres y sin
  argumentos, muestra la diferencia entre un argumento con
  espacios entre comillas y sin comillas, resume los dos
  archivos de muestras, cuenta los tres tratamientos y muestra
  los códigos de salida. En los pasos en los que un comando
  termina con un código distinto de cero, el script guarda el
  código en una variable, para que `set -e` no lo detenga a la
  mitad.
