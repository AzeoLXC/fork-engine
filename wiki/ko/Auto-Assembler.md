# Auto Assembler

Auto Assembler를 쓰면 값을 고정하는 데서 그치지 않고 대상
프로그램의 코드 자체를 패치할 수 있어요. 스크립트가 명령어를 찾아
직접 짠 코드로 점프하게 바꿔 놓고, 거기서 할 일을 마친 뒤 다시
돌아오는 방식이에요. 잘 만들어 두면, 주소 목록이 깨지는 재시작이나
게임 업데이트를 겪고도 스크립트 하나가 계속 동작해요.

## 스크립트 구조

스크립트마다 패치를 적용하는 `[ENABLE]` 섹션과, 그걸 되돌리는
`[DISABLE]` 섹션이 있어요.

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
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

짚고 넘어갈 부분은 이래요.

- `aobscanmodule`은 모듈 안에서 바이트 패턴("array of bytes")을
  찾기 때문에, 실행할 때마다 주소가 옮겨 가도 스크립트가 제자리를
  찾아가요. 패턴에 `x`와 `?` 와일드카드를 쓰면 버전마다 바뀌는
  바이트는 무시할 수 있어요.
- `alloc`은 주입 지점 근처에 코드용 메모리를 잡아 둬요.
- `registersymbol`은 주입 지점에 이름을 붙여서 `[DISABLE]` 섹션이나
  다른 스크립트가 다시 찾을 수 있게 해 줘요.
- 비활성화 섹션에서는 원본 바이트를 정확히 되돌려 놔야 해요.
  깔끔하게 끌 수 없는 스크립트는 언젠가 대상 프로그램을 종료시켜요.

## 어떻게 작성하나요?

1. 먼저 명령어부터 찾으세요. [Memory View](Memory-View.md)에서
   설명한 대로 메인 창의 **Find out what writes to this address**를
   쓰면 돼요.
2. Memory View에서 명령어를 고르고 **Tools > Auto Assemble**을 연
   뒤, 템플릿 메뉴에서 시작 스크립트(코드 주입, AOB 주입 등)를
   만드세요.
3. 효과를 일부러 없애려는 게 아니라면 원본 명령어는 그대로 두고,
   그 옆에 직접 짠 코드를 채워 넣으세요.
4. 켜고 끄기를 몇 번 반복해 보세요. 대상 프로그램이 매번 멀쩡해야
   해요.

## 팁

- 고정 주소보다는 AOB 스캔을 쓰는 편이 좋아요. 고정 주소는 다음
  게임 업데이트에서 깨지기 마련이에요.
- 패턴은 다른 곳과 겹치지 않는 선에서 최대한 짧게 잡으세요.
  패턴이 두 군데 이상 걸리면 어셈블러가 경고해요.
- 스크립트 안에 `{$lua}` 블록으로 [Lua](Lua.md)를 끼워 넣을 수도
  있어서, 어셈블리보다 Lua가 편한 설정 작업은 그쪽으로 넘기면 돼요.

[홈](Home.md)으로 돌아가세요.
