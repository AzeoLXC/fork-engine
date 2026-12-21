# Lua

Fork Engine trae Lua integrado, así que las tablas y los trainers
pueden automatizar escaneos, crear ventanas propias, reaccionar a
atajos de teclado y hacer cálculos que con una simple lista de
direcciones no se pueden hacer. Si al abrir una tabla te pide ejecutar
un script de Lua, esta página explica de qué va eso.

## Dónde están los scripts

- **Table > Show Cheat Table Lua Script** edita el script que va
  guardado dentro de la tabla actual. Se ejecuta al cargar la tabla
  (preguntando antes, salvo que hayas desactivado ese aviso).
- **Memory View > Tools > Lua Engine** abre una consola interactiva
  para probar cosas sobre el proceso conectado.
- Los scripts de [Auto Assembler](Auto-Assembler.md) también pueden
  llamar a Lua con el bloque `{$lua}`.

## Nota sobre la versión

Fork Engine numera sus versiones por su cuenta, desde la 0.0.1. Por
eso `getCEVersion()` devuelve un número pequeño (por ejemplo `0.04`
para la versión 0.0.2) y no los valores 7.x de Cheat Engine oficial.
Los scripts que comparan `getCEVersion()` con un mínimo 7.x van a
pensar que Fork Engine es demasiado antiguo. Si escribes scripts para
Fork Engine, comprueba que estén las funciones que necesitas en vez de
exigir una versión mínima, o acepta también el rango 0.0x.

Los nombres de las funciones no cambian, por compatibilidad:
`getCEVersion`, `getCheatEngineDir` y compañía se quedan con su nombre
original para que los scripts de siempre sigan funcionando.

## Funciones comunes

Un vistazo rápido a la API:

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

Para leer y escribir hay funciones según el tamaño: `readByte`,
`readSmallInteger`, `readInteger`, `readQword`, `readFloat`,
`readDouble`, `readString` y sus equivalentes `write...`. Las
direcciones pueden ser números o cadenas que entienda el gestor de
símbolos, como `"game.exe+1234"` o el nombre de un símbolo
registrado.

## La referencia completa

La lista completa de funciones viene con Fork Engine en el archivo
**`celua.txt`**, en la carpeta de instalación, y
**Help > Lua documentation** lo abre. Ese archivo es la referencia que
manda; esta página es solo un resumen.

Volver a [Inicio](Home.md).
