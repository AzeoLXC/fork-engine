# Anexar a um processo

Antes de buscar qualquer coisa, o Fork Engine precisa abrir o
programa que você quer inspecionar. Isso é o que chamamos de anexar a
um processo (attach to a process).

## Abrindo um processo

1. Abra primeiro o programa alvo e chegue a um ponto em que o valor
   que interessa esteja visível na tela.
2. No Fork Engine, clique no botão de processo no canto superior
   esquerdo (o ícone de computador) ou use **File > Open Process**.
3. Escolha seu programa na lista e clique em **Open**. Se der certo,
   o nome do processo aparece no topo da janela principal.

A lista mostra os programas abertos, com os ícones de cada um. Se o
seu não estiver lá, pode ser que ele ainda não esteja rodando, ou que
esteja rodando como outro usuário ou com permissão de administrador.
Nesse caso, abrir o Fork Engine como administrador costuma resolver.

## Escolha a build certa

Use a build correspondente ao programa alvo:

- Programa de 64 bits: **Fork Engine (x64)**
- Programa de 32 bits: **Fork Engine (x86)**

Com a build errada, o processo pode nem abrir, ou a busca pode não
retornar nada mesmo com o valor bem na sua frente.

## Sua primeira busca

1. Digite o valor que você vê no programa na caixa **Value** e clique
   em **First Scan**.
2. Volte ao programa e mude o valor (leve dano, gaste dinheiro, pegue
   um item).
3. Digite o novo valor e clique em **Next Scan**. Repita até sobrarem
   só poucos endereços.
4. Dê um clique duplo em um endereço para jogá-lo na lista de
   endereços, na parte de baixo da janela, onde dá para congelar ou
   editar o valor.

Se o número exato não aparece na tela, buscas como
**Increased value** ou **Decreased value** funcionam sem você saber
o valor.

## Observações

- Alguns programas se protegem contra isso. O Fork Engine não
  consegue anexar a qualquer processo, e isso é esperado.
- Fechar o programa alvo encerra a sessão. Os endereços que você
  encontrou podem mudar da próxima vez; a página
  [Pointer Scan](Pointer-Scan.md) explica como achar endereços que
  continuam válidos.

Voltar para [Home](Home.md).
