# Auto Assembler

Auto Assembler bisa kamu pakai buat memodifikasi kode program target
lewat patch, bukan cuma mengunci nilai. Script-nya mencari instruksi
tertentu, menggantinya dengan jump ke kodemu sendiri, menjalankan
sesuatu di sana, lalu lompat balik lagi. Kalau dibuat dengan benar,
satu script bisa tetap jalan setelah restart dan update game, hal
yang biasanya bikin daftar alamat biasa langsung tidak mempan.

## Anatomi script

Setiap script punya bagian `[ENABLE]` buat menerapkan patch dan
bagian `[DISABLE]` buat membatalkannya lagi:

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

Bagian-bagian pentingnya:

- `aobscanmodule` mencari pola byte ("array of bytes") di dalam
  module, jadi script tetap menemukan titik yang benar walaupun
  alamatnya berpindah antar sesi. Wildcard `x` dan `?` di pola itu
  bikin byte yang berubah antar versi bisa diabaikan.
- `alloc` mengalokasikan memori di dekat titik injeksi buat kodemu.
- `registersymbol` memberi nama ke titik injeksi supaya bagian
  `[DISABLE]` dan script lain bisa menemukannya lagi.
- Bagian disable harus mengembalikan byte aslinya persis seperti
  semula. Script yang tidak bisa dimatikan dengan bersih, cepat atau
  lambat, akan bikin target crash.

## Menulis script

1. Cari instruksinya dulu pakai **Find out what writes to this
   address** dari jendela utama, seperti dijelaskan di
   [Memory View](Memory-View.md).
2. Di Memory View, pilih instruksinya, lalu pakai
   **Tools > Auto Assemble** dan menu template buat membuat script
   awalnya (code injection, AOB injection, dan sebagainya).
3. Isi kodemu. Instruksi aslinya tetap pertahankan, kecuali kamu
   memang sengaja mau menghilangkan efeknya.
4. Coba enable dan disable beberapa kali. Target harus tetap aman
   setelah keduanya, setiap kali.

## Tips

- Lebih baik pakai AOB scan daripada alamat tetap. Alamat tetap
  gampang rusak begitu game dapat update berikutnya.
- Buat polanya sesingkat mungkin, asal masih unik. Assembler akan
  memberi peringatan kalau polanya cocok di lebih dari satu tempat.
- Script juga bisa menyisipkan kode [Lua](Lua.md) lewat blok
  `{$lua}`, buat pekerjaan setup yang lebih gampang ditulis di Lua
  daripada di assembly.

Kembali ke [Home](Home.md).
