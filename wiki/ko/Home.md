# Fork Engine 위키

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

여기는 Fork Engine 위키예요. Fork Engine은 실행 중인 Windows
프로그램의 속을 들여다보는 도구로, 체력, 점수, 아이템 개수 같은
값을 찾아 프로그램이 돌아가는 동안 지켜보거나 직접 바꿀 수
있어요. 주로 오프라인 게임에 쓰이고, 소프트웨어가 안에서 어떻게
동작하는지 공부할 때도 쓸모가 많아요.

Fork Engine은 Dark Byte와 기여자들이 만든 Cheat Engine을 바탕으로
AzeoLXC가 관리하는 커뮤니티 포크예요. 후원금을 받지 않는
프로젝트라 Patreon도, 광고도, 살 것도 없어요. 다운로드와 소스는
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine)에
있어요.

> 본인이 소유했거나 살펴볼 권한이 있는 소프트웨어에만, 되도록
> 오프라인에서 Fork Engine을 사용해 주세요. 온라인 게임을 건드리면
> 다른 플레이어에게 피해를 주고, 게임 규칙을 어기게 되며, 계정이
> 정지될 수도 있어요.

## 문서 목록

- [소개](About.md) - Fork Engine이 뭔지, 공식 Cheat Engine
  릴리스와는 뭐가 다른지
- [프로세스에 연결](Attach-to-Process.md) - 스캔할 수 있게
  프로그램 열기
- [Memory View](Memory-View.md) - 디스어셈블러와 헥스 에디터
- [Table Extras](Table-Extras.md) - 치트 테이블에 함께 저장되는
  메모와 추가 정보
- [Lua](Lua.md) - Lua로 Fork Engine 스크립트 짜기
- [Auto Assembler](Auto-Assembler.md) - 코드 패치와 후크 짜기
- [튜토리얼](Tutorials.md) - 기본으로 들어 있는 연습 프로그램
- [포인터 스캔](Pointer-Scan.md) - 껐다 켜도 그대로인 주소 찾기
- [FAQ](FAQ.md) - 자주 묻는 질문과 해결법

## 빠른 시작

1. [Releases 페이지](https://github.com/AzeoLXC/fork-engine/releases)에서
   설치 프로그램을 받아 실행하세요.
2. 64비트 프로그램에는 **Fork Engine (x64)**를, 32비트 프로그램에는
   **Fork Engine (x86)**을 실행하세요. Windows 버전보다 대상
   프로그램과 비트수를 맞추는 게 더 중요해요.
3. [프로세스에 연결](Attach-to-Process.md)한 뒤, 화면에 보이는
   값으로 첫 스캔을 하고, 값을 바꿔 가며 다시 스캔해 결과를 좁혀
   나가세요.
