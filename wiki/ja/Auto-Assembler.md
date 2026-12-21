# Auto Assembler

Auto Assembler を使うと、値を固定するだけでなく、プログラムの
コード自体にパッチを当てられます。やり方はシンプルで、対象の命令を
見つけて自分のコードへのジャンプに置き換え、そこで追加の処理を
してから元の場所に戻る、というものです。うまく書けば、アドレスの
リストだけでは壊れてしまう再起動やゲームのアップデートを
またいでも、1 つのスクリプトがそのまま動き続けます。

## スクリプトの構成

どのスクリプトにも、パッチを有効にする `[ENABLE]` と、元に戻す
`[DISABLE]` の 2 つのセクションがあります。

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

ポイントはこのあたりです。

- `aobscanmodule` は、モジュールの中でバイトパターン
  （array of bytes）を探します。起動のたびにアドレスが変わっても
  正しい場所を見つけられるのはこのおかげです。パターン中の `x` や
  `?` はワイルドカードで、バージョンによって変わるバイトを
  無視できます。
- `alloc` は、差し込む場所の近くに自分のコード用のメモリを
  確保します。
- `registersymbol` は差し込み先に名前を付けて、`[DISABLE]` 側や
  他のスクリプトからも見つけられるようにします。
- `[DISABLE]` では元のバイトをきっちり復元してください。きれいに
  オフにできないスクリプトは、遅かれ早かれ対象をクラッシュ
  させます。

## 書き方

1. まず対象の命令を見つけます。[Memory View](Memory-View.md) で
   説明している、メインウィンドウの **Find out what writes to this
   address** が便利です。
2. Memory View でその命令を選び、**Tools > Auto Assemble** を開いて、
   テンプレートから雛形（コードインジェクション、AOB
   インジェクションなど）を生成します。
3. 自分のコードを書き足します。わざと効果を消したい場合を除き、
   元の命令は残しておいてください。
4. 有効化と無効化を何度か繰り返してテストします。どちらでも対象が
   落ちないことを確認しましょう。

## ヒント

- 固定アドレスより AOB スキャンを優先しましょう。固定アドレスは
  次のゲームアップデートでまず壊れます。
- パターンは、1 か所だけに一致する範囲でできるだけ短く。複数箇所に
  一致すると警告が出ます。
- `{$lua}` ブロックを使えば、スクリプトの中に [Lua](Lua.md) も
  書けます。アセンブリで書くより楽な下準備は Lua に任せましょう。

[Home](Home.md) へ戻る
