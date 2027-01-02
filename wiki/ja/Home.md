# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Fork Engine wiki へようこそ。Fork Engine は、実行中の Windows
プログラムのメモリを調べるツールです。体力やスコア、アイテムの数と
いった値を探し出して、プログラムを実行したまま監視したり書き換えたり
できます。主にオフラインゲームで使われますが、ソフトウェアの仕組みを
学ぶ手段にもなります。

Fork Engine は、Dark Byte 氏とコントリビューターによる
Cheat Engine をベースにしたコミュニティフォークで、AzeoLXC が
保守しています。寄付を受け付けないプロジェクトで、Patreon も
広告も課金要素もありません。ダウンロードとソースコードは
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine)
にあります。

> 所有しているか、調査が許可されているソフトウェアにのみ
> 使ってください。できればオフラインでの利用がおすすめです。
> オンラインゲームで使うと他のプレイヤーに影響し、ゲームの
> ルールに違反してアカウントが停止されるおそれがあります。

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
   プログラムには **Fork Engine (x86)** を起動します。Windows の
   バージョンよりも、対象プログラムに合わせることが重要です。
3. [プロセスにアタッチ](Attach-to-Process.md)して、画面に見えている
   値をスキャンし、値を変えてからもう一度スキャンして候補を
   絞り込みます。
