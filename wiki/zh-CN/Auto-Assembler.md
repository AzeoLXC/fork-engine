# Auto Assembler

Auto Assembler 让你能直接改目标程序的代码，而不只是冻结数值。
脚本先找到一条指令，把它换成一条跳转，跳到你自己写的代码那里，
多做点事情，然后再跳回来。写得好的话，程序重启、游戏更新之后
脚本照样能用，而光靠地址列表的话，这些情况就全失效了。

## 脚本长什么样

每个脚本都有一个 `[ENABLE]` 部分用来打补丁，一个 `[DISABLE]`
部分用来撤销补丁：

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

几个关键点：

- `aobscanmodule` 在一个模块里搜字节模式（就是 "array of bytes"），
  这样就算地址每次运行都会变，脚本也能找到对的位置。模式里的
  `x` 和 `?` 是通配符，可以跳过那些版本之间会变的字节。
- `alloc` 在注入点附近给你的代码留一块内存。
- `registersymbol` 给注入点起个名字，这样 `[DISABLE]` 部分和
  其他脚本之后还能再找到它。
- 禁用的时候必须把原始字节原样恢复。关不干净的脚本，迟早会把
  目标程序弄崩。

## 怎么写脚本

1. 先找到那条指令：用主窗口的 **Find out what writes to this
   address**，[Memory View](Memory-View.md) 页面有讲。
2. 在 Memory View 里选中这条指令，用 **Tools > Auto Assemble**，
   然后从模板菜单里生成一个起始脚本（代码注入、AOB 注入等等）。
3. 把你的代码填进去。原始指令记得保留，除非你就是想去掉它的效果。
4. 启用、禁用多测几次。两种情况下，目标程序都得好好活着才行。

## 小技巧

- 尽量用 AOB 扫描，别用固定地址；固定地址下次游戏一更新就失效了。
- 模式够用就行，别写太长，但要保证只匹配到一处。匹配到多处的话，
  汇编器会提醒你。
- 脚本里可以用 `{$lua}` 代码块嵌 [Lua](Lua.md)，那些用 Lua 写
  比用汇编写省事的准备工作，就交给它。

返回[首页](Home.md)。
