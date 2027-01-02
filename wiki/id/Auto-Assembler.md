# Auto Assembler

Auto Assembler bisa kamu pakai buat patch kode program target, bukan
cuma mengunci nilai. Script-nya mencari instruksi tertentu,
menggantinya dengan jump ke kodemu sendiri, menjalankan kode tambahan
di sana, lalu lompat balik. Kalau dibuat benar, satu script bisa tetap
jalan setelah restart, bahkan setelah update game yang biasanya bikin
daftar alamat biasa langsung rusak.

## Struktur script

Tiap script punya bagian `[ENABLE]` buat menerapkan patch dan bagian
`[DISABLE]` buat membatalkannya:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // kodemu di sini, lalu instruksi aslinya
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

Bagian pentingnya:

- `aobscanmodule` mencari pola byte ("array of bytes") di dalam
  module, jadi script tetap ketemu titik yang benar walau alamatnya
  pindah tiap sesi. Wildcard `x` dan `?` di pola itu membuat byte yang
  berubah antarversi diabaikan.
- `alloc` memesan memori di dekat titik injeksi buat kodemu.
- `registersymbol` memberi nama titik injeksi supaya bagian
  `[DISABLE]` dan script lain bisa ketemu lagi.
- Bagian `[DISABLE]` harus mengembalikan byte asli persis seperti
  semula. Script yang tidak bisa dimatikan dengan bersih cepat atau
  lambat bakal bikin target crash.

## Cara menulisnya

1. Cari dulu instruksinya lewat **Find out what writes to this
   address** di jendela utama, seperti di halaman
   [Memory View](Memory-View.md).
2. Di Memory View, pilih instruksinya, lalu pakai
   **Tools > Auto Assemble** dan menu template buat bikin script awal
   (code injection, AOB injection, dan sebagainya).
3. Isi kodemu, tapi instruksi aslinya tetap pertahankan kecuali kamu
   memang sengaja mau menghilangkan efeknya.
4. Coba nyalakan dan matikan beberapa kali. Targetnya harus tetap
   aman setiap kali.

## Tips

- Utamakan AOB scan daripada alamat tetap, soalnya alamat tetap
  gampang rusak begitu game dapat update.
- Bikin polanya sesingkat mungkin asal tetap unik. Assembler bakal
  memberi peringatan kalau pola itu cocok di lebih dari satu tempat.
- Script juga bisa menyisipkan kode [Lua](Lua.md) lewat blok
  `{$lua}`, buat pekerjaan persiapan yang lebih enak ditulis di Lua
  daripada di assembly.

Kembali ke [Home](Home.md).
