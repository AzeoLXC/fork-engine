# FAQ

## ¿Fork Engine es lo mismo que Cheat Engine?

Es un fork: parte de Cheat Engine, de Dark Byte y sus colaboradores,
pero lo mantiene AzeoLXC por su cuenta, con nombre, logo, instalador y
numeración de versiones propios. Las tablas, los trainers, los scripts
de Lua y los plugins siguen siendo compatibles. Las diferencias están
en [Acerca de](About.md).

## ¿Cuesta algo? ¿Dónde está el botón de donar?

No hay: no existe botón de donar. Fork Engine es un proyecto sin
donaciones, sin Patreon, sin anuncios y sin microtransacciones. Si una
página de descarga te pide dinero, no somos nosotros. Descárgalo desde
la [página de Releases de GitHub](https://github.com/AzeoLXC/fork-engine/releases).

## Mi antivirus marca el instalador. ¿Está infectado?

Por lo que hacen, los escáneres de memoria y los debuggers levantan
sospechas en cualquier antivirus: abren otros procesos y les cambian
la memoria. Eso dispara detecciones genéricas incluso en builds
limpias. Descarga solo desde la página oficial de Releases de arriba
y, si quieres quedarte tranquilo, compara el archivo con el
`SHA256SUMS.txt` publicado. En el `SECURITY.md` del repositorio están
los pasos para comprobarlo.

## Los escaneos no encuentran nada. ¿Qué pasa?

Suele ser una de estas, en este orden:

1. **Build equivocada.** Un programa de 64 bits necesita
   **Fork Engine (x64)** y uno de 32 bits, **Fork Engine (x86)**.
2. **Tipo de valor equivocado.** La salud que se ve como barra puede
   ser un float y no un entero de 4 bytes. Prueba con todos los tipos
   (**All**) o escanea por valor aumentado/disminuido en vez de por un
   valor exacto.
3. **El número que se ve está redondeado.** Una barra que marca 100
   puede guardar 99,6. Aquí ayudan los escaneos float con la opción de
   mostrar el valor redondeado.
4. **El proceso está protegido.** Hay programas, sobre todo juegos
   online con anti-cheat, que directamente impiden que los abran.

## La dirección funcionaba ayer y hoy está mal.

Es lo normal: los datos se movieron de sitio. Usa el
[Pointer Scan](Pointer-Scan.md) para dar con una cadena que aguante
los reinicios, o un script de [Auto Assembler](Auto-Assembler.md) que
parchee el código.

## Una tabla dice que necesita Cheat Engine 7.x y se niega a funcionar.

Fork Engine numera sus versiones desde la 0.0.1, así que
`getCEVersion()` devuelve un número pequeño, como `0.04`. Los scripts
que exigen a rajatabla una versión 7.x lo leen como «demasiado
antiguo». Las funciones están; lo que falla es esa comprobación. En la
página de [Lua](Lua.md) tienes los detalles y cómo salir del paso.

## ¿Qué pasó con mis ajustes de Cheat Engine?

Fork Engine guarda su configuración aparte de la de Cheat Engine
oficial, para que los dos puedan convivir. Los ajustes antiguos no se
importan solos: configúralos una vez en Fork Engine y ya quedan
guardados.

## ¿Dónde reporto un bug o pido ayuda?

Abre un issue en el
[repositorio de GitHub](https://github.com/AzeoLXC/fork-engine) y
cuenta tu versión de Fork Engine, si usaste la build x64 o la x86 y
qué estabas haciendo cuando falló. Las capturas de pantalla ayudan
mucho.

Volver a [Inicio](Home.md).
