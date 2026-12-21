# Memory View

Memory View es donde ves el código de verdad y la memoria tal cual
del programa. Ábrela con el botón **Memory View** de la ventana
principal, o con clic derecho en una dirección y
**Browse this memory region**.

## Las dos partes

- **Arriba, el desensamblador.** Muestra el código máquina del programa
  como instrucciones en ensamblador, con las direcciones a la
  izquierda. Puedes moverte por el código, saltar a una dirección con
  **Ctrl+G**, buscar instrucciones y seguir saltos y llamadas.
- **Abajo, la vista hexadecimal.** Los bytes de la memoria tal cual,
  con una columna de texto a la derecha. Viene bien para revisar
  estructuras de datos, cadenas y los valores que rodean a una
  dirección que encontraste escaneando.

## Qué puedes hacer aquí

- **Ver qué escribe en una dirección.** Clic derecho en una dirección
  de la ventana principal y **Find out what writes to this address**.
  Fork Engine pone un breakpoint y te lista las instrucciones que
  cambian ese valor. Suele ser el primer paso para un script de
  [Auto Assembler](Auto-Assembler.md) que parchee el código en vez de
  congelar un valor.
- **Ver qué accede a una dirección.** Lo mismo, pero también captura
  las lecturas, útil cuando quieres entender cómo se usa un valor.
- **Poner breakpoints** en instrucciones para pausar el programa justo
  ahí y mirar los registros y la pila.
- **Editar bytes a mano** en la vista hexadecimal, para pruebas
  rápidas. Guarda antes una copia de tu tabla: un byte mal puesto
  puede tumbar el programa.

## Una advertencia

El debugger pausa el programa. Los juegos online y los sistemas
anti-cheat se dan cuenta de eso, y un proceso pausado también puede
hacer saltar watchdogs. Deja la depuración para programas offline que
tengas permiso para inspeccionar, como se dice en la página de
[Inicio](Home.md).

Si el desensamblado no tiene ningún sentido, lo más probable es que
estés mirando datos en vez de código, o que la build conectada no sea
la correcta. Échale un ojo al [FAQ](FAQ.md).

Volver a [Inicio](Home.md).
