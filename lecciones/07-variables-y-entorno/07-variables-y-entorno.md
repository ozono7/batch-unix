# Autor: Dr. José Juan Torres Martínez
# Docente de Ciencias Químicas
# Universidad Autónoma de San Luis Potosí (UASLP)
# México
#
# Material académico para estudiantes
# Repositorio batch-unix — Lección 07: Variables y entorno

# Lección 07: Variables y entorno

En esta lección vas a guardar valores en variables, usarlos dentro
de comandos, entender qué es `$PATH` y por qué la shell encuentra
unos comandos y otros no, pasar valores a otros comandos con
`export` y guardar tu configuración en `.bashrc` o en `.zshrc`,
según tu shell. Al terminar sabrás guardar un valor en una
variable y usarlo en un comando, añadir una carpeta al `$PATH` y
guardar tu configuración para que se cargue cada vez que abras
la terminal.

Todo lo que hagas aquí ocurre dentro de la carpeta de práctica
`~/practica-batch`, la misma de las lecciones 02, 03, 04, 05 y 06,
así que puedes equivocarte sin riesgo: nada de lo que cambies
aquí afecta al resto de tu computadora. La única excepción es
la sección 8, donde se edita el archivo de configuración de la
shell: ahí se explica primero cómo hacer una copia de respaldo.

Primero, algunas palabras que usaremos en toda la lección:

- **Variable**: un nombre al que la shell le guarda un valor,
  para usarlo después sin escribirlo de nuevo. Por ejemplo, la
  variable `ESPECIE` puede guardar `Chlorella vulgaris`, y cada
  vez que se escribe `$ESPECIE`, la shell lo sustituye por ese
  valor.
- **Valor**: lo que guarda una variable. Casi siempre es texto:
  un nombre, una ruta, un número o una palabra. La shell guarda
  los números como texto, y solo los trata como números cuando
  se hace aritmética con `$(( ))`, como se ve en la sección 3.
- **Asignación**: darle un valor a una variable, escribiendo
  `nombre=valor`. La asignación no lleva espacios alrededor del
  signo `=`, como se ve en la sección 1.
- **Sustitución**: lo que hace la shell cuando encuentra
  `$nombre` en un comando: lo cambia por el valor guardado en
  la variable `nombre`, antes de ejecutar el comando.
- **Variable de entorno**: una variable que la shell le pasa a
  los comandos que ejecuta, para que esos comandos también
  puedan leerla. Una variable se vuelve variable de entorno con
  `export`, como se ve en la sección 5. En inglés se llama
  *environment variable*.
- **Entorno**: el conjunto de las variables de entorno que tiene
  una shell en un momento dado. Cada comando que se ejecuta
  recibe una copia del entorno de la shell que lo llamó.
- **Shell hija**: una shell que se abre desde otra shell. Por
  ejemplo, cuando se ejecuta `bash -c 'comando'`, se abre una
  shell hija que ejecuta ese comando y después se cierra. La
  shell desde la que se abrió es la **shell padre**. La hija
  recibe una copia del entorno del padre, pero lo que la hija
  cambia no afecta al padre.
- **Subshell**: una shell hija que se abre entre paréntesis,
  `( comandos )`, para ejecutar unos comandos aparte. Lo que
  cambia dentro de una subshell, como el valor de una variable
  o del `$PATH`, no afecta a la shell que la abrió.
- **`$PATH`**: una variable de entorno que guarda la lista de
  carpetas donde la shell busca los comandos que se escriben
  por su nombre, como `ls` o `grep`. Las carpetas van separadas
  por dos puntos (`:`). Cuando escribes `ls`, la shell recorre
  esas carpetas en orden hasta encontrar un archivo ejecutable
  llamado `ls`.
- **Archivo de configuración**: un archivo de texto en la
  carpeta de usuario, como `.bashrc` o `.zshrc`, donde se
  guardan las variables, las líneas del `$PATH` y los atajos
  que se quieren tener en cada terminal nueva. La shell lo lee
  sola cada vez que se abre una terminal.
- **Alias**: un nombre corto que se define para un comando más
  largo. Por ejemplo, `alias ll="ls -l"` hace que escribir `ll`
  sea lo mismo que escribir `ls -l`. Los alias se guardan en el
  archivo de configuración, para tenerlos en cada terminal.

## 0. Antes de empezar

Entra a la carpeta de práctica:

```bash
cd ~/practica-batch
```

En esta lección se usan los archivos de datos de las lecciones
anteriores (`muestras.txt`, `lecturas.txt`, `notas.txt`,
`registro.txt` y `tratamientos.txt`). Si no los tienes, el
script de la sección 9 los crea todos de nuevo. Los comandos
nuevos de esta lección, `saluda.sh` y `hola.sh`, se crean en
las secciones 6 y 7 y en los ejercicios, dentro de
`practica-batch`.

Tres avisos sobre las salidas de esta lección. Primero: varios
valores dependen de la computadora, así que en la tuya serán
distintos de los que se muestran aquí. La carpeta de usuario
(`$HOME`) en una Mac es `/Users/tu-nombre` y en Ubuntu es
`/home/tu-nombre`; el nombre del equipo (`$HOSTNAME`) es el
nombre que tiene tu computadora; y la lista de carpetas del
`$PATH` es distinta en cada sistema. Lo que importa es la
forma de cada salida, no los valores exactos. Segundo: los
mensajes de error aparecen en inglés, porque la computadora
donde se preparó está configurada con el idioma en inglés. En
una Mac configurada en español, los mismos mensajes aparecen
en español, por ejemplo "orden no encontrada" en lugar de
"command not found". Tercero: la shell de esta computadora es
bash, así que los mensajes de error empiezan por `bash:`. En
una Mac, la shell habitual es zsh, y los mismos errores
empiezan por `zsh:` y se escriben de otra forma, por ejemplo
`zsh: command not found: saluda.sh` en lugar de `bash:
saluda.sh: command not found`.

## 1. Guardar un valor en una variable

Una variable se crea con una asignación, `nombre=valor`, sin
espacios alrededor del signo `=`. Para usar su valor se escribe
el nombre con un signo `$` delante: `$nombre`. Guarda la
especie del experimento en una variable:

```bash
ESPECIE="Chlorella vulgaris"
```

El comando no muestra nada: la asignación solo guarda el
valor. Para verlo, se usa `echo` con el nombre de la variable:

```bash
echo "$ESPECIE"
```

Salida:

```text
Chlorella vulgaris
```

Las comillas dobles alrededor de `$ESPECIE` no cambian el
resultado aquí, pero conviene ponerlas siempre, como se explica
en la sección 2. El valor lleva comillas en la asignación
porque tiene un espacio: sin comillas, la shell tomaría solo
la primera palabra. Guarda el tratamiento y la densidad óptica
en otras dos variables, y úsalas en un mismo texto:

```bash
TRATAMIENTO=luz_azul
OD=0.68
echo "La muestra es de $ESPECIE con $TRATAMIENTO y OD680 de $OD"
```

Salida:

```text
La muestra es de Chlorella vulgaris con luz_azul y OD680 de 0.68
```

La shell sustituyó `$ESPECIE` por `Chlorella vulgaris`,
`$TRATAMIENTO` por `luz_azul` y `$OD` por `0.68`, antes de
que `echo` escribiera el texto. La variable guarda el valor
hasta que se le asigne otro valor o se cierre la terminal.

### La asignación no lleva espacios

Si se ponen espacios alrededor del `=`, la shell no entiende
la asignación y trata el nombre como si fuera un comando:

```bash
ESPECIE = "Chlorella vulgaris"
```

Salida:

```text
bash: ESPECIE: command not found
```

La shell intentó ejecutar un comando llamado `ESPECIE`, porque
al ver el espacio después de `ESPECIE`, ya no lo leyó como una
asignación. La variable no cambió: sigue guardando el valor
anterior, como se comprueba leyéndola:

```bash
echo "$ESPECIE"
```

Salida:

```text
Chlorella vulgaris
```

El comando que falló no tocó la variable. La regla es:
`nombre=valor`, sin espacios ni antes ni después del `=`.

### El nombre de una variable

El nombre de una variable solo puede tener letras, números y
guiones bajos (`_`), y no puede empezar por un número. Por
eso se usan nombres en mayúsculas para las variables propias,
como `ESPECIE` o `TRATAMIENTO`, y con guion bajo para separar
palabras, como `MI_MUESTRA`. Un nombre que empieza por un
número no es válido:

```bash
1MUESTRA=M01
```

Salida:

```text
bash: 1MUESTRA=M01: command not found
```

La shell tampoco lo leyó como una asignación, porque el nombre
no es válido, y trató toda la línea como un comando. En
cambio, este nombre sí es válido:

```bash
MI_MUESTRA=M01
echo "$MI_MUESTRA"
```

Salida:

```text
M01
```

## 2. Comillas dobles, comillas simples y llaves

Las comillas deciden si la shell sustituye las variables o no.
Con comillas dobles, `$nombre` se sustituye por su valor. Con
comillas simples, el texto queda tal cual se escribió, y
`$nombre` se queda como `$nombre`. Prueba las dos con la
variable `TRATAMIENTO`, que guarda `luz_azul`:

```bash
echo "Tratamiento: $TRATAMIENTO"
```

Salida:

```text
Tratamiento: luz_azul
```

```bash
echo 'Tratamiento: $TRATAMIENTO'
```

Salida:

```text
Tratamiento: $TRATAMIENTO
```

Con comillas dobles, la shell sustituyó `$TRATAMIENTO` por
`luz_azul`. Con comillas simples, no sustituyó nada y el texto
salió tal cual. Por eso las comillas dobles se usan cuando el
texto lleva variables, y las comillas simples cuando se quiere
que el texto salga exactamente como se escribió. Esta
diferencia ya se usó en las lecciones anteriores sin
explicarla: en los scripts, los bloques `cat << 'EOF'` llevan
`'EOF'` entre comillas simples justo para que la shell no
sustituya nada de lo que hay dentro.

### Armar un nombre de archivo con una variable

Una variable sirve para armar nombres de archivo. Guarda en
`ARCHIVO` el nombre de un archivo con el tratamiento:

```bash
ARCHIVO="muestras-$TRATAMIENTO.txt"
echo "$ARCHIVO"
```

Salida:

```text
muestras-luz_azul.txt
```

La shell sustituyó `$TRATAMIENTO` dentro del texto y el
nombre quedó armado. Pero hay un caso en el que la sustitución
falla: cuando justo detrás de la variable viene un texto que
parece parte del nombre. Prueba a añadir `2026` detrás de la
variable, sin separación:

```bash
echo "sin llaves: [$TRATAMIENTO2026]"
```

Salida:

```text
sin llaves: []
```

La shell buscó una variable llamada `TRATAMIENTO2026`, que no
existe, y la sustituyó por nada: una variable que no existe
vale vacío. Para decirle a la shell dónde termina el nombre de
la variable, se escribe entre llaves: `${TRATAMIENTO}`:

```bash
echo "con llaves: [${TRATAMIENTO}2026]"
```

Salida:

```text
con llaves: [luz_azul2026]
```

Con las llaves, la shell entendió que la variable es
`TRATAMIENTO` y que `2026` es texto que va detrás. Los
corchetes `[` y `]` no forman parte del comando: solo se
pusieron para que se vea que el valor vacío no deja ni un
espacio. La regla es: cuando detrás de una variable viene una
letra, un número o un guion bajo, se escribe `${nombre}`.

## 3. Aritmética sencilla y borrar una variable

La shell guarda los números como texto. Para calcular con
ellos se usa `$(( ))`, que es la aritmética de la shell. Lo
que hay dentro de `$(( ))` se calcula y el resultado sustituye
a toda la expresión. Suma 1 a la variable `N`, que guarda 5:

```bash
N=5
echo $((N + 1))
```

Salida:

```text
6
```

Dentro de `$(( ))` no hace falta poner `$` delante de las
variables: la shell ya sabe que `N` es una variable. Guarda
el resultado de una multiplicación en otra variable:

```bash
MUESTRAS=5
TOTAL=$((MUESTRAS * 2))
echo "$TOTAL"
```

Salida:

```text
10
```

Son 5 muestras por 2 repeticiones: 10 mediciones en total. La
aritmética de `$(( ))` solo trabaja con números enteros: no
sirve para decimales como `0.68`. Para decimales se usa una
herramienta como `awk`, que se verá en la lección 10.

### Borrar una variable con `unset`

El comando `unset` borra una variable. Después de borrarla,
la variable vale vacío, como si nunca se hubiera creado:

```bash
TEMPORAL=prueba
echo "[$TEMPORAL]"
```

Salida:

```text
[prueba]
```

```bash
unset TEMPORAL
echo "[$TEMPORAL]"
```

Salida:

```text
[]
```

Antes de `unset`, la variable guardaba `prueba`. Después de
`unset`, vale vacío. `unset` se usa para quitar variables que
ya no hacen falta, y para asegurarse de que una variable no
guarda un valor viejo antes de volver a usarla.

## 4. Variables que ya existen

La shell ya trae varias variables definidas, con información
de la sesión. Las más usadas son `HOME`, `PWD`, `SHELL` y
`HOSTNAME`, y el código de salida `$?`, que se vio en la
lección 04. También existe `USER`, que guarda el nombre de
usuario, aunque en algunas computadoras puede aparecer vacía.

`HOME` guarda la carpeta de usuario, la carpeta donde viven
los archivos propios. `PWD` guarda la carpeta actual, la
misma que muestra `pwd`, como se vio en la lección 02.
`SHELL` guarda la shell que se está usando. `HOSTNAME`
guarda el nombre del equipo. Míralas:

```bash
echo "$HOME"
```

Salida:

```text
/home/hatch
```

```bash
echo "$PWD"
```

Salida:

```text
/home/hatch/practica-batch
```

```bash
echo "$SHELL"
```

Salida:

```text
/bin/bash
```

```bash
echo "$HOSTNAME"
```

Salida:

```text
htch-runtime
```

La carpeta de usuario es `/home/hatch`, la carpeta actual es
`practica-batch` dentro de ella, la shell es `/bin/bash` y el
nombre del equipo es `htch-runtime`. En tu computadora, los
cuatro valores serán distintos: tu carpeta de usuario, tu
carpeta actual, tu shell y el nombre de tu equipo. En una Mac,
la carpeta de usuario es `/Users/tu-nombre` y la shell
habitual es `/bin/zsh`, así que `echo "$SHELL"` mostrará
`/bin/zsh` en lugar de `/bin/bash`.

### El código de salida `$?`

La variable `$?` guarda el código de salida del último
comando, como se vio en la lección 04: `0` si terminó bien y
otro número si algo falló. Después de un comando que termina
bien, vale `0`:

```bash
true; echo $?
```

Salida:

```text
0
```

El comando `true` no hace nada y siempre termina bien, así que
`$?` vale `0`. Después de una búsqueda sin resultados, `grep`
termina con código `1`, como se vio en la lección 05. Busca
`Scenedesmus` en las muestras, que solo tienen *Chlorella*:

```bash
grep "Scenedesmus" datos/muestras.txt > /dev/null 2>&1; echo $?
```

Salida:

```text
1
```

La salida de `grep` fue a `/dev/null`, como se vio en la
lección 06, y solo queda el código `1`, que dice que no
encontró nada. Hay que leer `$?` justo después del comando,
porque cada comando que se ejecuta lo cambia: el propio `echo`
lo pone a `0` al terminar bien.

## 5. Variables de entorno y `export`

Una variable normal solo existe dentro de su shell. Cuando
esa shell ejecuta un comando, el comando corre en una shell
hija, y la hija no ve las variables del padre, salvo que el
padre las haya marcado con `export`. `export` convierte una
variable en variable de entorno: la shell la pasa a sus hijas
dentro del entorno.

Prueba primero sin `export`. La variable `ESPECIE` ya guarda
`Chlorella vulgaris` desde la sección 1. Pregúntale a una
shell hija, con `bash -c`, cuánto vale:

```bash
bash -c 'echo "hija sin export: [$ESPECIE]"'
```

Salida:

```text
hija sin export: []
```

La hija ve la variable vacía: el padre no se la pasó. Las
comillas simples son importantes aquí: con comillas simples,
`$ESPECIE` no se sustituye en el padre y llega tal cual a la
hija, que es la que lo lee. Con comillas dobles, el padre lo
sustituiría antes y la prueba no valdría. Ahora exporta la
variable y vuelve a preguntar:

```bash
export ESPECIE
bash -c 'echo "hija con export: [$ESPECIE]"'
```

Salida:

```text
hija con export: [Chlorella vulgaris]
```

Esta vez la hija sí ve el valor, porque `export ESPECIE` la
puso en el entorno. También se puede asignar y exportar en un
solo paso: `export ESPECIE="Chlorella vulgaris"`.

### Lo que cambia la hija no afecta al padre

La hija recibe una copia del entorno, no el entorno mismo.
Si la hija cambia la variable, el padre sigue con su valor:

```bash
bash -c 'ESPECIE="Scenedesmus acutus"'
echo "padre despues: [$ESPECIE]"
```

Salida:

```text
padre despues: [Chlorella vulgaris]
```

La hija cambió su copia a *Scenedesmus acutus*, pero al
cerrarse, su copia se perdió y el padre sigue guardando
*Chlorella vulgaris*. La información solo viaja del padre a
la hija, nunca al revés. Por eso, cuando un script cambia una
variable o el `$PATH`, esos cambios se pierden al terminar el
script: el script corre en una shell hija.

### Ver el entorno con `env` y `printenv`

El comando `env` muestra todas las variables de entorno, y
`printenv` muestra el valor de la variable que se le pide. Con
`grep` se busca una variable concreta dentro de la lista, como
se vio en la lección 05. Mira si `HOME` está en el entorno:

```bash
env | grep '^HOME='
```

Salida:

```text
HOME=/home/hatch
```

El `^` al principio del patrón dice que `HOME=` tiene que
estar al principio de la línea, para que no aparezcan otras
variables que contengan esas letras. `HOME` está en el
entorno, así que todos los comandos la ven. Lo mismo se
comprueba con `printenv`:

```bash
printenv HOME
```

Salida:

```text
/home/hatch
```

Y la variable `ESPECIE`, que se exportó antes, también está
en el entorno:

```bash
env | grep '^ESPECIE='
```

Salida:

```text
ESPECIE=Chlorella vulgaris
```

En cambio, una variable sin exportar no aparece en `env`:
solo existe dentro de su shell. No conviene mostrar el
entorno entero con `env` sin filtrar, porque la lista es
larga y cambia de una computadora a otra; se busca siempre la
variable concreta con `grep`.

## 6. Qué es `$PATH` y cómo la shell busca los comandos

Cuando se escribe un comando por su nombre, como `ls`, la
shell no lo busca en toda la computadora: lo busca solo en
las carpetas de la lista que guarda la variable de entorno
`PATH`. Las carpetas van separadas por dos puntos (`:`) y se
recorren en orden, de izquierda a derecha. En cuanto la shell
encuentra un archivo ejecutable con ese nombre, lo ejecuta y
deja de buscar.

La lista completa de carpetas cambia de una computadora a
otra, así que aquí se muestra su forma con una lista corta y
fija, dentro de una subshell. Los paréntesis abren una
subshell: lo que se cambia dentro de ella no afecta a la
shell actual, así que el `$PATH` de verdad no se toca:

```bash
( PATH="/usr/local/bin:/usr/bin:/bin"; echo "$PATH" | tr ':' '\n' )
```

Salida:

```text
/usr/local/bin
/usr/bin
/bin
```

La lista tiene tres carpetas: `/usr/local/bin`, `/usr/bin` y
`/bin`. El comando `tr ':' '\n'`, que se vio en la lección
05, cambió cada `:` por un salto de línea, para que cada
carpeta salga en su propia línea. Si escribes `echo "$PATH"`
tal cual, verás la lista completa de tu computadora, en una
sola línea y separada por `:`. En la computadora donde se
preparó esta lección, esa lista tiene 9 carpetas.

### Dónde está un comando: `which` y `type`

El comando `which` dice en qué carpeta del `$PATH` está un
comando:

```bash
which ls
```

Salida:

```text
/usr/bin/ls
```

El comando `ls` está en `/usr/bin/ls`, que es una de las
carpetas del `$PATH`. En una Mac, `which ls` muestra
`/bin/ls`, porque ahí `ls` vive en `/bin`. El comando `type`
dice lo mismo, con otras palabras:

```bash
type ls
```

Salida:

```text
ls is /usr/bin/ls
```

La frase está en inglés: "ls is /usr/bin/ls", "ls está en
/usr/bin/ls". Si `which` no encuentra el comando en ninguna
carpeta del `$PATH`, no muestra nada y termina con código `1`,
como se verá en la sección 7.

### El orden del `$PATH` decide qué se ejecuta

Si dos carpetas tienen un comando con el mismo nombre, la
shell ejecuta el de la carpeta que aparece primero en el
`$PATH`. Para verlo, crea dos carpetas con un comando llamado
`saluda.sh` en cada una, que diga algo distinto:

```bash
mkdir -p herramientas-a herramientas-b
cat > herramientas-a/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola desde la carpeta A"
EOF
cat > herramientas-b/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola desde la carpeta B"
EOF
chmod +x herramientas-a/saluda.sh herramientas-b/saluda.sh
```

El permiso de ejecución se da con `chmod +x`, como se vio en
la lección 04. Ahora pon la carpeta A delante de la B en el
`$PATH`, dentro de una subshell, y ejecuta el comando por su
nombre:

```bash
( export PATH="$HOME/practica-batch/herramientas-a:$HOME/practica-batch/herramientas-b:$PATH"; which saluda.sh; saluda.sh )
```

Salida:

```text
/home/hatch/practica-batch/herramientas-a/saluda.sh
Hola desde la carpeta A
```

`which` encontró primero el de la carpeta A, y la shell
ejecutó ese. Ahora invierte el orden, con la B delante:

```bash
( export PATH="$HOME/practica-batch/herramientas-b:$HOME/practica-batch/herramientas-a:$PATH"; which saluda.sh; saluda.sh )
```

Salida:

```text
/home/hatch/practica-batch/herramientas-b/saluda.sh
Hola desde la carpeta B
```

Con la B delante, se ejecuta el de la carpeta B. El nombre
del comando es el mismo, pero el resultado cambia según el
orden del `$PATH`. Por eso, cuando un comando se comporta de
forma rara, conviene mirar con `which` cuál se está
ejecutando de verdad: puede haber dos con el mismo nombre y
estar corriendo el que no se quería. Las subshells de estos
dos ejemplos no cambiaron el `$PATH` de la terminal: al
cerrarse cada subshell, su cambio se perdió, como se explicó
en la sección 5.

## 7. Añadir una carpeta al `$PATH`

Para ejecutar un comando propio por su nombre, sin escribir
su ruta completa, su carpeta tiene que estar en el `$PATH`.
Crea la carpeta `herramientas` con un comando llamado
`saluda.sh`:

```bash
mkdir -p herramientas
cat > herramientas/saluda.sh << 'EOF'
#!/bin/bash
echo "Hola, soy un comando de tu carpeta herramientas"
EOF
chmod +x herramientas/saluda.sh
```

Antes de añadir la carpeta al `$PATH`, la shell no encuentra
el comando. Compruébalo con `which` y con su código de salida:

```bash
which saluda.sh; echo $?
```

Salida:

```text
1
```

`which` no mostró nada: el comando no está en ninguna carpeta
del `$PATH`. El `1` es su código de salida, que dice que no lo
encontró. Si se intenta ejecutar de todos modos, la shell se
queja:

```bash
saluda.sh
```

Salida:

```text
bash: saluda.sh: command not found
```

En una Mac con zsh, el mensaje sería `zsh: command not
found: saluda.sh`. Ahora añade la carpeta al principio del
`$PATH`, con su ruta completa. La ruta se arma con `$HOME`,
que guarda la carpeta de usuario, para que funcione en
cualquier computadora:

```bash
export PATH="$HOME/practica-batch/herramientas:$PATH"
```

Las comillas dobles son necesarias porque el valor lleva
`$HOME` y `$PATH`, que tienen que sustituirse. La carpeta
nueva va delante, separada por `:`, y detrás va el `$PATH`
que ya había, para no perder las carpetas que ya tenía.
Comprueba que ahora sí se encuentra:

```bash
which saluda.sh
```

Salida:

```text
/home/hatch/practica-batch/herramientas/saluda.sh
```

Y ejecútalo por su nombre, sin escribir la ruta:

```bash
saluda.sh
```

Salida:

```text
Hola, soy un comando de tu carpeta herramientas
```

La shell lo encontró en la carpeta `herramientas` y lo
ejecutó. Así se añaden al `$PATH` las carpetas con programas
propios o con herramientas de bioinformática, como se hará en
la lección 13 con conda: se añade la carpeta donde se
instalaron las herramientas y después se ejecutan por su
nombre.

Este cambio dura solo mientras la terminal esté abierta: al
cerrarla, el `$PATH` vuelve a ser el de siempre y `saluda.sh`
deja de encontrarse. Para que el cambio dure, hay que
guardarlo en el archivo de configuración, como se explica en
la sección 8. También se puede añadir la carpeta al final del
`$PATH`, con `export PATH="$PATH:$HOME/practica-batch/herramientas"`,
pero entonces esa carpeta se busca la última y, si otra carpeta
tiene un comando con el mismo nombre, se ejecuta el otro. Por
eso las carpetas propias se ponen delante: para que sus
comandos sean los que se ejecuten.

## 8. Guardar la configuración en `.bashrc` o en `.zshrc`

Cada vez que se abre una terminal, la shell lee sola su
archivo de configuración y ejecuta lo que hay dentro. Ahí es
donde se guardan las variables, las líneas del `$PATH` y los
alias que se quieren tener siempre. El archivo depende de la
shell y del sistema:

| Shell | Sistema | Archivo de configuración |
| --- | --- | --- |
| bash | Linux | `~/.bashrc` |
| bash | Mac | `~/.bash_profile` |
| zsh | Mac | `~/.zshrc` |

Para saber cuál es tu shell, se mira la variable `$SHELL`,
como se hizo en la sección 4. En la computadora donde se
preparó esta lección, `echo "$SHELL"` muestra `/bin/bash`.
En una Mac, lo habitual es `/bin/zsh`.

### Probar la configuración con un archivo de ejemplo

Antes de tocar el archivo de verdad, prueba con un archivo de
ejemplo dentro de `practica-batch`. Crea `config-practica`
con una variable, una línea del `$PATH` y un alias:

```bash
cat > config-practica << 'EOF'
export ESPECIE="Chlorella vulgaris"
export PATH="$HOME/practica-batch/herramientas:$PATH"
alias ll="ls -l"
EOF
```

El archivo tiene tres líneas: la primera exporta la variable
`ESPECIE`, la segunda añade la carpeta `herramientas` al
`$PATH` y la tercera define el alias `ll` para `ls -l`, que
lista los archivos con detalles, como se vio en la lección
02. Para cargar el archivo en la terminal actual, se usa
`source`:

```bash
source ./config-practica
```

`source` lee el archivo y ejecuta cada línea en la terminal
actual, como si se hubieran escrito a mano. Por eso los
cambios sí se quedan: no hay shell hija de por medio. La
forma corta de `source` es un punto: `. ./config-practica`
hace exactamente lo mismo, y funciona en bash, en zsh y en
`sh`. Comprueba que la variable quedó guardada:

```bash
echo "$ESPECIE"
```

Salida:

```text
Chlorella vulgaris
```

Comprueba que el alias quedó definido:

```bash
alias ll
```

Salida:

```text
alias ll='ls -l'
```

Y comprueba que el comando `saluda.sh` se encuentra por su
nombre, porque la carpeta `herramientas` entró en el `$PATH`:

```bash
which saluda.sh
```

Salida:

```text
/home/hatch/practica-batch/herramientas/saluda.sh
```

El alias `ll` solo funciona en una terminal interactiva, así
que en un script no se puede usar. En una terminal nueva, una
vez cargada la configuración, escribir `ll` será lo mismo que
escribir `ls -l`.

### Guardar la configuración de verdad

Cuando el archivo de ejemplo funciona, las mismas líneas van
al archivo de configuración de verdad, según la tabla de
arriba. En el ejemplo se usa `~/.bashrc`, que es el archivo
de bash en Linux; si tu shell es zsh en Mac, el archivo es
`~/.zshrc`, y si es bash en Mac, `~/.bash_profile`. Si el
archivo ya existe, haz primero una copia de respaldo, para
poder volver atrás si algo sale mal:

```bash
cp ~/.bashrc ~/.bashrc.respaldo
```

Después añade las líneas al final del archivo con `>>`, para
no borrar lo que ya tenía, como se vio en la lección 06:

```bash
echo 'export ESPECIE="Chlorella vulgaris"' >> ~/.bashrc
echo 'export PATH="$HOME/practica-batch/herramientas:$PATH"' >> ~/.bashrc
echo 'alias ll="ls -l"' >> ~/.bashrc
```

Las líneas van entre comillas simples para que `$HOME` y
`$PATH` lleguen tal cual al archivo y se sustituyan cuando la
shell lo lea, no ahora. Si el archivo no existe, `>>` lo crea,
igual que `>` creaba archivos en la lección 06. Para que los
cambios se noten en la terminal actual, se carga el archivo
con `source`:

```bash
source ~/.bashrc
```

O se cierra la terminal y se abre otra: al abrirse, la shell
lee el archivo sola. A partir de ahí, cada terminal nueva
tendrá la variable `ESPECIE`, la carpeta `herramientas` en el
`$PATH` y el alias `ll`, sin tener que escribirlos de nuevo.
Si alguna línea del archivo tiene un error, la shell lo dirá
al abrir la terminal, y la copia de respaldo sirve para
recuperar el archivo anterior.

## 9. El script `variables.sh`

El archivo `variables.sh`, que acompaña a esta lección, reúne
todo lo aprendido en un solo script: crea la estructura de
carpetas, genera los archivos de ejemplo con datos del
experimento con *Chlorella vulgaris* y con *Scenedesmus
acutus*, crea los comandos `saluda.sh` de las carpetas
`herramientas`, `herramientas-a` y `herramientas-b`, practica
las variables, las comillas, la aritmética, `unset`, las
variables que ya existen, `export` y el entorno, muestra la
forma del `$PATH`, añade la carpeta `herramientas` al `$PATH`
y carga el archivo de configuración de ejemplo con `source`.

Para ejecutarlo, entra a la carpeta donde guardaste el script
y ejecútalo con `bash` (el script entra solo a tu carpeta de
usuario, así que funciona sin importar desde dónde lo llames):

```bash
bash variables.sh
```

El script solo trabaja dentro de la carpeta de práctica de tu
carpeta de usuario, `~/practica-batch`, la misma de esta
lección. No toca ningún otro archivo de la computadora, salvo
las variables de su propia shell hija, que se pierden al
terminar. Además, se puede ejecutar dos veces seguidas: vuelve
a generar sus archivos de ejemplo sin borrar el trabajo que
tú hayas guardado dentro de `practica-batch`.

Salida de `bash variables.sh`:

```text
Especie guardada en la variable ESPECIE:
Chlorella vulgaris
Muestra con variables:
La muestra es de Chlorella vulgaris con luz_azul y OD680 de 0.68
Comillas dobles y comillas simples:
Tratamiento: luz_azul
Tratamiento: $TRATAMIENTO
Nombre de archivo armado con la variable:
muestras-luz_azul.txt
sin llaves: []
con llaves: [luz_azul2026]
Aritmetica con variables:
6
10
Variable antes y despues de unset:
[prueba]
[]
Variables que ya existen:
HOME: /home/hatch
PWD: /home/hatch/practica-batch
Codigo de salida de un comando que termino bien: 0
Codigo de salida de una busqueda sin resultados: 1
La hija sin export no ve la variable:
hija sin export: []
La hija con export si ve la variable:
hija con export: [Chlorella vulgaris]
Lo que cambia la hija no afecta al padre:
padre despues: [Chlorella vulgaris]
La variable ESPECIE esta exportada:
ESPECIE=Chlorella vulgaris
La variable HOME esta en el entorno:
HOME=/home/hatch
Forma del PATH, una carpeta por linea:
/usr/local/bin
/usr/bin
/bin
Donde esta el comando ls:
/usr/bin/ls
ls is /usr/bin/ls
El orden del PATH decide cual saluda.sh se ejecuta:
/home/hatch/practica-batch/herramientas-a/saluda.sh
Hola desde la carpeta A
/home/hatch/practica-batch/herramientas-b/saluda.sh
Hola desde la carpeta B
Antes de anadir herramientas al PATH, which no encuentra saluda.sh:
saluda.sh no esta en el PATH
Despues de anadir herramientas al PATH:
/home/hatch/practica-batch/herramientas/saluda.sh
Hola, soy un comando de tu carpeta herramientas
Configuracion cargada con source:
ESPECIE despues de cargar config-practica: [Chlorella vulgaris]
El alias ll de config-practica solo funciona en una terminal interactiva, asi que aqui no se ejecuta.
El comando saluda.sh sigue en el PATH:
/home/hatch/practica-batch/herramientas/saluda.sh
```

El script también funciona con `sh`:

```bash
sh variables.sh
```

La salida es idéntica con `bash` y con `sh`, y es idéntica
cada vez que se ejecuta. Eso se comprobó ejecutando el script
varias veces seguidas con los dos intérpretes.

Lee el script línea por línea y fíjate en los comentarios:
cada paso explica directamente lo que hace el comando que
sigue. En los pasos en los que un comando termina con un
código distinto de cero, como la búsqueda en un archivo que no
existe o un `which` que no encuentra el comando, el script usa
`|| true` o guarda el código en una variable, para que el
script no se detenga a la mitad. Eso pasa porque el script
empieza con `set -e`, que detiene el script cuando un comando
falla, como se vio en la lección 04. Fíjate también en que el
script carga su configuración con `. practica-batch/
config-practica`, con un punto en lugar de `source`, porque el
punto funciona en bash, en zsh y en `sh`, mientras que
`source` no existe en `sh`.

## Ejercicios

Haz estos ejercicios dentro de `practica-batch`, después de
haber ejecutado el script de la sección 9. Primero entra a la
carpeta de práctica:

```bash
cd ~/practica-batch
```

### Ejercicio 1: guardar la carpeta de datos en una variable

Guarda la ruta de la carpeta de datos en una variable y lista
su contenido usando la variable:

```bash
RUTA_DATOS="$HOME/practica-batch/datos"
ls "$RUTA_DATOS"
```

Resultado esperado:

```text
lecturas.txt
muestras-scenedesmus.txt
muestras.txt
notas-copia.txt
notas.txt
registro.txt
respaldo
tratamientos.txt
```

Las comillas alrededor de `"$RUTA_DATOS"` protegen la ruta por
si algún día tiene un espacio. Sin la variable, habría que
escribir la ruta completa cada vez.

### Ejercicio 2: exportar una variable y comprobarlo en la hija

La variable `TRATAMIENTO` guarda `luz_azul` desde la sección
1, pero una shell hija no la ve hasta que se exporta. Expórtala
y pregúntale a la hija:

```bash
export TRATAMIENTO
bash -c 'echo "La hija ve: [$TRATAMIENTO]"'
```

Resultado esperado:

```text
La hija ve: [luz_azul]
```

Sin el `export`, la hija habría mostrado los corchetes vacíos,
como pasó con `ESPECIE` en la sección 5.

### Ejercicio 3: añadir tu propia carpeta al `$PATH`

Crea una carpeta `mis-comandos` con un comando llamado
`hola.sh`, añade la carpeta al `$PATH` y ejecuta el comando
por su nombre:

```bash
mkdir -p mis-comandos
cat > mis-comandos/hola.sh << 'EOF'
#!/bin/bash
echo "Hola desde mis comandos"
EOF
chmod +x mis-comandos/hola.sh
export PATH="$HOME/practica-batch/mis-comandos:$PATH"
which hola.sh
hola.sh
```

Resultado esperado:

```text
/home/hatch/practica-batch/mis-comandos/hola.sh
Hola desde mis comandos
```

La primera línea es la ruta donde `which` encontró el
comando, y la segunda es lo que el comando escribió al
ejecutarse. En tu computadora, la primera línea llevará tu
carpeta de usuario en lugar de `/home/hatch`.

## Ayuda de los comandos

Cada comando trae su propia ayuda con la opción `--help`. Por
ejemplo, `env --help` muestra cómo se usa `env` y qué opciones
tiene. Sus primeras líneas son:

```text
Usage: env [OPTION]... [-] [NAME=VALUE]... [COMMAND [ARG]...]
Set each NAME to VALUE in the environment and run COMMAND.

Mandatory arguments to long options are mandatory for short options too.
```

Para `printenv`, la ayuda empieza así:

```text
Usage: printenv [OPTION]... [VARIABLE]...
Print the values of the specified environment VARIABLE(s).
If no VARIABLE is specified, print name and value pairs for them all.
```

El texto exacto de la ayuda puede variar un poco según el
sistema. Para `export`, que es una orden propia de la shell y
no un comando aparte, la ayuda se consulta con `help export`
en bash. Sus primeras líneas son:

```text
export: export [-fn] [name[=value] ...] or export -p
    Set export attribute for shell variables.

    Marks each NAME for automatic export to the environment of subsequently
    executed commands.  If VALUE is supplied, assign VALUE before exporting.
```

Para `which`, `type`, `unset` y `alias`, la ayuda se consulta
igual: `which --help`, `type --help` en bash, `help unset` y
`help alias` en bash. En zsh, la ayuda de las órdenes propias
de la shell está en el manual de la shell.

## Qué aprendimos

- Una variable se crea con `nombre=valor`, sin espacios
  alrededor del `=`. Su valor se usa con `$nombre`, y con
  `${nombre}` cuando detrás viene una letra, un número o un
  guion bajo. El nombre solo puede tener letras, números y
  guiones bajos, y no puede empezar por un número.
- Con comillas dobles, `$nombre` se sustituye por su valor;
  con comillas simples, el texto queda tal cual. Una variable
  que no existe vale vacío. Con `$(( ))` se hace aritmética
  con números enteros, y con `unset nombre` se borra una
  variable.
- La shell ya trae variables definidas: `HOME` guarda la
  carpeta de usuario, `PWD` la carpeta actual, `SHELL` la
  shell que se usa y `HOSTNAME` el nombre del equipo. `$?`
  guarda el código de salida del último comando: `0` si
  terminó bien y otro número si algo falló.
- Una variable normal solo existe dentro de su shell. Con
  `export nombre`, la variable pasa al entorno y las shells
  hijas sí la ven. Lo que una hija cambia no afecta al padre.
  `env` muestra las variables de entorno y `printenv nombre`
  muestra el valor de una de ellas.
- `$PATH` es la lista de carpetas, separadas por `:`, donde la
  shell busca los comandos que se escriben por su nombre. Con
  `which comando` se ve en qué carpeta está, y con `type
  comando` se ve lo mismo con otras palabras. Si dos carpetas
  tienen un comando con el mismo nombre, se ejecuta el de la
  carpeta que aparece primero en el `$PATH`.
- Con `export PATH="$HOME/carpeta:$PATH"` se añade una carpeta
  al principio del `$PATH`, y su comando ya se ejecuta por su
  nombre. Ese cambio dura solo mientras la terminal esté
  abierta.
- El archivo de configuración (`.bashrc` en bash en Linux,
  `.bash_profile` en bash en Mac, `.zshrc` en zsh en Mac) se
  lee solo cada vez que se abre una terminal. Con `source
  archivo`, o con `. archivo`, se carga en la terminal actual.
  Ahí se guardan las variables, las líneas del `$PATH` y los
  alias, como `alias ll="ls -l"`. Antes de editar el archivo
  de verdad, se hace una copia de respaldo y se añaden las
  líneas con `>>`.
- El script `variables.sh` reúne todo esto: crea la
  estructura, genera los archivos de ejemplo con datos del
  experimento con *Chlorella vulgaris* y con *Scenedesmus
  acutus*, crea los comandos `saluda.sh` de las carpetas
  `herramientas`, `herramientas-a` y `herramientas-b`,
  practica las variables, las comillas, la aritmética,
  `unset`, las variables que ya existen, `export` y el
  entorno, muestra la forma del `$PATH`, añade la carpeta
  `herramientas` al `$PATH` y carga el archivo de
  configuración de ejemplo con `source`. En los pasos en los
  que un comando termina con un código distinto de cero, el
  script usa `|| true` o guarda el código en una variable,
  para que `set -e` no lo detenga a la mitad.
