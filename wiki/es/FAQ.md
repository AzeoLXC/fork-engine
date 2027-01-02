# FAQ

## ¿Fork Engine es lo mismo que Cheat Engine?

Es un fork: está basado en Cheat Engine, de Dark Byte y sus
colaboradores, pero AzeoLXC lo mantiene por separado, con nombre,
logotipo, instalador y numeración de versiones propios. Las tablas
de trucos, los trainers, los scripts de Lua y los complementos
siguen siendo compatibles. Las diferencias se explican en
[Acerca de](About.md).

## ¿Cuesta algo? ¿Dónde está el botón de donar?

No hay ninguno. Fork Engine es un proyecto sin donaciones: no tiene
Patreon, anuncios ni microtransacciones. Si una página de descarga
te pide dinero, no es nuestra. Descárgalo desde la
[página de Releases de GitHub](https://github.com/AzeoLXC/fork-engine/releases).

## Mi antivirus marca el instalador. ¿Está infectado?

Por su naturaleza, los escáneres de memoria y los depuradores
resultan sospechosos para el software antivirus: abren otros
procesos y modifican su memoria. Esto activa detecciones genéricas
incluso en versiones limpias. Descarga solo desde la página oficial
de Releases indicada arriba y, si quieres tener certeza, verifica la
descarga con el archivo `SHA256SUMS.txt` publicado. El archivo
`SECURITY.md` del repositorio explica los pasos de verificación.

## Los escaneos no encuentran nada. ¿Qué está mal?

Las causas más comunes, en orden, son:

1. **Versión incorrecta.** Un programa de destino de 64 bits necesita
   **Fork Engine (x64)** y uno de 32 bits necesita
   **Fork Engine (x86)**.
2. **Tipo de valor incorrecto.** La salud mostrada como una barra
   puede ser un float y no un entero de 4 bytes. Prueba con todos
   los tipos (**All**) o escanea por valor aumentado/disminuido en
   lugar de un valor exacto.
3. **El número mostrado está redondeado.** Una barra que muestra 100
   puede almacenar 99.6. En este caso ayudan los escaneos float con
   la opción de visualización redondeada.
4. **El proceso está protegido.** Algunos programas, especialmente
   los juegos en línea con anti-cheat, impiden por completo que se
   los abra.

## La dirección funcionaba ayer y hoy es incorrecta.

Es normal: los datos cambiaron de ubicación. Usa el
[Pointer Scan](Pointer-Scan.md) para encontrar una cadena que siga
siendo válida después de los reinicios, o un script de
[Auto Assembler](Auto-Assembler.md) que intercepte el código.

## Una tabla de trucos indica que necesita Cheat Engine 7.x y se niega a ejecutarse.

Las versiones de Fork Engine comienzan en la 0.0.1, así que
`getCEVersion()` devuelve un número pequeño, como `0.04`. Los
scripts con una verificación estricta de la versión 7.x interpretan
esto como una versión demasiado antigua. Las funciones están
presentes; el problema es la verificación. En la página de
[Lua](Lua.md) encontrarás los detalles y las soluciones alternativas.

## ¿Qué pasó con mi configuración de Cheat Engine?

Fork Engine guarda su configuración por separado de la de Cheat
Engine oficial, de modo que ambos pueden coexistir. La configuración
anterior no se importa automáticamente; define tus preferencias una
vez en Fork Engine y quedarán guardadas.

## ¿Dónde está CE Share?

Está desactivado de forma predeterminada. Fork Engine no muestra la configuración inicial de la comunidad del proyecto upstream ni descarga la lista de servidores de cheatengine.org al iniciar. Los archivos de CE Share siguen incluidos: cambia el nombre de `autorun/ceshare.lua.disabled` a `ceshare.lua` y reinicia para activarlo manualmente.

## ¿Dónde reporto un error o pido ayuda?

Abre un issue en el
[repositorio de GitHub](https://github.com/AzeoLXC/fork-engine).
Indica tu versión de Fork Engine, si usaste la versión x64 o la x86
y qué estabas haciendo cuando ocurrió el problema. Las capturas de
pantalla ayudan mucho.

Volver a [Inicio](Home.md).
