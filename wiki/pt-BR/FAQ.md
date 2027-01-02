# FAQ

## O Fork Engine é o mesmo que o Cheat Engine?

É um fork: baseado no Cheat Engine, de Dark Byte e contribuidores,
mas mantido separadamente por AzeoLXC, com nome, logo, instalador e
numeração de versão próprios. Tables, trainers, scripts Lua e plugins
continuam compatíveis. As diferenças estão na página
[Sobre](About.md).

## É pago? Cadê o botão de doação?

Não tem botão nenhum. O Fork Engine é um projeto sem doações: sem
Patreon, sem anúncios e sem microtransações. Se alguma página de
download pedir dinheiro, não é nossa. Baixe da
[página de Releases no GitHub](https://github.com/AzeoLXC/fork-engine/releases).

## Meu antivírus sinaliza o instalador. Ele está infectado?

Scanners de memória e debuggers têm cara de malware para o antivírus:
eles abrem outros processos e alteram a memória deles. Isso dispara
detecções genéricas mesmo em build limpa. Baixe somente da página
oficial de Releases acima e, para ter certeza, confira o download com
o `SHA256SUMS.txt` publicado. O `SECURITY.md` do repositório explica
como fazer essa verificação.

## As buscas não encontram nada. O que está errado?

Normalmente é uma destas, nesta ordem:

1. **Build errada.** Um alvo de 64 bits precisa do
   **Fork Engine (x64)**; um alvo de 32 bits precisa do
   **Fork Engine (x86)**.
2. **Tipo de valor errado.** A vida mostrada como barra pode ser um
   float, e não um inteiro de 4 bytes. Tente o tipo **All**, ou busque
   por valor aumentado/diminuído em vez do valor exato.
3. **O número na tela está arredondado.** Uma barra mostrando 100 pode
   guardar 99,6 por trás. Nesse caso, busca float com a opção de
   exibição arredondada ajuda.
4. **O processo está protegido.** Alguns programas, principalmente
   jogos online com anti-cheat, bloqueiam a abertura de vez.

## O endereço funcionava ontem e hoje está errado.

Isso é normal: os dados mudaram de lugar. Use o
[Pointer Scan](Pointer-Scan.md) para achar cadeias que continuam
valendo depois de reiniciar, ou um script de
[Auto Assembler](Auto-Assembler.md) que faz hook no código.

## Uma table diz que precisa do Cheat Engine 7.x e se recusa a rodar.

As versões do Fork Engine começam em 0.0.1, então `getCEVersion()`
retorna um número pequeno como `0.04`. Scripts com uma verificação
rígida de versão 7.x interpretam isso como "antigo demais". Os recursos
estão todos lá; o problema é só a verificação. Veja a página
[Lua](Lua.md) para os detalhes e para saber como contornar.

## Para onde foram minhas configurações do Cheat Engine?

O Fork Engine guarda as configurações separado do Cheat Engine
oficial, para os dois conviverem no mesmo PC. As configurações antigas
não são importadas automaticamente: configure uma vez no Fork Engine
e fica salvo.

## Cadê o CE Share?

Desativado por padrão. O Fork Engine não mostra a configuração
inicial da comunidade do upstream nem busca a lista de servidores do
cheatengine.org ao iniciar. Os arquivos do CE Share continuam
incluídos: renomeie `autorun/ceshare.lua.disabled` de volta para
`ceshare.lua` e reinicie para ativar manualmente.

## Onde relato um bug ou peço ajuda?

Abra uma issue no
[repositório no GitHub](https://github.com/AzeoLXC/fork-engine).
Informe a sua versão do Fork Engine, se usou a build x64 ou a x86 e o
que você estava fazendo quando deu errado. Print ajuda muito.

Voltar para [Home](Home.md).
