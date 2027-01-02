<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Com o Fork Engine, você consegue ver o que acontece dentro de um
programa do Windows enquanto ele roda: encontrar valores como vida,
pontuação ou quantidade de itens e acompanhar ou alterar esses valores.
A maioria das pessoas usa em jogos offline, mas ele também é um ótimo
jeito de entender como um programa funciona por dentro.

O Fork Engine é um fork comunitário do Cheat Engine, mantido por
AzeoLXC, com builds para Windows publicadas na
[página de Releases](https://github.com/AzeoLXC/fork-engine/releases).
Não é a versão oficial do Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Use só em programas que são seus ou que você tem permissão para
> inspecionar, de preferência offline. Mexer em jogos online afeta os
> outros jogadores, pode violar as regras do jogo e sua conta pode ser
> banida.

## Download

Baixe a build mais recente em
[Releases](https://github.com/AzeoLXC/fork-engine/releases). São duas
variantes, e as duas trazem as builds x86 e x64:

- **`Fork-Engine_..._universal_Setup.exe`** é a escolha normal. É só
  executar e escolher se a instalação é só para o seu usuário ou
  para todo mundo que usa o PC; instalar só para o seu usuário não
  pede permissão de administrador. O Fork Engine aparece no Menu
  Iniciar e dá para desinstalar depois pelas Configurações do
  Windows, como qualquer outro aplicativo. É essa que o atualizador
  do app baixa.
- **`Fork-Engine_..._portable.zip`** não precisa instalar. Extraia
  onde quiser e execute `forkengine-x86_64.exe` ou
  `forkengine-i386.exe` da pasta extraída. As configurações
  continuam no registro, em
  `HKEY_CURRENT_USER\Software\Fork Engine`, então o portátil vale
  para os arquivos, não para as configurações.

Qualquer que seja a variante, ela traz as duas builds. A que você deve abrir depende do
programa que quer inspecionar, e não apenas da sua versão do Windows:

- **Fork Engine (x64)** para programas de 64 bits. A maioria dos jogos
  e aplicativos modernos do Windows é de 64 bits, então, na maioria
  dos casos, é essa mesmo.
- **Fork Engine (x86)** para programas de 32 bits, incluindo jogos
  mais antigos.

A arquitetura do Fork Engine e a do programa alvo precisam bater. Se
a busca não retornar nada ou o processo não abrir, confira isso antes
de qualquer outra coisa.

Baixe somente da página de Releases deste repositório. O nome de
ferramentas desse tipo é muito usado em downloads falsos, e baixar de
um site qualquer é um jeito fácil de acabar com algo que você não
queria.

## Sua primeira busca

O passo a passo básico é este, usando um valor do jogo que dá para
ver na tela:

1. Inicie o jogo ou programa e anote um valor que você consegue
   mudar, como sua pontuação, vida ou quantidade de itens.
2. Abra o Fork Engine e use o seletor de processos para escolher o
   programa em execução.
3. Digite o valor atual no campo de busca e clique em **First Scan**.
   Normalmente aparece uma lista enorme de endereços possíveis. É
   assim mesmo.
4. Volte ao programa e mude o valor, por exemplo gastando um item ou
   tomando dano.
5. Digite o novo valor e clique em **Next Scan**. A lista fica menor
   a cada busca.
6. Repita até sobrar um ou poucos endereços. Dê um clique duplo no
   endereço para adicioná-lo à sua lista; aí é só editar o valor ou
   marcar a caixinha para congelá-lo.

Se você não sabe o valor exato, comece pela busca de valor inicial
desconhecido (unknown initial value) e vá estreitando a lista com as
buscas de valor aumentado ou diminuído, conforme o número muda no
programa.

## O que mais ele faz?

Depois que você pega o jeito das buscas básicas, tem bem mais coisa:

- Um debugger e um disassembler para acompanhar o que um programa
  está fazendo
- Scripts em Lua para automatizar buscas e criar pequenas ferramentas
- Pointer scanning, para que um endereço que você encontrou possa ser
  encontrado de novo depois que o programa reinicia
- Um criador de trainers, para transformar suas alterações em um
  arquivo independente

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

O recurso comunitário CE Share, vindo do upstream, vem desligado por
padrão: não aparece nenhuma janela de configuração na primeira
execução e nenhuma lista de servidores é baixada na inicialização. Os
arquivos dele continuam sendo distribuídos para ativação manual. Para
ativar, renomeie `autorun/ceshare.lua.disabled` de volta para
`ceshare.lua` e reinicie o Fork Engine.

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
- **O Windows ou seu antivírus acusa o download:** ferramentas que
  inspecionam a memória de outros programas costumam acionar o
  antivírus mesmo. Confira se o arquivo veio da página de Releases
  deste repositório e não desligue sua proteção só para rodar uma
  cópia baixada de outro lugar. Se o antivírus acusar uma release
  daqui, abra uma issue informando as versões do seu Windows e do seu
  antivírus, para podermos investigar.

## Compilado a partir do código-fonte

O Fork Engine é feito para ser independente e auditável. O
aplicativo, o Lua, o debugger VEH, o speedhack, os tutoriais, o
launcher, as bibliotecas do TCC, o agente Java e os hooks de Direct3D
são compilados no CI a partir do código-fonte deste repositório.
SQLite, LuaFileSystem, libipt e libmikmod são incluídos em
`third_party/`, com as licenças dos projetos originais. Os únicos
binários pré-compilados restantes são `dbghelp.dll`/`symsrv.dll`, da
Microsoft. Os stubs de trainer independente também são compilados
no CI a partir do código-fonte.

Todos os componentes de terceiros, seus responsáveis e suas licenças
estão listados em [THIRD_PARTY.md](THIRD_PARTY.md). Os instaladores
das releases acompanham um `SHA256SUMS.txt` para verificar os
downloads.

## Sobre este fork

Este fork é mantido por [AzeoLXC](https://github.com/AzeoLXC). O link
**Fork maintained by AzeoLXC** na janela About do aplicativo abre este
repositório, então dá para conferir se saiu uma build nova com um
clique.

Encontrou um problema neste fork, ou tem uma pergunta sobre uma
release? Use o [GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

O Fork Engine é baseado no Cheat Engine, do projeto upstream em
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Todo o crédito pela ferramenta original é do autor dela, Dark Byte, e
dos contribuidores do projeto.

Os componentes de terceiros, seus responsáveis e suas licenças estão
listados em [THIRD_PARTY.md](THIRD_PARTY.md).
