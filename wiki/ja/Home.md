# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Fork Engine wiki へようこそ。Fork Engine は、実行中の Windows
プログラムのメモリを調べるツールです。体力やスコア、アイテムの数と
いった値を探し出して、プログラムを動かしたまま監視したり書き換えたり
できます。主にオフラインゲームで使われますが、ソフトウェアの内部の
仕組みを学ぶのにも役立ちます。

Fork Engine は、Dark Byte さんとコントリビューターによる
Cheat Engine をベースにしたコミュニティフォークで、AzeoLXC が
メンテナンスしています。寄付は受け付けていません。Patreon も広告も
有料要素もありません。ダウンロードとソースコードは
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine)
にあります。

> 自分で所有しているソフトや、調べる許可を得ているソフトにだけ
> 使ってください。できればオフラインでの利用がおすすめです。
> オンラインゲームで使うと他のプレイヤーの迷惑になり、ルール違反と
> してアカウントを停止されるおそれがあります。

## ページ一覧

- [About](About.md) - Fork Engine とは何か、公式の Cheat Engine と
  何が違うのか
- [Attach to Process](Attach-to-Process.md) - スキャンのために
  プログラムを開く方法
- [Memory View](Memory-View.md) - 逆アセンブラーと 16 進エディター
- [Table Extras](Table-Extras.md) - チートテーブルに残せるメモ
- [Lua](Lua.md) - Lua スクリプトで自動化する
- [Auto Assembler](Auto-Assembler.md) - コードパッチやフックを書く
- [Tutorials](Tutorials.md) - 同梱の練習用プログラム
- [Pointer Scan](Pointer-Scan.md) - 再起動しても使えるアドレスの
  探し方
- [FAQ](FAQ.md) - よくある質問と困ったときの対処法

## クイックスタート

1. [Releases ページ](https://github.com/AzeoLXC/fork-engine/releases)
   からインストーラーをダウンロードして実行します。
2. 64 ビットプログラムには **Fork Engine (x64)**、32 ビット
   プログラムには **Fork Engine (x86)** を起動します。大事なのは
   Windows のバージョンではなく、対象プログラムに合わせることです。
3. [プロセスにアタッチ](Attach-to-Process.md)して、画面に見えている
   値をスキャンし、値を変えてからもう一度スキャンして候補を
   絞り込みます。
