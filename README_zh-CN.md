<p align="center"><img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%"></p>

Fork Engine 可以查看正在运行的 Windows 程序内部的数据，找到生命值、
分数、物品数量等数值，并在程序运行期间持续观察或修改它们。它主要
用于单机游戏，也是了解软件底层工作原理的实用工具。

Fork Engine 是 Cheat Engine 的社区 Fork，由 AzeoLXC 维护，Windows
构建发布在 [Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)。
它与 Cheat Engine 的官方发布版相互独立。

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> 请仅将其用于你拥有或有权检查的软件，最好是单机游戏。修改联机游戏
> 会影响其他玩家，可能违反游戏规则，并可能导致账号被封禁。

## 下载

从 [Releases](https://github.com/AzeoLXC/fork-engine/releases) 下载
最新构建。一共有两个版本，两个都包含 x86 和 x64 两种构建：

- **`Fork-Engine_..._universal_Setup.exe`** 是通常的选择。运行后
  可以选择仅为当前用户安装，或为这台电脑上的所有用户安装；仅为
  当前用户安装时无需管理员权限。安装后可以在开始菜单中找到
  Fork Engine，也可以像其他应用一样在 Windows 设置中卸载。应用内
  更新下载的也是这个。
- **`Fork-Engine_..._portable.zip`** 无需安装。解压到任意位置，
  从解压出的文件夹运行 `forkengine-x86_64.exe` 或
  `forkengine-i386.exe` 即可。设置仍保存在注册表的
  `HKEY_CURRENT_USER\Software\Fork Engine` 中，所以便携的只是
  文件，不包括设置。

无论选哪个版本，都包含两种构建。启动哪一种取决于你要检查的程序，而不只是你的
Windows 版本：

- **Fork Engine (x64)** 适用于 64 位程序。如今大多数 Windows 游戏
  和应用都是 64 位的，通常应选择这一构建。
- **Fork Engine (x86)** 适用于 32 位程序，包括较旧的游戏。

Fork Engine 与目标程序的架构应保持一致。如果扫描没有结果，或进程
无法打开，请先检查架构是否匹配。

请仅从本仓库的 Releases 页面下载。这类工具常被冒充并提供虚假下载；
从不明网站下载，很容易装上并非你想要的软件。

## 首次扫描

以下是基本流程，以屏幕上可见的游戏数值为例：

1. 启动游戏或程序，记下一个可以改变的数值，例如分数、生命值或物品
   数量。
2. 打开 Fork Engine，使用进程选择器选择正在运行的程序。
3. 在扫描框中输入当前数值，然后点击 **First Scan**。通常会得到一份
   较长的候选地址列表，这是正常现象。
4. 返回程序并改变该数值，例如消耗一个物品或受到伤害。
5. 输入新数值，然后点击 **Next Scan**。每进行一轮扫描，列表都会
   缩短。
6. 重复上述步骤，直到只剩一个或少数几个地址。双击该地址将其添加到
   列表中，然后可以修改其数值，或勾选复选框将其冻结。

如果不知道确切数值，可以先进行未知初始值扫描，然后根据程序中数值
的增减，使用“数值增加”或“数值减少”扫描逐步缩小范围。

## 其他功能

熟悉基本扫描后，还可以使用更多功能：

- 调试器和反汇编器，用于跟踪程序的运行行为
- Lua 脚本，用于自动执行扫描并开发小型工具
- 指针扫描，使已找到的地址在程序重启后仍可再次定位
- 修改器制作工具，可将修改内容打包为独立文件

入门时无需使用这些功能，基本扫描已能满足大多数人使用 Fork Engine
的需求。

## 兼容性

此次更名仅涉及名称，并未改变格式。Cheat Engine 的作弊表（`.CT`）、
修改器（`.CETRAINER`）、Lua 脚本和插件仍可照常使用。

唯一的例外是设置：Fork Engine 将自身设置保存在
`HKEY_CURRENT_USER\Software\Fork Engine` 下，与官方 Cheat Engine
的安装相互独立，因此现有的 Cheat Engine 设置不会随之迁移。

上游的 CE Share 社区功能默认关闭：首次运行不会弹出设置窗口，启动时
也不会拉取服务器列表。相关文件仍随发布版一起提供，需要时可以手动
启用：将 `autorun/ceshare.lua.disabled` 改回 `ceshare.lua`，然后
重启即可。

## 出现问题时

- **进程无法打开：**请先检查架构是否匹配。如果目标程序以管理员身份
  运行，Fork Engine 可能也需要以管理员身份运行。有些程序会主动保护
  自身，请勿尝试绕过这类保护。
- **没有结果，或列表变为空：**屏幕上显示的数值可能经过四舍五入、
  存储类型不同，或在两次扫描之间被其他因素改变。请重新开始扫描，
  并尝试不同的数值类型。
- **重启后地址失效：**这是正常现象。地址会在每次运行时发生变化，
  指针扫描和保存的作弊表正是为此而设。
- **Windows 或杀毒软件拦截了下载文件：**能够检查其他程序内存的
  工具常会触发安全软件的警报。请确认文件来自本仓库的 Releases
  页面，不要为了运行来源不明的副本而关闭防护。如果本仓库的发布版
  被拦截，请提交 issue，并注明你的 Windows 和杀毒软件版本，以便
  排查。

## 从源码构建

Fork Engine 的构建以自包含和可审计为目标。主程序、Lua、VEH 调试器、
speedhack、教程、启动器、TCC 库、Java agent 和 Direct3D hooks 都由
CI 直接从本仓库的源码构建。SQLite、LuaFileSystem、libipt 和
libmikmod 以 vendored 形式存放在 `third_party/` 下，并附带各自的
上游许可证。剩下的预编译二进制文件只有 Microsoft 的
`dbghelp.dll`/`symsrv.dll`。独立修改器 stub 同样由 CI 从源码
构建。

每个第三方组件、其所有者和许可证都列在
[THIRD_PARTY.md](THIRD_PARTY.md) 中。发布版安装包附带
`SHA256SUMS.txt`，以便校验下载文件。

## 关于此 Fork

此 Fork 由 [AzeoLXC](https://github.com/AzeoLXC) 维护。应用 About
窗口中的 **Fork maintained by AzeoLXC** 链接会打开本仓库，只需点击
一次即可查看是否有更新的构建。

如果发现此 Fork 存在问题，或对某个发布版有疑问，请通过
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues) 反馈。

Fork Engine 基于 Cheat Engine，其上游项目位于
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine)。
原工具的全部功劳归于作者 Dark Byte 及其贡献者。

第三方组件、其所有者和许可证都列在
[THIRD_PARTY.md](THIRD_PARTY.md) 中。
