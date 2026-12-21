# Fork Engine

Con Fork Engine puedes echar un vistazo por dentro de un programa de
Windows mientras está en marcha: buscar valores como la salud, los
puntos o la cantidad de objetos, y vigilarlos o cambiarlos sobre la
marcha. Se usa sobre todo con juegos offline, y de paso es una buena
manera de entender cómo funciona el software por dentro.

Fork Engine es un fork comunitario de Cheat Engine que mantiene
AzeoLXC. Las versiones para Windows se publican en la
[página de Releases](https://github.com/AzeoLXC/fork-engine/releases)
y no tiene nada que ver con la versión oficial de Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Úsalo solo en programas tuyos o que tengas permiso para inspeccionar,
> a ser posible offline. Tocar juegos online perjudica a los demás
> jugadores, puede ir contra las reglas del juego y te puede costar
> la cuenta.

## Descargar

Descarga la versión más reciente desde
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Hay un
único instalador, **`Fork-Engine_..._Setup.exe`**: ejecútalo y elige si
lo instalas solo para tu usuario o para todos los del PC. Para
instalarlo solo para ti no necesitas ser administrador. Fork Engine
queda en el menú Inicio y se desinstala desde la Configuración de
Windows, como cualquier otra app.

El instalador trae las dos builds. La que tienes que abrir depende del
programa que vayas a inspeccionar, no de tu versión de Windows:

- **Fork Engine (x64)**, para programas de 64 bits. Casi todos los
  juegos y apps actuales de Windows son de 64 bits, así que por lo
  general es la que necesitas.
- **Fork Engine (x86)**, para programas de 32 bits, como los juegos
  más antiguos.

Fork Engine y el programa tienen que ser de la misma arquitectura. Si
los escaneos no encuentran nada o el proceso no se abre, eso es lo
primero que hay que comprobar.

Descárgalo solo desde la página de Releases de este repositorio. Las
herramientas de este tipo son un cebo habitual para descargas falsas,
y bajarlas de cualquier página es la forma más fácil de acabar con
algo que no pediste.

## Tu primer escaneo

El ciclo básico es este, con un valor que se vea en pantalla:

1. Abre el juego o programa y fíjate en un valor que puedas cambiar:
   los puntos, la salud, la cantidad de objetos...
2. Abre Fork Engine y elige el programa en el selector de procesos.
3. Escribe ese valor en el campo de escaneo y pulsa **First Scan**. Lo
   normal es que salga una lista larga de direcciones posibles, no te
   preocupes.
4. Vuelve al programa y cambia el valor, por ejemplo gastando un
   objeto o recibiendo daño.
5. Escribe el valor nuevo y pulsa **Next Scan**. Con cada pasada la
   lista se va acortando.
6. Repite hasta que queden una o unas pocas direcciones. Haz doble
   clic en la tuya para pasarla a tu lista, y desde ahí cambia su
   valor o marca la casilla para congelarlo.

Si no sabes el valor exacto, empieza con un escaneo de valor inicial
desconocido y ve filtrando con escaneos de valor aumentado o
disminuido según cambie el número en el programa.

## ¿Qué más puede hacer?

Cuando ya domines los escaneos básicos, hay bastante más:

- Un debugger y un desensamblador para seguir qué hace un programa
- Scripts en Lua para automatizar escaneos y montar herramientas
  pequeñas
- Escaneo de punteros, para volver a dar con una dirección después de
  reiniciar el programa
- Un creador de trainers para guardar tus cambios en un archivo
  independiente

Para empezar no necesitas nada de eso: los escaneos básicos ya cubren
casi todo lo que la gente viene a hacer con Fork Engine.

## Compatibilidad

Cambia el nombre, no el formato. Las cheat tables (`.CT`), los
trainers (`.CETRAINER`), los scripts de Lua y los plugins de Cheat
Engine siguen funcionando igual que antes.

La única excepción es la configuración: Fork Engine guarda la suya en
`HKEY_CURRENT_USER\Software\Fork Engine`, aparte de la de Cheat Engine
oficial, así que tus ajustes de Cheat Engine no se importan.

## Si algo sale mal

- **El proceso no se abre:** comprueba primero que la arquitectura
  coincida. Si el programa se ejecuta como administrador, puede que
  Fork Engine también tenga que ejecutarse como administrador. Y hay
  programas que se protegen a propósito: no intentes saltarte esa
  protección.
- **No sale nada, o la lista se queda vacía:** el valor que ves puede
  estar redondeado, guardarse como otro tipo de dato o haber cambiado
  por otra cosa entre un escaneo y otro. Empieza de cero y prueba con
  otro tipo de valor.
- **La dirección deja de funcionar al reiniciar:** es lo normal. Las
  direcciones cambian en cada ejecución; para eso están el escaneo de
  punteros y las cheat tables guardadas.
- **Windows o tu antivirus marcan la descarga:** las herramientas que
  miran la memoria de otros programas suelen hacer saltar el software
  de seguridad. Comprueba que el archivo viene de la página de
  Releases de este repositorio y no desactives tu protección solo
  para ejecutar una copia bajada de otro sitio. Si una release de
  aquí salta en tu antivirus, abre un issue con tu versión de Windows
  y la del antivirus para que se pueda revisar.

## Sobre este fork

Este fork lo mantiene [AzeoLXC](https://github.com/AzeoLXC). El enlace
**Fork maintained by AzeoLXC** de la ventana About de la app abre este
repositorio, así que mirar si hay una versión más nueva es cosa de un
clic.

¿Encontraste un problema o tienes alguna duda con una release? Pásate
por [GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine parte de Cheat Engine, el proyecto original de
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Todo el mérito de la herramienta original es de su autor, Dark Byte, y
de quienes colaboran con él.
