# Tutoriais

O Fork Engine vem com os clássicos programas de tutorial:
programas de treino com valores conhecidos, feitos para você
aprender a usar o scanner sem precisar de um jogo de verdade. Você
abre pelo menu **Help**:

- **Fork Engine Tutorial** - o tutorial de 32 bits. Anexe com o
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - o tutorial de 64 bits. Anexe com
  o **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - alguns jogos pequenos para treinar
  quando o básico já estiver fácil.

## O que as etapas ensinam

O tutorial cobre as habilidades principais, em ordem:

1. Buscas por valor exato e refinamento dos resultados.
2. Buscas por valor inicial desconhecido (aumentado/diminuído) para
   números escondidos.
3. Valores float e double, como barras de vida que não são números
   inteiros.
4. Descobrir o que escreve em um endereço e lidar com código que mexe
   com vários objetos de uma vez.
5. Ponteiros: valores que mudam a cada execução, e como rastreá-los.
   A página [Pointer Scan](Pointer-Scan.md) mostra a versão
   automatizada disso.
6. Injeção de código com o [Auto Assembler](Auto-Assembler.md).
7. Estruturas de dados, para que um endereço encontrado leve ao resto
   dos campos de um objeto.

## Como aproveitar ao máximo

- Na primeira vez, faça as etapas em ordem: as seguintes assumem que
  você já fez as anteriores.
- Se uma busca não encontrar nada, confira primeiro se a build combina
  (tutorial x86 com Fork Engine x86) e depois releia o texto da etapa.
  O [FAQ](FAQ.md) lista as armadilhas mais comuns.
- Depois que uma etapa funcionar, repita com outro método. Por
  exemplo: resolva a etapa de ponteiros manualmente, depois de novo com o
  pointer scanner, e compare os dois jeitos.

Quando o tutorial ficar chato, você está pronto para um jogo offline
de verdade. Comece por [Anexar a um processo](Attach-to-Process.md).

Voltar para [Home](Home.md).
