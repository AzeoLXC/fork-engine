# Wiki Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Selamat datang di wiki Fork Engine. Dengan Fork Engine, kamu bisa
melihat isi program Windows yang sedang berjalan, mencari nilai
seperti health, skor, atau jumlah item, lalu memantau atau
mengubahnya langsung saat program berjalan. Alat ini kebanyakan
dipakai buat game offline, tapi juga enak buat belajar cara kerja
software dari dalam.

Fork Engine adalah fork komunitas Cheat Engine, berbasis Cheat Engine
karya Dark Byte dan para kontributornya, dan dikelola oleh AzeoLXC.
Ini proyek non-donasi: tidak ada Patreon, tidak ada iklan, dan tidak
ada yang dijual. Download dan source code-nya ada di
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Pakai Fork Engine hanya untuk software milikmu sendiri atau yang
> memang boleh kamu periksa, sebaiknya yang offline saja. Mengubah
> game online berdampak ke pemain lain, bisa melanggar aturan game,
> dan akunmu bisa kena ban.

## Halaman

- [About](About.md) - apa itu Fork Engine dan bedanya dengan rilis
  resmi Cheat Engine
- [Attach ke Proses](Attach-to-Process.md) - cara membuka program
  supaya bisa kamu scan
- [Memory View](Memory-View.md) - disassembler dan editor hex
- [Table Extras](Table-Extras.md) - catatan dan info tambahan yang
  disimpan di dalam cheat table
- [Lua](Lua.md) - scripting di Fork Engine pakai Lua
- [Auto Assembler](Auto-Assembler.md) - cara menulis patch kode dan
  hook
- [Tutorial](Tutorials.md) - program latihan bawaan buat belajar
- [Pointer Scan](Pointer-Scan.md) - cara mencari alamat yang tetap
  awet setelah restart
- [FAQ](FAQ.md) - pertanyaan yang sering muncul dan solusinya

## Mulai cepat

1. Download installer-nya dari
   [halaman Releases](https://github.com/AzeoLXC/fork-engine/releases),
   lalu jalankan.
2. Jalankan **Fork Engine (x64)** untuk program 64-bit atau
   **Fork Engine (x86)** untuk program 32-bit. Yang penting cocok
   dengan program targetnya, bukan dengan versi Windows-mu.
3. [Attach ke proses](Attach-to-Process.md), scan nilai yang bisa
   kamu lihat di program, ubah nilai itu, lalu scan lagi buat
   mempersempit hasilnya.
