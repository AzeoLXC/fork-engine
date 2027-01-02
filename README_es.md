<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Fork Engine te permite ver el interior de un programa de Windows en
ejecución: buscar valores como la salud, la puntuación o la cantidad
de objetos, y seguirlos o cambiarlos mientras el programa sigue
corriendo. Se usa sobre todo con juegos offline, y también es una
buena forma de aprender cómo funciona el software por dentro.

Fork Engine es un fork comunitario de Cheat Engine, mantenido por
AzeoLXC, con builds para Windows publicadas en la
[página de Releases](https://github.com/AzeoLXC/fork-engine/releases).
Es un proyecto separado de la versión oficial de Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Úsalo solo con software propio o que tengas permiso para
> inspeccionar, de preferencia offline. Modificar juegos online
> perjudica a los demás jugadores, puede infringir las reglas del
> juego y hacer que te baneen la cuenta.

## Descargar

Descarga la build más reciente desde
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Hay dos
variantes y las dos traen las builds x86 y x64:

- **`Fork-Engine_..._universal_Setup.exe`** es la opción normal.
  Ejecútalo y elige si lo instalas solo para ti o para todos los
  usuarios del PC. Para instalarlo solo para ti no necesitas
  permisos de administrador. Fork Engine aparece en el menú Inicio
  y se puede desinstalar desde la Configuración de Windows, como
  cualquier otra app. El actualizador de la app descarga esta.
- **`Fork-Engine_..._portable.zip`** no necesita instalación.
  Descomprímelo donde quieras y ejecuta `forkengine-x86_64.exe` o
  `forkengine-i386.exe` desde la carpeta extraída. Los ajustes se
  siguen guardando en el registro, en
  `HKEY_CURRENT_USER\Software\Fork Engine`, así que es portable en
  archivos, no en ajustes.

Elijas la variante que elijas, trae las dos builds. La que tienes que abrir depende
del programa que vayas a inspeccionar, no solo de tu versión de
Windows:

- **Fork Engine (x64)**, para programas de 64 bits. La mayoría de
  los juegos y apps actuales de Windows son de 64 bits, así que
  normalmente es la que vas a usar.
- **Fork Engine (x86)**, para programas de 32 bits, incluidos los
  juegos antiguos.

Fork Engine y el programa objetivo deben coincidir en arquitectura.
Si los escaneos no encuentran nada o el proceso no se abre, lo
primero que conviene revisar es eso.

Descárgalo solo desde la página de Releases de este repositorio. El
nombre de herramientas como esta se usa mucho para publicar
descargas falsas, y bajarlas de sitios al azar es una forma fácil de
terminar con algo que no querías.

## Tu primer escaneo

El proceso básico es este, con un valor que se vea en pantalla:

1. Abre el juego o programa y anota un valor que puedas cambiar:
   tu puntuación, tu salud, la cantidad de objetos...
2. Abre Fork Engine y selecciona el programa en ejecución con el
   selector de procesos.
3. Escribe ese valor en el campo de escaneo y haz clic en
   **First Scan**. Suele salir una lista larga de direcciones
   posibles; es normal.
4. Vuelve al programa y cambia el valor, por ejemplo gastando un
   objeto o recibiendo daño.
5. Escribe el valor nuevo y haz clic en **Next Scan**. La lista se
   acorta en cada ronda.
6. Repite hasta que solo quede una dirección o unas pocas. Haz
   doble clic en la dirección para agregarla a tu lista, y desde
   ahí edita su valor o marca la casilla para congelarlo.

Si no sabes el valor exacto, empieza con un escaneo de valor
inicial desconocido y ve acotándolo con escaneos de valor aumentado
o reducido a medida que el número cambie en el programa.

## ¿Qué más puede hacer?

Una vez que domines los escaneos básicos, hay mucho más por
explorar:

- Un depurador y un desensamblador para seguir lo que hace un
  programa
- Scripts en Lua para automatizar escaneos y crear herramientas
  pequeñas
- Escaneo de punteros, para poder volver a encontrar una dirección
  cuando el programa se reinicie
- Un creador de trainers para empaquetar tus cambios en un archivo
  independiente

Para empezar no necesitas nada de eso: los escaneos básicos cubren
la mayoría de los usos habituales de Fork Engine.

## Compatibilidad

Es un cambio de nombre, no de formato. Las cheat tables (`.CT`),
los trainers (`.CETRAINER`), los scripts de Lua y los plugins de
Cheat Engine siguen funcionando como antes.

La única excepción es la configuración: Fork Engine guarda la suya
en `HKEY_CURRENT_USER\Software\Fork Engine`, separada de la de una
instalación oficial de Cheat Engine, así que la configuración que
ya tenías en Cheat Engine no se traslada.

La función comunitaria CE Share del proyecto original viene
desactivada por defecto: no aparece ninguna ventana de
configuración al abrirlo por primera vez ni se descarga ninguna
lista de servidores al iniciar. Sus archivos se incluyen de todos
modos, por si quieres activarla a mano. Para hacerlo, renombra
`autorun/ceshare.lua.disabled` a `ceshare.lua` y reinicia Fork
Engine.

## Si algo sale mal

- **El proceso no se abre:** revisa primero que la arquitectura
  coincida. Si el programa objetivo se ejecuta con permisos de
  administrador, puede que Fork Engine también necesite ejecutarse
  así. Algunos programas se protegen a propósito; por favor no
  intentes evadir esa protección.
- **No sale nada, o la lista se queda vacía:** el valor que ves
  puede estar redondeado, almacenado como otro tipo de dato o
  haber cambiado por otra razón entre un escaneo y otro. Empieza
  un escaneo nuevo y prueba con otro tipo de valor.
- **La dirección deja de funcionar al reiniciar:** es lo esperado.
  Las direcciones cambian entre una ejecución y otra; para eso
  están el escaneo de punteros y las cheat tables guardadas.
- **Windows o tu antivirus detectan la descarga:** las
  herramientas que inspeccionan la memoria de otros programas
  suelen disparar alertas del software de seguridad. Asegúrate de
  que el archivo venga de la página de Releases de este
  repositorio y no desactives tu protección solo para ejecutar una
  copia descargada de otro lado. Si tu antivirus detecta una
  release de aquí, abre un issue indicando tu versión de Windows y
  la de tu antivirus para que se pueda investigar.

## Compilado desde el código fuente

Fork Engine está pensado para ser independiente y auditable. La
app, Lua, el depurador VEH, speedhack, los tutoriales, el launcher,
las bibliotecas de TCC, el agente de Java y los hooks de Direct3D
se compilan en CI desde el código fuente de este repositorio.
SQLite, LuaFileSystem, libipt y libmikmod están en `third_party/`
con las licencias de sus proyectos originales. Los únicos binarios
precompilados que quedan son `dbghelp.dll` y `symsrv.dll` de
Microsoft. Los stubs para trainers independientes también se
compilan en CI desde el código fuente.

Todos los componentes de terceros, sus titulares y sus licencias
están listados en [THIRD_PARTY.md](THIRD_PARTY.md). Los
instaladores de cada release incluyen un `SHA256SUMS.txt` para
verificar las descargas.

## Sobre este fork

Este fork lo mantiene [AzeoLXC](https://github.com/AzeoLXC). El
enlace **Fork maintained by AzeoLXC** de la ventana About de la app
abre este repositorio, así que basta un clic para revisar si hay
una build más nueva.

¿Encontraste un problema con este fork o tienes alguna duda sobre
una release? Déjalo en
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine está basado en Cheat Engine, del proyecto original en
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Todo el crédito por la herramienta original es de su autor, Dark
Byte, y de sus colaboradores.

Los componentes de terceros, sus titulares y sus licencias están
listados en [THIRD_PARTY.md](THIRD_PARTY.md).
