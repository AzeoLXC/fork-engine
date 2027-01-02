# Sobre o Fork Engine

O Fork Engine é um scanner de memória, debugger e disassembler para
Windows. Você escolhe um programa que já está rodando, busca valores
na memória dele e depois acompanha, congela ou altera esses valores.
Além da busca simples, ele inclui um [Memory View](Memory-View.md)
completo com disassembler e debugger, scripts de
[Auto Assembler](Auto-Assembler.md) para patches de código, um
[pointer scanner](Pointer-Scan.md) e scripts em [Lua](Lua.md) para
automação e trainers.

## De onde ele vem

O Fork Engine é baseado no Cheat Engine, de Dark Byte e
contribuidores, e mantido como um fork da comunidade por AzeoLXC. A
engine, os formatos de arquivo e a API de scripts vêm do projeto
upstream, e o fork mantém tudo compatível de propósito: cheat tables
`.CT`, trainers `.CETRAINER`, scripts Lua e plugins que você já tem
continuam funcionando.

O que o fork muda:

- Nome, logo e numeração de versão próprios (começando em 0.0.1),
  para nunca se passar pela versão oficial.
- Um único instalador com as builds x64 e x86, opção de instalar só
  para o seu usuário ou para todos os usuários da máquina, e um
  desinstalador comum.
- Sem anúncios, sem microtransações e sem botões de doação. O Fork
  Engine é um projeto sem doações.
- Links de ajuda que apontam para esta wiki e para o
  [repositório no GitHub](https://github.com/AzeoLXC/fork-engine) em
  vez do site upstream.
- Configurações guardadas separadamente das do Cheat Engine oficial,
  para os dois conviverem no mesmo PC sem problema. Suas
  configurações antigas do Cheat Engine não são importadas
  automaticamente.

## Qual build devo usar?

- **Fork Engine (x64)** para programas de 64 bits. A maioria dos jogos
  e aplicativos modernos do Windows é de 64 bits, então, na maioria
  dos casos, é essa mesmo.
- **Fork Engine (x86)** para programas de 32 bits, incluindo jogos
  mais antigos.

O Fork Engine e o programa alvo precisam ser da mesma arquitetura. Se
a busca não retornar nada ou o processo não abrir, confira isso antes
de qualquer outra coisa. Para outros problemas, veja o [FAQ](FAQ.md).

Voltar para [Home](Home.md).
