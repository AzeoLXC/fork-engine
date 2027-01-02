# Auto Assembler

Com o Auto Assembler, em vez de só congelar valores, você faz patch
direto no código do programa alvo. O script encontra uma instrução,
troca essa instrução por um salto para o seu próprio código, faz algo
extra ali e salta de volta. Bem feito, um único script continua
funcionando depois de reiniciar o jogo e até após atualizações que
quebrariam uma lista de endereços comum.

## Anatomia de um script

Todo script tem uma seção `[ENABLE]`, que aplica o patch, e uma seção
`[DISABLE]`, que desfaz o patch:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // seu código aqui, depois a instrução original
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

O que cada parte faz:

- `aobscanmodule` procura um padrão de bytes (um "array of bytes")
  dentro de um módulo, para o script achar o lugar certo mesmo quando
  os endereços mudam de uma execução para outra. Os curingas `x` e
  `?` no padrão servem para ignorar os bytes que mudam entre
  versões.
- `alloc` reserva memória perto do ponto de injeção para o seu código.
- `registersymbol` dá um nome ao ponto de injeção, para a seção
  `[DISABLE]` e outros scripts conseguirem encontrá-lo depois.
- A seção `[DISABLE]` precisa restaurar os bytes originais exatamente
  como eram. Um script que não desativa direito vai acabar derrubando o
  programa alvo, mais cedo ou mais tarde.

## Escrevendo um script

1. Encontre a instrução primeiro: use
   **Find out what writes to this address** na janela principal, como
   descrito em [Memory View](Memory-View.md).
2. No Memory View, selecione a instrução e use
   **Tools > Auto Assemble**, depois o menu de templates para gerar um
   script inicial (code injection, AOB injection e outros).
3. Escreva o seu código mantendo a instrução original, a menos que a
   ideia seja justamente remover o efeito dela.
4. Teste ativar e desativar algumas vezes. O programa tem que
   continuar rodando nos dois casos, sempre.

## Dicas

- Prefira buscas AOB a endereços fixos; endereços fixos quebram na
  próxima atualização do jogo.
- Deixe o padrão o mais curto possível, mas ainda único. O assembler
  avisa quando um padrão encontra mais de uma ocorrência.
- Dá para embutir [Lua](Lua.md) no script com blocos `{$lua}`, para
  aquelas preparações que são bem mais fáceis em Lua do que em
  assembly.

Voltar para [Home](Home.md).
