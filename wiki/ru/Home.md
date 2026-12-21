# Wiki Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Добро пожаловать в wiki Fork Engine. Fork Engine даёт заглянуть внутрь
запущенной программы под Windows: найти значения вроде здоровья, очков
или количества предметов, следить за ними и менять их прямо на ходу.
Чаще всего его берут для офлайн-игр, но это ещё и удобный способ
разобраться, как софт устроен изнутри.

Fork Engine — неофициальный форк Cheat Engine от сообщества, основанный
на Cheat Engine от Dark Byte и участников проекта; ведёт его AzeoLXC.
Донаты здесь не принимают: ни Patreon, ни рекламы, и покупать нечего.
Загрузки и исходный код лежат на
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Пользуйтесь Fork Engine только с софтом, который принадлежит вам или
> который вам разрешено изучать, и по возможности офлайн. Правки в
> онлайн-играх задевают других игроков, могут нарушать правила игры и
> закончиться баном аккаунта.

## Страницы

- [About](About.md) — что такое Fork Engine и чем он отличается от
  официального релиза Cheat Engine
- [Attach to Process](Attach-to-Process.md) — подключение к программе
  перед сканированием
- [Memory View](Memory-View.md) — дизассемблер и hex-редактор
- [Table Extras](Table-Extras.md) — заметки и прочая информация,
  которая хранится прямо в чит-таблице
- [Lua](Lua.md) — скрипты для Fork Engine на Lua
- [Auto Assembler](Auto-Assembler.md) — патчи кода и хуки
- [Tutorials](Tutorials.md) — встроенные тренировочные программы
- [Pointer Scan](Pointer-Scan.md) — поиск адресов, которые не меняются
  после перезапуска
- [FAQ](FAQ.md) — частые вопросы и решения

## Быстрый старт

1. Скачайте установщик со
   [страницы Releases](https://github.com/AzeoLXC/fork-engine/releases)
   и запустите его.
2. Запустите **Fork Engine (x64)** для 64-битных программ или
   **Fork Engine (x86)** для 32-битных. Совпадение разрядности с
   программой важнее, чем версия вашей Windows.
3. [Подключитесь к процессу](Attach-to-Process.md), сделайте первое
   сканирование по значению, которое видно в программе, измените это
   значение и просканируйте ещё раз, чтобы сузить список.
