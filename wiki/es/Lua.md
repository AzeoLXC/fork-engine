# Lua

Fork Engine incluye Lua integrado, de modo que las tablas de trucos y
los trainers pueden automatizar escaneos, crear ventanas
personalizadas, responder a atajos de teclado y realizar cálculos
que una simple lista de direcciones no puede hacer. Si una tabla de
trucos te pide ejecutar un script de Lua al abrirla, esta página
explica de qué se trata.

## Dónde están los scripts

- **Table > Show Cheat Table Lua Script** edita el script guardado
  dentro de la tabla de trucos actual. Se ejecuta cuando la tabla se
  carga (después de pedir confirmación, a menos que hayas
  desactivado ese aviso).
- **Memory View > Tools > Lua Engine** abre una consola interactiva
  para hacer pruebas con el proceso asociado.
- Los scripts de [Auto Assembler](Auto-Assembler.md) también pueden
  llamar a Lua con el bloque `{$lua}`.

## Nota sobre la versión

Fork Engine tiene su propia numeración de versiones, que comienza en
la 0.0.1. Por eso, `getCEVersion()` devuelve un número pequeño (por
ejemplo, `0.04` para la versión 0.0.2) y no los valores 7.x de Cheat
Engine oficial. Los scripts que comparan `getCEVersion()` con un
mínimo de 7.x interpretarán que Fork Engine es demasiado antiguo. Si
escribes scripts para Fork Engine, verifica que las funciones que
necesitas estén disponibles en lugar de exigir una versión mínima, o
acepta explícitamente también el rango 0.0x.

Los nombres de las funciones no cambian, por compatibilidad:
`getCEVersion`, `getCheatEngineDir` y funciones similares conservan
sus nombres originales para que los scripts existentes sigan
funcionando.

## Funciones comunes

Algunos ejemplos de la API:

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

Las funciones de lectura y escritura están disponibles en distintos
tamaños: `readByte`, `readSmallInteger`, `readInteger`, `readQword`,
`readFloat`, `readDouble`, `readString` y sus equivalentes
`write...`. Las direcciones pueden ser números o cadenas que el
manejador de símbolos interprete, como `"game.exe+1234"` o el nombre
de un símbolo registrado.

## La referencia completa

La lista completa de funciones se incluye con Fork Engine en el
archivo **`celua.txt`**, en la carpeta de instalación.
**Help > Lua documentation** lo abre. Ese archivo es la referencia
oficial; esta página es solo una descripción general.

Volver a [Inicio](Home.md).
