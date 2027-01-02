# 关于 Fork Engine

Fork Engine 是一款适用于 Windows 的内存扫描工具，同时提供调试器
和反汇编器。将其附加到正在运行的程序后，可以在内存中搜索数值，
并对这些数值进行监视、冻结或修改。除基本扫描外，它还提供完整的
[Memory View](Memory-View.md)（含反汇编器和调试器）、用于代码
补丁的 [Auto Assembler](Auto-Assembler.md) 脚本、
[指针扫描器](Pointer-Scan.md)，以及用于自动化和修改器的
[Lua](Lua.md) 脚本功能。

## 项目来源

Fork Engine 基于 Dark Byte 与各位贡献者开发的 Cheat Engine，
由 AzeoLXC 作为社区 Fork 维护。引擎、文件格式和脚本 API 均源自
上游项目；该 Fork 有意保持兼容，因此现有的 `.CT` 作弊表、
`.CETRAINER` 修改器、Lua 脚本和插件均可继续使用。

该 Fork 的主要区别如下：

- 使用独立的名称、标识和版本号（从 0.0.1 开始），不会冒充官方
  发布版本。
- 单个安装包同时包含 x64 和 x86 构建，可选择为当前用户或整台
  计算机安装，并提供常规卸载程序。
- 无广告、无内购，也没有捐赠按钮。Fork Engine 是非捐赠项目。
- 帮助链接指向本 wiki 和
  [GitHub 仓库](https://github.com/AzeoLXC/fork-engine)，而非
  上游网站。
- 设置与 Cheat Engine 官方版本分开存储，两者可在同一台计算机上
  共存。原有 Cheat Engine 设置不会自动迁移。

## 应运行哪个构建？

- **Fork Engine (x64)**：用于 64 位程序。多数现代 Windows 游戏
  和应用均为 64 位，通常应选择此构建。
- **Fork Engine (x86)**：用于 32 位程序，包括较早的游戏。

Fork Engine 的构建应与目标程序的位数一致。若扫描无结果或无法
打开进程，应首先检查构建是否匹配。更多解决方法见
[常见问题](FAQ.md)。

返回[首页](Home.md)。
