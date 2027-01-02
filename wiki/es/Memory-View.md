# Memory View

Memory View es donde ves el código real y la memoria sin procesar
del programa de destino. Ábrela con el botón **Memory View** de la
ventana principal, o haz clic derecho en una dirección y elige
**Browse this memory region**.

## Las dos partes

- **Parte superior: el desensamblador.** Muestra el código máquina
  del programa como instrucciones en lenguaje ensamblador, con las
  direcciones a la izquierda. Puedes desplazarte por el código,
  saltar a una dirección con **Ctrl+G**, buscar instrucciones y
  seguir saltos y llamadas.
- **Parte inferior: la vista hexadecimal.** Muestra los bytes de la
  memoria sin procesar, con una columna de texto a la derecha. Es
  útil para revisar estructuras de datos, cadenas y los valores
  cercanos a una dirección que encontraste mediante un escaneo.

## Qué puedes hacer aquí

- **Ver qué escribe en una dirección.** Haz clic derecho en una
  dirección de la ventana principal y elige
  **Find out what writes to this address**. Fork Engine establece un
  punto de interrupción y enumera las instrucciones que cambian ese
  valor. Por lo general, este es el primer paso para crear un script
  de [Auto Assembler](Auto-Assembler.md) que intercepte el código en
  lugar de congelar un valor.
- **Ver qué accede a una dirección.** Es similar, pero también
  registra las lecturas, lo que ayuda cuando quieres entender cómo
  se usa un valor.
- **Establecer puntos de interrupción** en instrucciones para pausar
  el programa en ese lugar e inspeccionar los registros y la pila.
- **Editar bytes directamente** en la vista hexadecimal para hacer
  pruebas rápidas. Primero guarda una copia de tu tabla de trucos:
  un byte incorrecto puede hacer que el programa de destino se
  cierre.

## Una advertencia

El depurador pausa el programa de destino. Los juegos en línea y los
sistemas anti-cheat detectan esto, y un proceso pausado también
puede activar los watchdogs. Limita la depuración a programas sin
conexión que tengas permiso para inspeccionar, como se indica en la
página de [Inicio](Home.md).

Si el código desensamblado no tiene sentido, lo más probable es que
estés viendo datos en lugar de código, o que la versión asociada no
sea la correcta. Revisa el [FAQ](FAQ.md).

Volver a [Inicio](Home.md).
