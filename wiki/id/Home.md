# Wiki Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Selamat datang di wiki Fork Engine. Fork Engine bikin kamu bisa
mengintip isi program Windows yang lagi jalan, mencari nilai seperti
health, skor, atau jumlah item, lalu memantau atau mengubahnya selagi
program jalan. Kebanyakan dipakai buat game offline, tapi juga enak
buat belajar cara kerja software dari dalam.

Fork Engine itu fork komunitas dari Cheat Engine karya Dark Byte dan
para kontributornya, dikelola oleh AzeoLXC. Proyek ini non-donasi:
tidak ada Patreon, tidak ada iklan, dan tidak ada yang dijual.
Download dan source code-nya ada di
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Pakai Fork Engine cuma buat software milikmu atau yang memang boleh
> kamu periksa, idealnya yang offline. Mengubah game online merugikan
> pemain lain, bisa melanggar aturan game, dan akunmu bisa kena ban.

## Halaman

- [About](About.md) - Fork Engine itu apa dan bedanya dengan rilis
  resmi Cheat Engine
- [Attach ke Proses](Attach-to-Process.md) - membuka program supaya
  bisa di-scan
- [Memory View](Memory-View.md) - disassembler dan editor hex
- [Table Extras](Table-Extras.md) - catatan dan info ekstra di dalam
  cheat table
- [Lua](Lua.md) - menulis script Lua di Fork Engine
- [Auto Assembler](Auto-Assembler.md) - menulis patch kode dan hook
- [Tutorial](Tutorials.md) - program latihan bawaan
- [Pointer Scan](Pointer-Scan.md) - mencari alamat yang
  tetap valid setelah restart
- [FAQ](FAQ.md) - pertanyaan umum dan solusinya

## Cara mulai

1. Download installer-nya dari
   [halaman Releases](https://github.com/AzeoLXC/fork-engine/releases),
   lalu jalankan.
2. Pilih **Fork Engine (x64)** buat program 64-bit atau
   **Fork Engine (x86)** buat program 32-bit. Yang harus cocok itu
   program targetnya, bukan versi Windows-mu.
3. [Attach ke proses](Attach-to-Process.md), scan nilai yang kelihatan
   di program, ubah nilainya, lalu scan lagi sampai hasilnya
   menyempit.
