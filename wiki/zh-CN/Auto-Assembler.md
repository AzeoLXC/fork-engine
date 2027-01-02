# Auto Assembler

Auto Assembler 可直接修改目标程序的代码，而不只是冻结数值。
脚本先定位一条指令，将其替换为跳转到自有代码的指令，在自有代码
中执行额外操作，然后跳回原处。编写得当的脚本在程序重启以及游戏
更新后仍可继续工作，而单纯的地址列表在这些情况下往往会失效。

## 脚本结构

每个脚本都包含用于应用补丁的 `[ENABLE]` 段，以及用于撤销补丁的
`[DISABLE]` 段：

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

关键组成部分：

- `aobscanmodule` 在模块内搜索字节序列，即 AOB（array of
  bytes，特征码）。即使地址在每次运行时发生变化，脚本也能据此
  定位正确位置。特征码中的 `x` 和 `?` 为通配符，可忽略在不同
  版本之间发生变化的字节。
- `alloc` 在注入点附近为自有代码预留内存。
- `registersymbol` 为注入点命名，以便 `[DISABLE]` 段和其他
  脚本之后能够再次找到该位置。
- 停用时必须准确恢复原始字节。无法正确停用的脚本迟早会导致
  目标程序崩溃。

## 编写脚本

1. 先定位目标指令：在主窗口中使用
   **Find out what writes to this address**，具体说明见
   [Memory View](Memory-View.md) 页面。
2. 在 Memory View 中选中该指令，使用 **Tools > Auto Assemble**，
   再通过模板菜单生成初始脚本（包括代码注入、AOB 特征码注入等）。
3. 填入自有代码，并保留原始指令，除非确实希望移除其效果。
4. 多次测试启用和停用。两种操作下，目标程序都应保持正常运行。

## 提示

- 优先使用 AOB 特征码扫描，而非固定地址；固定地址在下一次游戏
  更新后便可能失效。
- 特征码应尽可能短，但必须保证唯一匹配。出现多处匹配时，汇编器
  会发出警告。
- 脚本可通过 `{$lua}` 代码块嵌入 [Lua](Lua.md)，将更适合用
  Lua 而非汇编完成的准备工作交由 Lua 处理。

返回[首页](Home.md)。
