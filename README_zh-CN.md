# Fork Engine

Fork Engine 能让你直接看一个正在运行的 Windows 程序里面存了什么，
找到生命值、分数、物品数量这类数值，然后在程序运行时盯着它、改掉它。
大家主要拿它玩离线游戏，它也是个挺好用的工具，能帮你搞懂软件底层
到底是怎么跑的。

Fork Engine 是 Cheat Engine 的社区分支，由 AzeoLXC 维护，Windows 版
发布在 [Releases 页面](https://github.com/AzeoLXC/fork-engine/releases)。
它和 Cheat Engine 官方版是两个独立的项目。

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> 只在你自己拥有、或者有权检查的软件上用，最好是离线玩。改在线游戏
> 会影响其他玩家，可能违反游戏规则，账号也可能被封。

## 下载

去 [Releases](https://github.com/AzeoLXC/fork-engine/releases) 下最新版。
安装包只有一个：**`Fork-Engine_..._Setup.exe`**。运行后选一下是只给
当前用户装，还是给这台电脑的所有用户装；只给当前用户装的话不用
管理员权限。装好后能在开始菜单里找到它，卸载也和普通软件一样，
在 Windows 设置里卸就行。

安装包里带了两个版本。开哪个看你要检查的程序，跟你的 Windows 是
多少位关系不大：

- **Fork Engine (x64)**：给 64 位程序用的。现在大多数 Windows 游戏
  和软件都是 64 位的，一般开这个就对了。
- **Fork Engine (x86)**：给 32 位程序用的，老游戏多半是这种。

Fork Engine 的位数要和目标程序对上。如果扫不到任何结果，或者进程
根本打不开，先检查是不是版本选错了。

只从这个仓库的 Releases 页面下载。这类工具经常被拿来冒充，随便找个
网站下，很容易装上你根本没想装的东西。

## 第一次扫描

基本流程就这几步，这里拿一个能在屏幕上看到的游戏数值举例：

1. 打开游戏或程序，先记下一个能变的数值，比如分数、生命值或者物品
   数量。
2. 打开 Fork Engine，用进程选择器选中正在运行的那个程序。
3. 在扫描框里输入当前数值，点 **First Scan**。第一次一般会扫出一
   大堆可能的地址，这很正常。
4. 切回程序，把数值改一下，比如用掉一个物品、挨一下打。
5. 输入新数值，点 **Next Scan**。每扫一轮，列表都会变短。
6. 重复几轮，直到只剩一个或少数几个地址。双击地址把它加到列表里，
   然后就能改它的数值，或者勾上复选框把它冻结住。

要是你不知道确切数值，可以先用未知初始值扫描，然后随着程序里的
数字变大或变小，用对应的扫描方式一点点缩小范围。

## 还能做什么？

基本扫描玩熟了，里面还有不少东西：

- 调试器和反汇编器，用来追踪程序到底在干什么
- Lua 脚本，用来自动化扫描、做些小工具
- 指针扫描，让你找到的地址在程序重启后还能找回来
- 修改器制作工具，把你的修改打包成一个独立文件

刚入门用不上这些。光是基本扫描，就已经够大多数人用了。

## 兼容性

这次只是换了个名字，格式没变。Cheat Engine 的作弊表（`.CT`）、
修改器（`.CETRAINER`）、Lua 脚本和插件，照样能用。

唯一的例外是设置：Fork Engine 把自己的设置存在
`HKEY_CURRENT_USER\Software\Fork Engine` 下面，和 Cheat Engine
官方版互不干扰，所以你原来 Cheat Engine 里的设置不会自动带过来。

## 遇到问题怎么办

- **进程打不开：**先看位数对不对。如果目标程序是以管理员身份运行
  的，Fork Engine 可能也得用管理员身份开。有些程序会故意保护自己，
  别想着去绕过这种保护。
- **扫不到结果，或者列表扫空了：**屏幕上显示的数值可能四舍五入过、
  存的类型不一样，或者两次扫描之间被别的东西改了。重新扫一遍，
  换种数值类型试试。
- **重启后地址失效了：**这很正常。地址每次运行都会变，指针扫描和
  保存作弊表就是为了解决这个的。
- **Windows 或杀毒软件把下载的文件拦了：**能检查其他程序内存的
  工具，经常会被安全软件盯上。先确认文件确实是从这个仓库的
  Releases 页面下的，别为了跑一个来路不明的副本就把防护关了。
  如果这里发布的版本被拦了，麻烦提个 issue，把你的 Windows 和
  杀毒软件版本写上，方便排查。

## 关于这个分支

这个分支由 [AzeoLXC](https://github.com/AzeoLXC) 维护。软件 About
窗口里的 **Fork maintained by AzeoLXC** 链接点开就是这个仓库，
想看看有没有新版本，点一下就行。

发现这个分支有问题，或者对某个版本有疑问，去
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues) 提。

Fork Engine 基于 Cheat Engine，上游项目在
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine)。
原工具的功劳全归它的作者 Dark Byte 和各位贡献者。
