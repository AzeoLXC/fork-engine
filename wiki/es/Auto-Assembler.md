# Auto Assembler

El Auto Assembler te permite aplicar parches al código del programa
de destino en lugar de limitarte a congelar valores. Un script
encuentra una instrucción, la reemplaza por un salto a tu propio
código, realiza allí una acción adicional y luego regresa. Si está
bien hecho, un mismo script sigue funcionando después de reinicios y
actualizaciones del juego que harían inútil una simple lista de
direcciones.

## Anatomía de un script

Cada script tiene una sección `[ENABLE]`, que aplica el parche, y
una sección `[DISABLE]`, que lo revierte:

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

Elementos clave:

- `aobscanmodule` busca un patrón de bytes (un *array of bytes*)
  dentro de un módulo, para que el script encuentre el lugar
  correcto aunque las direcciones cambien entre ejecuciones. Los
  comodines `x` y `?` del patrón permiten ignorar los bytes que
  cambian entre versiones.
- `alloc` reserva memoria cerca del punto de inyección para tu
  código.
- `registersymbol` asigna un nombre al punto de inyección para que
  la sección `[DISABLE]` y otros scripts puedan encontrarlo de
  nuevo.
- La sección `[DISABLE]` debe restaurar los bytes originales
  exactamente. Un script que no se puede desactivar correctamente
  tarde o temprano hará que el programa de destino se cierre.

## Cómo escribir uno

1. Primero encuentra la instrucción: usa
   **Find out what writes to this address** desde la ventana
   principal, como se describe en [Memory View](Memory-View.md).
2. En Memory View, selecciona la instrucción y usa
   **Tools > Auto Assemble**; luego utiliza el menú de plantillas
   para generar un script inicial (inyección de código, inyección
   AOB y otros).
3. Completa tu código y conserva la instrucción original, a menos
   que quieras eliminar su efecto de forma intencional.
4. Prueba la activación y la desactivación varias veces. El programa
   de destino debe seguir funcionando en ambos casos, siempre.

## Consejos

- Prefiere los escaneos AOB en lugar de las direcciones fijas: las
  direcciones fijas dejan de funcionar con la siguiente
  actualización del juego.
- Mantén los patrones lo más cortos posible sin que dejen de ser
  únicos. El ensamblador te advierte cuando un patrón coincide más
  de una vez.
- Los scripts pueden incluir bloques de [Lua](Lua.md) con `{$lua}`
  para tareas de preparación que resultan más fáciles en Lua que en
  lenguaje ensamblador.

Volver a [Inicio](Home.md).
