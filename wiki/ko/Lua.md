# Lua

Fork Engine에는 Lua가 내장돼 있어서, 테이블과 트레이너가 스캔을
자동화하고, 창을 직접 만들고, 단축키를 받아 처리하고, 주소
목록만으로는 안 되는 계산까지 할 수 있어요. 테이블을 열 때 Lua
스크립트를 실행하겠냐고 묻는다면, 이 페이지에서 다루는 게 바로 그
스크립트예요.

## 스크립트는 어디에 있나요?

- **Table > Show Cheat Table Lua Script**에서는 지금 테이블 안에
  저장된 스크립트를 편집할 수 있어요. 테이블을 불러올 때 실행되는데,
  확인 창을 꺼 두지 않았다면 먼저 물어보고 실행해요.
- **Memory View > Tools > Lua Engine**은 연결된 프로세스를 놓고
  이것저것 시험해 볼 수 있는 대화형 콘솔을 열어요.
- [Auto Assembler](Auto-Assembler.md) 스크립트에서도 `{$lua}` 블록으로
  Lua를 호출할 수 있어요.

## 버전에 대해 알아 둘 점

Fork Engine은 0.0.1부터 시작하는 자체 버전 번호를 써요. 그래서
`getCEVersion()`은 공식 Cheat Engine의 7.x 값이 아니라 작은 숫자를
반환해요(예: 버전 0.0.2에서는 `0.04`). `getCEVersion()`을 7.x
최소 버전과 비교하는 스크립트는 Fork Engine이 너무 오래됐다고
판단해 버려요. Fork Engine용 스크립트를 짠다면 최소 버전 체크
대신 필요한 기능이 있는지 확인하거나, 0.0x 범위를 따로 허용해
주세요.

함수 이름은 호환성을 위해 그대로 뒀어요. `getCEVersion`,
`getCheatEngineDir` 같은 업스트림 이름을 유지해서 기존 스크립트가
계속 동작해요.

## 자주 쓰는 함수

맛보기로 몇 개만 보면 이래요.

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

읽기와 쓰기는 크기마다 함수가 따로 있어요. `readByte`,
`readSmallInteger`, `readInteger`, `readQword`, `readFloat`,
`readDouble`, `readString`과, 여기에 대응하는 `write...` 버전들이
있어요. 주소는 숫자여도 되고, `"game.exe+1234"`처럼 심볼
핸들러가 해석할 수 있는 문자열이나 등록된 심볼 이름이어도 돼요.

## 전체 레퍼런스

전체 함수 목록은 설치 폴더에 **`celua.txt`** 파일로 함께 들어
있어요. **Help > Lua documentation**에서 열 수 있어요. 그 파일이
공식 레퍼런스고, 이 페이지는 개요일 뿐이에요.

[홈](Home.md)으로 돌아가세요.
