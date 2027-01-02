# Lua

Fork Engine には Lua が組み込まれているので、テーブルや
トレーナーでスキャンを自動化したり、独自のウィンドウを作ったり、
ホットキーに応答させたり、アドレスリストだけではできない計算を
行ったりできます。テーブルを開いたときに Lua スクリプトを実行するか
聞かれたら、そのスクリプトがこのページの主題です。

## スクリプトの置き場所

- **Table > Show Cheat Table Lua Script** では、今開いている
  テーブルに保存されたスクリプトを編集できます。テーブルを読み込む
  ときに実行されます（確認をオフにしていなければ、実行前に
  聞かれます）。
- **Memory View > Tools > Lua Engine** は、アタッチ中のプロセスに
  対してその場で試せる対話型コンソールを開きます。
- [Auto Assembler](Auto-Assembler.md) スクリプトの中からも、
  `{$lua}` ブロックで Lua を呼べます。

## バージョンに関する注意

Fork Engine のバージョン番号は 0.0.1 から始まる独自のものです。
そのため `getCEVersion()` は、公式の Cheat Engine のような 7.x では
なく、小さい値（たとえばバージョン 0.0.2 なら `0.04`）を返します。
7.x 以上かどうかで判定するスクリプトは、Fork Engine を「古すぎる」と
誤判定します。Fork Engine 向けにスクリプトを書くときは、
バージョンの下限で判定せず、必要な機能の有無を確認するか、
0.0x の範囲も明示的に受け入れるようにしてください。

互換性のため、関数名は変えていません。`getCEVersion` や
`getCheatEngineDir` などはアップストリームの名前のままなので、既存のスクリプトは
そのまま動きます。

## よく使う関数

API の例をいくつか示します。

```lua
local hp = readInteger("game.exe+1234")   -- 4 バイトの値を読む
writeInteger("game.exe+1234", 999)        -- 値を書き戻す
print(getCEVersion())                     -- Fork Engine のバージョン
local list = getAddressList()             -- アドレスリスト
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- その項目を固定する
```

読み書きには、データサイズに応じた関数があります。`readByte`、
`readSmallInteger`、`readInteger`、`readQword`、`readFloat`、
`readDouble`、`readString` と、それぞれに対応する `write...` 版です。
アドレスは数値のほか、`"game.exe+1234"` のような文字列や、登録済みの
シンボル名でも指定できます。

## 詳しいリファレンス

関数の全リストは、インストールフォルダー内の **`celua.txt`** に
入っています。**Help > Lua documentation** からも開けます。正式な
リファレンスはそのファイルであり、このページは概要にすぎません。

[Home](Home.md) へ戻る
