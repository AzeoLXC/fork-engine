# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

欢迎使用 Fork Engine wiki。Fork Engine 可查看正在运行的 Windows
程序内部数据，查找生命值、分数或物品数量等数值，并在程序运行时
监视或修改这些数值。它主要用于单机游戏，也适合用来了解软件的
底层工作原理。

Fork Engine 是 Cheat Engine 的社区 Fork，基于 Dark Byte 与各位
贡献者开发的 Cheat Engine，由 AzeoLXC 维护。本项目为非捐赠项目：
没有 Patreon、没有广告，也没有任何付费内容。下载与源代码见
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine)。

> 请仅在你拥有或有权检查的软件上使用 Fork Engine，最好在离线
> 环境下使用。修改联机游戏会影响其他玩家，可能违反游戏规则，
> 也可能导致账号被封禁。

## 页面

- [关于](About.md) - Fork Engine 的介绍，以及它与 Cheat Engine
  官方发布版本的区别
- [附加到进程](Attach-to-Process.md) - 打开程序以便进行扫描
- [Memory View](Memory-View.md) - 反汇编器和十六进制编辑器
- [Table Extras](Table-Extras.md) - 存储在作弊表中的备注和附加
  信息
- [Lua](Lua.md) - 使用 Lua 为 Fork Engine 编写脚本
- [Auto Assembler](Auto-Assembler.md) - 编写代码补丁和挂钩
- [教程](Tutorials.md) - 内置练习程序
- [指针扫描](Pointer-Scan.md) - 查找重启后仍有效的地址
- [常见问题](FAQ.md) - 常见问题与解决方法

## 快速开始

1. 从 [Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)
   下载并运行安装包。
2. 64 位程序请启动 **Fork Engine (x64)**，32 位程序请启动
   **Fork Engine (x86)**。与目标程序的位数匹配，比 Windows
   本身的位数更重要。
3. [附加到进程](Attach-to-Process.md)后，先扫描程序中可见的
   数值，再改变该数值并再次扫描，以缩小结果范围。
