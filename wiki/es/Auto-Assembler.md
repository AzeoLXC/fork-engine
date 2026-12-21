# Auto Assembler

Con el Auto Assembler puedes parchear el código del programa en vez de
limitarte a congelar valores. Un script localiza una instrucción, la
sustituye por un salto a tu propio código, hace ahí lo que necesites y
vuelve. Si está bien hecho, un mismo script sigue funcionando tras
reinicios y actualizaciones del juego que dejarían inservible una
simple lista de direcciones.

## Anatomía de un script

Cada script tiene un bloque `[ENABLE]`, que aplica el parche, y un
bloque `[DISABLE]`, que lo deshace:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

Qué hace cada parte:

- `aobscanmodule` busca un patrón de bytes (un *array of bytes*)
  dentro de un módulo, para que el script dé con el sitio correcto
  aunque las direcciones cambien en cada ejecución. Con los comodines
  `x` y `?` puedes dejar pasar los bytes que cambian entre versiones.
- `alloc` reserva memoria cerca del punto de inyección para tu código.
- `registersymbol` le pone nombre a ese punto para que el bloque
  `[DISABLE]` y otros scripts puedan volver a encontrarlo.
- El bloque `[DISABLE]` tiene que restaurar los bytes originales tal
  cual. Un script que no se puede desactivar limpiamente termina por
  tumbar el programa, antes o después.

## Escribir uno

1. Primero localiza la instrucción con
   **Find out what writes to this address** desde la ventana principal,
   como se explica en [Memory View](Memory-View.md).
2. En Memory View, selecciona la instrucción, ve a
   **Tools > Auto Assemble** y usa el menú de plantillas para generar
   un script de partida (inyección de código, inyección AOB, etc.).
3. Rellena tu código y deja la instrucción original, salvo que quieras
   quitar su efecto a propósito.
4. Prueba a activarlo y desactivarlo unas cuantas veces. El programa
   tiene que aguantar las dos cosas, siempre.

## Consejos

- Usa escaneos AOB en vez de direcciones fijas: las direcciones fijas
  se rompen con la siguiente actualización del juego.
- Deja los patrones lo más cortos que puedas sin que dejen de ser
  únicos. Si un patrón coincide más de una vez, el ensamblador te
  avisa.
- En los scripts puedes meter bloques de [Lua](Lua.md) con `{$lua}`
  para la preparación que sale más fácil en Lua que en ensamblador.

Volver a [Inicio](Home.md).
