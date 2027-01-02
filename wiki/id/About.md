# Tentang Fork Engine

Fork Engine itu memory scanner, debugger, dan disassembler buat
Windows. Kamu arahkan ke program yang sedang berjalan, cari nilai di
memorinya, lalu pantau, kunci, atau ubah nilai itu sesukamu. Selain
scan biasa, ada [Memory View](Memory-View.md) lengkap dengan
disassembler dan debugger, script [Auto Assembler](Auto-Assembler.md)
buat patch kode, [pointer scanner](Pointer-Scan.md), dan scripting
[Lua](Lua.md) buat otomasi dan trainer.

## Asal-usulnya

Fork Engine asalnya dari Cheat Engine karya Dark Byte dan para
kontributornya, lalu dikelola sebagai fork komunitas oleh AzeoLXC.
Engine, format file, dan API scripting-nya memang dari upstream.
Fork ini sengaja tetap kompatibel, jadi cheat
table `.CT`, trainer `.CETRAINER`, script Lua, dan plugin yang sudah
ada tetap bisa dipakai.

Yang beda di fork ini:

- Nama, logo, dan penomoran versinya sendiri (mulai dari 0.0.1), jadi
  jelas bukan rilis resmi.
- Satu installer sudah berisi build x64 dan x86 sekaligus. Kamu bisa
  pilih install per-user atau per-machine, dan uninstall-nya seperti
  aplikasi biasa.
- Tanpa iklan, tanpa microtransaction, dan tanpa tombol donasi. Fork
  Engine memang proyek non-donasi.
- Link bantuan mengarah ke wiki ini dan
  [repo GitHub](https://github.com/AzeoLXC/fork-engine), bukan ke
  situs upstream.
- Pengaturannya disimpan terpisah dari Cheat Engine resmi, jadi
  keduanya bisa terpasang bareng di PC yang sama. Pengaturan Cheat
  Engine lamamu tidak ikut terbawa otomatis.

## Build mana yang sebaiknya kamu pakai?

- **Fork Engine (x64)** untuk program 64-bit. Kebanyakan game dan
  aplikasi Windows modern sudah 64-bit, jadi biasanya yang ini yang
  kamu pakai.
- **Fork Engine (x86)** untuk program 32-bit, termasuk game lama.

Samakan arsitektur Fork Engine dengan program targetnya. Kalau scan
kosong atau prosesnya tidak bisa dibuka, cek dulu build yang kamu
pakai sudah cocok atau belum. Solusi lainnya ada di [FAQ](FAQ.md).

Kembali ke [Home](Home.md).
