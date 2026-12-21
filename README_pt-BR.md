# Fork Engine

Com o Fork Engine, você consegue ver o que acontece dentro de um
programa do Windows enquanto ele roda: encontrar valores como vida,
pontuação ou quantidade de itens e acompanhar ou alterar esses valores
em tempo real. A maioria das pessoas usa em jogos offline, mas ele
também é um ótimo jeito de entender como um programa funciona por
dentro.

O Fork Engine é um fork da comunidade do Cheat Engine, mantido por
AzeoLXC, com builds para Windows publicadas na
[página de Releases](https://github.com/AzeoLXC/fork-engine/releases).
Ele é separado da versão oficial do Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Use só em programas que são seus ou que você tem permissão para
> inspecionar, de preferência offline. Mexer em jogos online afeta os
> outros jogadores, pode violar as regras do jogo e ainda render um
> banimento da sua conta.

## Download

Baixe a build mais recente em
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Há um
único instalador, **`Fork-Engine_..._Setup.exe`**. É só executar e
escolher se a instalação é só para o seu usuário ou para todo mundo
que usa o PC; a opção por usuário não pede permissão de administrador.
O Fork Engine aparece no Menu Iniciar e dá para desinstalar depois
pelas Configurações do Windows, como qualquer outro aplicativo.

O instalador traz as duas builds. A que você deve abrir depende do
programa que quer inspecionar, e não apenas da sua versão do Windows:

- **Fork Engine (x64)** para programas de 64 bits. A maioria dos jogos
  e aplicativos modernos do Windows é de 64 bits, então, na maioria
  dos casos, é essa mesmo.
- **Fork Engine (x86)** para programas de 32 bits, incluindo jogos
  mais antigos.

O Fork Engine e o programa alvo precisam ser da mesma arquitetura. Se
a busca não retornar nada ou o processo não abrir, confira isso antes
de qualquer outra coisa.

Baixe somente da página de Releases deste repositório. Ferramentas
desse tipo são isca comum para download falso, e baixar de site
aleatório é um jeito fácil de acabar com algo que você não queria.

## Sua primeira busca

O passo a passo básico é este, usando um valor do jogo que dá para
ver na tela:

1. Inicie o jogo ou programa e anote um valor que você consegue
   mudar, como sua pontuação, vida ou quantidade de itens.
2. Abra o Fork Engine e use o seletor de processos para escolher o
   programa em execução.
3. Digite o valor atual na caixa de busca e clique em **First Scan**.
   Normalmente aparece uma lista enorme de endereços possíveis. É
   assim mesmo.
4. Volte ao programa e mude o valor, por exemplo gastando um item ou
   levando dano.
5. Digite o novo valor e clique em **Next Scan**. A lista fica menor
   a cada rodada.
6. Repita até sobrar um ou poucos endereços. Dê um clique duplo no
   endereço para jogá-lo na sua lista; aí é só editar o valor ou
   marcar a caixinha para congelá-lo.

Se você não sabe o valor exato, comece pela busca de valor inicial
desconhecido (unknown initial value) e vá refinando com as buscas de
valor aumentado ou diminuído, conforme o número muda no programa.

## O que mais ele faz?

Depois que você pega o jeito das buscas básicas, tem bem mais coisa:

- Um debugger e um disassembler para acompanhar o que um programa
  está fazendo
- Scripts em Lua para automatizar buscas e criar pequenas ferramentas
- Pointer scanning, para que um endereço que você encontrou possa ser
  encontrado de novo depois que o programa reinicia
- Um criador de trainers, para transformar suas alterações em um
  arquivo que funciona sozinho

Nada disso é necessário para começar: as buscas básicas já resolvem a
maior parte do que as pessoas querem fazer com o Fork Engine.

## Compatibilidade

Mudou o nome, não o formato. Cheat tables
(`.CT`), trainers (`.CETRAINER`), scripts Lua e plugins do Cheat
Engine continuam funcionando como antes.

A única exceção são as configurações: o Fork Engine guarda as dele em
`HKEY_CURRENT_USER\Software\Fork Engine`, separado da instalação
oficial do Cheat Engine. Ou seja, suas configurações atuais do Cheat
Engine não vêm junto.

## Se algo der errado

- **O processo não abre:** confira primeiro se a arquitetura bate. Se
  o programa alvo roda como administrador, talvez o Fork Engine
  também precise rodar assim. Alguns programas se protegem de
  propósito; não tente contornar isso.
- **Sem resultados, ou a lista esvazia:** o valor na tela pode estar
  arredondado, armazenado como outro tipo ou ter mudado por outro
  motivo entre uma busca e outra. Comece uma busca nova e tente outro
  tipo de valor.
- **O endereço para de funcionar depois de reiniciar:** isso é
  esperado. Os endereços mudam entre execuções, e é para isso que
  servem o pointer scanning e as cheat tables salvas.
- **O Windows ou seu antivírus sinaliza o download:** ferramentas que
  inspecionam a memória de outros programas costumam acionar o
  antivírus mesmo. Confira se o arquivo veio da página de Releases
  deste repositório e não desligue sua proteção só para rodar uma
  cópia baixada de outro lugar. Se uma release daqui for sinalizada,
  abra uma issue informando as versões do seu Windows e do seu
  antivírus, para a gente poder investigar.

## Sobre este fork

Este fork é mantido por [AzeoLXC](https://github.com/AzeoLXC). O link
**Fork maintained by AzeoLXC** na janela About do aplicativo abre este
repositório, então dá para conferir se saiu uma build nova em um
clique.

Encontrou um problema neste fork, ou tem uma pergunta sobre uma
release? Use o [GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

O Fork Engine é baseado no Cheat Engine, do projeto upstream em
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Todo o crédito pela ferramenta original é do autor dela, Dark Byte, e
dos contribuidores do projeto.
