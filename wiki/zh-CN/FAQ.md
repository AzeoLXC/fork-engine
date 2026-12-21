# 常见问题

## Fork Engine 和 Cheat Engine 是一回事吗？

它是个分支：基于 Dark Byte 和各位贡献者开发的 Cheat Engine，
由 AzeoLXC 独立维护，有自己的名字、logo、安装包和版本号。作弊表、
修改器、Lua 脚本和插件都保持兼容。区别看[关于](About.md)。

## 它收费吗？捐赠按钮在哪儿？

不收费，也没有捐赠按钮。Fork Engine 不接受捐赠：没有 Patreon，
没有广告，没有微交易。如果哪个下载页面跟你要钱，那不是我们。
去 [GitHub Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)
下载。

## 杀毒软件把安装包报毒了。它被感染了吗？

内存扫描工具和调试器在杀毒软件眼里天生就很可疑：它们会打开其他
进程，还会改人家的内存。哪怕是干净的版本，也会触发这类通用
检测。只从上面那个官方 Releases 页面下载，要是想确认没问题，
可以用发布的 `SHA256SUMS.txt` 校验一下下载的文件。仓库里的
`SECURITY.md` 写了校验步骤。

## 扫描什么都找不到。怎么回事？

常见原因，按可能性排：

1. **版本选错了。**64 位目标要用 **Fork Engine (x64)**，32 位
   目标要用 **Fork Engine (x86)**。
2. **数值类型选错了。**用血条显示的生命值可能是 float，不是
   4 字节整数。试试 **All** 类型，或者扫变大/变小，别扫精确数值。
3. **显示的数字四舍五入过。**血条显示 100，实际存的可能是 99.6。
   这种时候，带四舍五入显示选项的 float 扫描能帮上忙。
4. **进程受保护。**有些程序，尤其是带反作弊的在线游戏，根本
   不让打开。

## 地址昨天还能用，今天就错了。

这很正常：数据挪位置了。用[指针扫描](Pointer-Scan.md)找一条
重启后还能用的链，或者用 [Auto Assembler](Auto-Assembler.md)
脚本改成 hook 代码。

## 有张表提示需要 Cheat Engine 7.x，不肯运行。

Fork Engine 的版本号从 0.0.1 开始，所以 `getCEVersion()` 返回的
是 `0.04` 这样的小数字。那些写死了 7.x 版本检查的脚本，会把这
误判成"太旧了"。功能都在，问题出在检查本身。详情和绕过去的
办法看 [Lua](Lua.md) 页面。

## 我原来 Cheat Engine 的设置去哪了？

Fork Engine 的设置和 Cheat Engine 官方版是分开存的，所以两个
能共存。旧设置不会自动导入；在 Fork Engine 里把你的偏好设置
一次，之后就会一直保留。

## 在哪儿报告 bug 或求助？

去 [GitHub 仓库](https://github.com/AzeoLXC/fork-engine)提 issue。
记得写上你的 Fork Engine 版本、用的是 x64 还是 x86 版，以及
出问题时你在做什么。有截图的话更好。

返回[首页](Home.md)。
