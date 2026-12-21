# Lua

Fork Engine 内置了 Lua，所以作弊表和修改器可以自动扫描、做自定义
窗口、响应热键，还能做光靠地址列表做不了的计算。如果一张表在你
打开它的时候问你要不要运行 Lua 脚本，说的就是这一页讲的东西。

## 脚本在哪儿

- **Table > Show Cheat Table Lua Script**：编辑存在当前表里面的
  脚本。表加载的时候它会运行（会先问你一声，除非你把这个提示
  关了）。
- **Memory View > Tools > Lua Engine**：打开一个交互式控制台，
  可以对着已经附加的进程随手试。
- [Auto Assembler](Auto-Assembler.md) 脚本也能用 `{$lua}` 代码块
  调用 Lua。

## 版本说明

Fork Engine 有自己的版本号，从 0.0.1 开始。所以 `getCEVersion()`
返回的是一个小数字（比如 0.0.2 版返回 `0.04`），不是 Cheat Engine
官方版那种 7.x 的数值。那些拿 `getCEVersion()` 和 7.x 最低版本
做比较的脚本，会觉得 Fork Engine 太旧了。如果你是给 Fork Engine
写脚本，最好检查你需要的功能在不在，而不是卡一个版本号下限，
或者明确把 0.0x 这个范围也算进去。

函数名为了兼容没有改：`getCEVersion`、`getCheatEngineDir` 这些
都保留了上游的名字，所以现有的脚本能继续跑。

## 常用函数

API 大概长这样，先看一小部分：

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

读写有好几种大小：`readByte`、`readSmallInteger`、`readInteger`、
`readQword`、`readFloat`、`readDouble`、`readString`，以及对应的
`write...` 版本。地址可以是数字，也可以是符号解析能认的字符串，
比如 `"game.exe+1234"`，或者已经注册过的符号名。

## 完整参考

完整的函数列表随 Fork Engine 一起提供，就是安装文件夹里的
**`celua.txt`**，用 **Help > Lua documentation** 就能打开。
那个文件说了算，这一页只是个大概介绍。

返回[首页](Home.md)。
