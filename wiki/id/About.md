# Tentang Fork Engine

Fork Engine adalah memory scanner, debugger, dan disassembler buat
Windows. Arahkan ke program yang sedang berjalan, cari nilai di
memorinya, lalu pantau, kunci, atau ubah nilai itu sesukamu. Selain
scan biasa, ada [Memory View](Memory-View.md) lengkap dengan
disassembler dan debugger, script [Auto Assembler](Auto-Assembler.md)
buat patch kode, [pointer scanner](Pointer-Scan.md), dan scripting
[Lua](Lua.md) buat otomasi dan trainer.

## Asal-usulnya

Fork Engine berbasis Cheat Engine karya Dark Byte dan para
kontributornya, lalu dikelola sebagai fork komunitas oleh AzeoLXC.
Engine, format file, dan API scripting-nya berasal dari proyek
upstream itu. Fork ini sengaja menjaga kompatibilitasnya, jadi cheat
table `.CT`, trainer `.CETRAINER`, script Lua, dan plugin yang sudah
ada tetap bisa dipakai.

Yang beda di fork ini:

- Nama, logo, dan penomoran versinya sendiri (mulai dari 0.0.1), jadi
  tidak akan dikira rilis resmi.
- Satu installer berisi build x64 dan x86 sekaligus, dengan pilihan
  install per-user atau per-machine dan uninstaller seperti aplikasi
  biasa.
- Tanpa iklan, tanpa microtransaction, dan tanpa tombol donasi. Fork
  Engine memang proyek non-donasi.
- Link bantuan mengarah ke wiki ini dan
  [repo GitHub](https://github.com/AzeoLXC/fork-engine), bukan ke
  situs upstream.
- Setting-nya disimpan terpisah dari Cheat Engine resmi, jadi
  keduanya bisa terpasang bareng di PC yang sama. Setting Cheat
  Engine lamamu tidak ikut terbawa otomatis.

## Build mana yang kujalankan?

- **Fork Engine (x64)** untuk program 64-bit. Kebanyakan game dan
  aplikasi Windows modern sudah 64-bit, jadi biasanya yang ini yang
  kamu pakai.
- **Fork Engine (x86)** untuk program 32-bit, termasuk game lama.

Arsitektur Fork Engine dan program target sebaiknya sama. Kalau hasil
scan kosong atau prosesnya tidak bisa dibuka, cek dulu apakah build
yang kamu pakai sudah cocok. Solusi lainnya ada di [FAQ](FAQ.md).

Kembali ke [Home](Home.md).
