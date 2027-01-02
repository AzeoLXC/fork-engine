# Lua

Di dalam Fork Engine ada Lua, jadi table dan trainer bisa otomatis
scan, bikin jendela sendiri, merespons hotkey, dan menghitung hal yang
tidak bisa dilakukan daftar alamat biasa. Kalau table minta izin
menjalankan script Lua waktu kamu buka, script itulah yang dibahas di
sini.

## Script-nya disimpan di mana?

- **Table > Show Cheat Table Lua Script** buat mengedit script di
  table yang lagi dibuka. Script itu jalan waktu table dimuat,
  setelah kamu konfirmasi, kecuali prompt konfirmasinya kamu matikan.
- **Memory View > Tools > Lua Engine** membuka konsol interaktif
  buat coba-coba langsung di proses yang sedang kamu attach.
- Script [Auto Assembler](Auto-Assembler.md) juga bisa menjalankan
  Lua lewat blok `{$lua}`.

## Soal nomor versi

Penomoran versi Fork Engine mulai dari 0.0.1, jadi `getCEVersion()`
mengembalikan angka kecil, misalnya `0.04` di versi 0.0.2, bukan 7.x
seperti Cheat Engine resmi. Script yang mensyaratkan `getCEVersion()`
minimal 7.x bakal mengira versi Fork Engine terlalu lama. Kalau kamu
menulis script buat Fork Engine, cek fitur yang kamu butuhkan saja,
jangan terpaku nomor versi, atau terima rentang 0.0x secara eksplisit.

Nama fungsinya sengaja tetap sama biar kompatibel. `getCEVersion`,
`getCheatEngineDir`, dan kawan-kawannya tetap pakai nama upstream,
jadi script lama tetap jalan.

## Fungsi umum

Sedikit contoh API-nya:

```lua
local hp = readInteger("game.exe+1234")   -- baca nilai 4-byte
writeInteger("game.exe+1234", 999)        -- tulis balik nilainya
print(getCEVersion())                     -- versi Fork Engine
local list = getAddressList()             -- daftar alamatnya
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- kunci entri itu
```

Fungsi baca/tulisnya ada dalam beberapa ukuran: `readByte`,
`readSmallInteger`, `readInteger`, `readQword`, `readFloat`,
`readDouble`, `readString`, masing-masing ada pasangan `write...`-nya.
Alamat bisa berupa angka atau string yang dipahami symbol handler,
misalnya `"game.exe+1234"` atau nama simbol yang sudah didaftarkan.

## Referensi lengkap

Daftar fungsi lengkapnya ikut terpasang bareng Fork Engine sebagai
**`celua.txt`** di folder install. Buka lewat
**Help > Lua documentation**. File itu acuan resminya; halaman ini
cuma gambaran umum.

Kembali ke [Home](Home.md).
