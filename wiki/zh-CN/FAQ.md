# 常见问题

## Fork Engine 与 Cheat Engine 相同吗？

它是一个 Fork：基于 Dark Byte 与各位贡献者开发的 Cheat Engine，
由 AzeoLXC 独立维护，拥有独立的名称、标识、安装包和版本号。
作弊表、修改器、Lua 脚本和插件均保持兼容。区别见
[关于](About.md)。

## 是否收费？捐赠按钮在哪里？

不收费，也没有捐赠按钮。Fork Engine 是非捐赠项目：没有
Patreon、没有广告，也没有内购。若某个下载页面要求付款，
该页面并非官方来源。请从
[GitHub Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)
下载。

## 杀毒软件提示安装包有风险。它被感染了吗？

内存扫描工具和调试器本身就容易引起杀毒软件警觉：它们会打开
其他进程并修改其内存。即使是干净的构建，也可能触发通用检测。
请仅从上述官方 Releases 页面下载；如需确认文件完整性，可使用
随发布提供的 `SHA256SUMS.txt` 进行校验。仓库中的
`SECURITY.md` 说明了校验步骤。

## 扫描不到任何结果。原因是什么？

常见原因按可能性排列如下：

1. **构建选择错误。**64 位目标需使用 **Fork Engine (x64)**，
   32 位目标需使用 **Fork Engine (x86)**。
2. **数值类型选择错误。**以生命条显示的生命值可能是 float，
   而非 4 字节整数。可尝试 **All** 类型，或扫描数值增大/减小，
   而非精确数值。
3. **显示数值经过四舍五入。**生命条显示 100，实际存储的可能
   是 99.6。此时可使用带四舍五入显示选项的 float 扫描。
4. **进程受保护。**部分程序，尤其是带反作弊系统的联机游戏，
   会完全阻止被其他程序打开。

## 地址昨天有效，今天却不正确。

这是正常现象：数据已移动到其他位置。可使用
[指针扫描](Pointer-Scan.md)查找重启后仍有效的指针链，或使用
[Auto Assembler](Auto-Assembler.md) 脚本改为挂钩代码。

## 作弊表提示需要 Cheat Engine 7.x 并拒绝运行。

Fork Engine 的版本号从 0.0.1 开始，因此 `getCEVersion()` 返回
的是 `0.04` 一类较小的数值。写死 7.x 版本检查的脚本会将其误判
为版本过旧。所需功能实际存在，问题出在版本检查本身。详情与
解决方法见 [Lua](Lua.md) 页面。

## 原有 Cheat Engine 设置在哪里？

Fork Engine 的设置与 Cheat Engine 官方版本分开存储，因此两者
可以共存。旧设置不会自动导入；在 Fork Engine 中设置一次偏好
后，设置会被保留。

## CE Share 在哪里？

默认关闭。Fork Engine 不会显示上游的首次运行社区设置，也不会在启动时获取 cheatengine.org 的服务器列表。CE Share 文件仍随发布版提供：如需手动启用，将 `autorun/ceshare.lua.disabled` 改回 `ceshare.lua`，然后重启即可。

## 在哪里报告 bug 或寻求帮助？

请在 [GitHub 仓库](https://github.com/AzeoLXC/fork-engine)
提交 issue，并注明 Fork Engine 版本、使用的是 x64 还是 x86
构建，以及问题发生时正在进行的操作。附上截图会很有帮助。

返回[首页](Home.md)。
