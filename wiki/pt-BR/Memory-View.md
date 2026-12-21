# Memory View

É no Memory View que você enxerga o código de verdade e a memória
pura do programa alvo. Abra pelo botão **Memory View** na janela
principal, ou clique com o botão direito em um endereço e escolha
**Browse this memory region**.

## Parte de cima e parte de baixo

- **Em cima: o disassembler.** Ele mostra o código de máquina do
  programa como instruções assembly, com os endereços à esquerda.
  Você pode rolar, pular para um endereço com **Ctrl+G**, buscar
  instruções e seguir saltos e chamadas.
- **Embaixo: a visualização em hexadecimal.** Os bytes crus da
  memória, com uma coluna de texto à direita. Serve para conferir
  estruturas de dados, strings e os valores ao redor de um endereço
  que você encontrou na busca.

## O que dá para fazer aqui

- **Descobrir o que escreve em um endereço.** Clique com o botão
  direito em um endereço na janela principal e escolha
  **Find out what writes to this address**. O Fork Engine coloca um
  breakpoint e lista as instruções que mudam o valor. Esse costuma ser
  o primeiro passo para chegar a um script de
  [Auto Assembler](Auto-Assembler.md) que faz hook no código em vez de
  congelar um valor.
- **Descobrir o que acessa um endereço.** A mesma ideia, mas pegando
  também as leituras, o que ajuda a entender como um valor é usado.
- **Colocar breakpoints** nas instruções, para pausar o programa bem
  ali e inspecionar os registradores e a stack.
- **Editar os bytes direto** na visualização em hexadecimal, para
  testes rápidos. Salve uma cópia da sua table antes: um byte errado
  pode travar o programa alvo.

## Um aviso

O debugger pausa o programa alvo. Jogos online e sistemas anti-cheat
percebem isso, e um processo pausado também pode acionar watchdogs.
Deixe a depuração para programas offline que você tem permissão para
inspecionar, como diz a página [Home](Home.md).

Se o disassembly não fizer sentido nenhum, provavelmente você está
vendo dados, não código, ou está com a build errada anexada. Veja o
[FAQ](FAQ.md).

Voltar para [Home](Home.md).
