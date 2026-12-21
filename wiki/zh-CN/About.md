# 关于 Fork Engine

Fork Engine 是 Windows 上的内存扫描工具，带调试器和反汇编器。
你把它指向一个正在运行的程序，在它的内存里搜数值，然后就能盯着
这些数值、冻结它们，或者直接改掉。除了基本的扫描，它还有完整的
[Memory View](Memory-View.md)（带反汇编器和调试器）、用来打代码
补丁的 [Auto Assembler](Auto-Assembler.md) 脚本、
[指针扫描器](Pointer-Scan.md)，以及用来做自动化和修改器的
[Lua](Lua.md) 脚本功能。

## 它的来历

Fork Engine 基于 Dark Byte 和各位贡献者开发的 Cheat Engine，
由 AzeoLXC 作为社区分支来维护。引擎、文件格式和脚本 API 都来自
上游项目；这个分支特意保持了兼容，所以你现有的 `.CT` 作弊表、
`.CETRAINER` 修改器、Lua 脚本和插件都能继续用。

这个分支改了什么：

- 有自己的名字、logo 和版本号（从 0.0.1 开始），不会冒充官方版。
- 一个安装包同时带 x64 和 x86 两个版本，可以选只给当前用户装，
  还是给整台电脑装，卸载也是正常的卸载程序。
- 没有广告，没有微交易，也没有捐赠按钮。Fork Engine 不接受捐赠。
- 帮助链接指向这个 wiki 和
  [GitHub 仓库](https://github.com/AzeoLXC/fork-engine)，不再指向上游
  网站。
- 设置和 Cheat Engine 官方版分开存，两个可以在同一台电脑上共存。
  你原来 Cheat Engine 里的设置不会自动带过来。

## 我该开哪个版本？

- **Fork Engine (x64)**：给 64 位程序用的。现在大多数 Windows 游戏
  和软件都是 64 位的，一般开这个就对了。
- **Fork Engine (x86)**：给 32 位程序用的，老游戏多半是这种。

Fork Engine 的位数要和目标程序对上。如果扫不到任何结果，或者进程
根本打不开，先检查是不是版本选错了。更多解决办法看
[常见问题](FAQ.md)。

返回[首页](Home.md)。
