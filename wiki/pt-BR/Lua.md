# Lua

O Fork Engine vem com Lua embutido, então tables e trainers conseguem
automatizar buscas, criar janelas personalizadas, reagir a hotkeys e
fazer cálculos que uma lista de endereços comum não faz. Se uma table
pede para executar um script Lua quando você a abre, é disso que esta
página fala.

## Onde os scripts ficam

- **Table > Show Cheat Table Lua Script** edita o script salvo dentro
  da table atual. Ele roda quando a table carrega (pede confirmação
  antes, a menos que você tenha desativado esse aviso).
- **Memory View > Tools > Lua Engine** abre um console interativo para
  você experimentar direto no processo aberto.
- Scripts de [Auto Assembler](Auto-Assembler.md) também podem chamar
  Lua com o bloco `{$lua}`.

## Observação sobre a versão

O Fork Engine tem numeração de versão própria, começando em 0.0.1.
Por isso, `getCEVersion()` retorna um número pequeno (por exemplo,
`0.04` para a versão 0.0.2), e não os valores 7.x do Cheat Engine
oficial. Scripts que verificam `getCEVersion()` contra um mínimo 7.x
vão achar que o Fork Engine é antigo demais. Se você escreve scripts
para o Fork Engine, verifique os recursos de que precisa em vez de
exigir uma versão mínima, ou aceite explicitamente a faixa 0.0x.

Os nomes das funções não mudam, por compatibilidade: `getCEVersion`,
`getCheatEngineDir` e outras mantêm os nomes do upstream, para os
scripts que já existem continuarem funcionando.

## Funções comuns

Uma pequena amostra da API:

```lua
local hp = readInteger("game.exe+1234")   -- lê um valor de 4 bytes
writeInteger("game.exe+1234", 999)        -- escreve de volta
print(getCEVersion())                     -- versão do Fork Engine
local list = getAddressList()             -- a lista de endereços
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- congela essa entrada
```

Leitura e escrita vêm em tamanhos: `readByte`, `readSmallInteger`,
`readInteger`, `readQword`, `readFloat`, `readDouble`, `readString`
e as versões `write...` correspondentes. O endereço pode ser um
número ou uma string que o interpretador de símbolos entende, como
`"game.exe+1234"` ou o nome de um símbolo registrado.

## A referência completa

A lista completa de funções acompanha o Fork Engine como
**`celua.txt`** na pasta de instalação. **Help > Lua documentation**
abre esse arquivo. Ele é a referência oficial; esta página é só um
resumo.

Voltar para [Home](Home.md).
