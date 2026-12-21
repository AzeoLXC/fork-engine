# Pointer Scan

Os endereços que você encontra na busca normalmente mudam toda vez
que o programa reinicia. Os dados mudaram de lugar, então o endereço
da sessão passada agora aponta para qualquer coisa. Um **ponteiro** é
um endereço que guarda outro endereço, e os programas mantêm ponteiros
estáveis para os objetos importantes deles. O pointer scanner trabalha
de trás para frente: parte do endereço que você encontrou e vai até um
ponto de partida estável, normalmente dentro do módulo principal do
programa.

## A ideia em um parágrafo

Seu valor de vida fica em algum endereço que muda a cada execução.
Mas, em algum lugar, há um ponteiro guardando esse endereço, e outro
ponteiro guardando o endereço desse ponteiro, e assim por diante, até
chegar a um ponto fixo no próprio arquivo do programa. Essa cadeia,
escrita como `game.exe+1234` mais uma lista de offsets, chega ao lugar
certo em toda execução.

## Fazendo a busca

1. Encontre o endereço do jeito normal primeiro, como em
   [Anexar a um processo](Attach-to-Process.md).
2. Clique com o botão direito nele e escolha
   **Pointer scan for this address**.
3. Na primeira vez, deixe os valores padrão. Um **max level** maior
   encontra cadeias mais longas, mas demora bem mais e traz muito mais
   resultados.
4. Quando a busca terminar, reinicie o programa alvo, encontre o valor
   de novo no endereço novo dele e use **Pointer scanner > Rescan
   memory** com esse novo endereço. As cadeias que ainda apontam para
   o lugar certo ficam; o resto sai da lista.
5. Repita o rescan depois de mais uma ou duas reinicializações. O que
   sobra normalmente é uma lista curta de cadeias confiáveis.
6. Clique duas vezes em um resultado para adicioná-lo à sua lista de
   endereços como uma entrada de ponteiro.

## Dicas

- Prefira cadeias que começam no módulo principal (`game.exe+...`) a
  cadeias que começam em alocações de heap; cadeias baseadas em módulo
  sobrevivem melhor a reinicializações.
- Cadeia curta, com offsets pequenos, costuma ser mais confiável do
  que cadeia longa com offsets enormes.
- Refazer a busca em outro save ou em outra fase é um bom filtro
  extra.
- Se nenhuma cadeia sobrar, pode ser que o valor seja acessado pelo
  código, sem um ponteiro estável no caminho. Um script de
  [Auto Assembler](Auto-Assembler.md) que faz hook na instrução que
  acessa o valor é a alternativa comum.

Voltar para [Home](Home.md).
