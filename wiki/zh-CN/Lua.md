# Lua

Fork Engine 内置 Lua，因此作弊表和修改器可以自动执行扫描、创建
自定义窗口、响应热键，并完成单纯地址列表无法实现的计算。若作弊
表在打开时询问是否运行 Lua 脚本，所指即为本页介绍的内容。

## 脚本位置

- **Table > Show Cheat Table Lua Script**：编辑保存在当前作弊
  表中的脚本。脚本会在作弊表加载时运行（运行前会先询问，除非
  已关闭该提示）。
- **Memory View > Tools > Lua Engine**：打开交互式控制台，
  可针对已附加的进程进行测试。
- [Auto Assembler](Auto-Assembler.md) 脚本也可通过 `{$lua}`
  代码块调用 Lua。

## 版本说明

Fork Engine 使用独立的版本号，从 0.0.1 开始。因此
`getCEVersion()` 返回的是较小的数值（例如 0.0.2 版返回
`0.04`），而非 Cheat Engine 官方版本中的 7.x 数值。将
`getCEVersion()` 与 7.x 最低版本比较的脚本会误认为 Fork Engine
版本过旧。如需为 Fork Engine 编写脚本，应检查所需功能是否存在，
而非设置版本号下限；或者明确接受 0.0x 范围。

为保持兼容，函数名称未作更改：`getCEVersion`、
`getCheatEngineDir` 等仍保留上游名称，因此现有脚本可继续运行。

## 常用函数

以下为 API 的简要示例：

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

读写函数按数据大小区分，包括 `readByte`、`readSmallInteger`、
`readInteger`、`readQword`、`readFloat`、`readDouble`、
`readString`，以及对应的 `write...` 函数。地址可以是数值，也
可以是符号处理程序能够识别的字符串，例如 `"game.exe+1234"`，
或已注册的符号名称。

## 完整参考

完整的函数列表随 Fork Engine 一同提供，即安装文件夹中的
**`celua.txt`**，可通过 **Help > Lua documentation** 打开。
该文件为权威参考；本页仅作概要介绍。

返回[首页](Home.md)。
