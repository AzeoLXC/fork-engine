# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

欢迎来到 Fork Engine wiki。Fork Engine 能让你直接看一个正在运行的
Windows 程序里面存了什么，找到生命值、分数、物品数量这类数值，
然后在程序运行时盯着它、改掉它。大家主要拿它玩离线游戏，它也是个
挺好用的工具，能帮你搞懂软件底层到底是怎么跑的。

Fork Engine 是 Cheat Engine 的社区分支，基于 Dark Byte 和各位
贡献者开发的 Cheat Engine，由 AzeoLXC 维护。这个项目不接受捐赠：
没有 Patreon，没有广告，也没什么需要你花钱买的。下载和源代码都在
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine)。

> 只在你自己拥有、或者有权检查的软件上用 Fork Engine，最好是离线玩。
> 改在线游戏会影响其他玩家，可能违反游戏规则，账号也可能被封。

## 页面

- [关于](About.md) - Fork Engine 是什么，和 Cheat Engine 官方版
  有什么区别
- [附加到进程](Attach-to-Process.md) - 打开一个程序，准备扫描它
- [Memory View](Memory-View.md) - 反汇编器和十六进制编辑器
- [Table Extras](Table-Extras.md) - 存在作弊表里的备注和其他说明
- [Lua](Lua.md) - 用 Lua 给 Fork Engine 写脚本
- [Auto Assembler](Auto-Assembler.md) - 写代码补丁和 hook
- [教程](Tutorials.md) - 软件自带的练习程序
- [指针扫描](Pointer-Scan.md) - 找到重启后还能用的地址
- [常见问题](FAQ.md) - 常见问题和解决办法

## 快速开始

1. 从 [Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)
   下载安装包，运行它。
2. 64 位程序开 **Fork Engine (x64)**，32 位程序开
   **Fork Engine (x86)**。跟目标程序对上位数，比你的 Windows
   是多少位更重要。
3. [附加到一个进程](Attach-to-Process.md)，对程序里能看到的数值
   做第一次扫描，然后把数值改一下，再扫一次缩小范围。
