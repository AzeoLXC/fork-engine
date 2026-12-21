# Lua

Fork Engine sudah dilengkapi Lua, jadi table dan trainer bisa
mengotomatiskan scan, membuat jendela sendiri, merespons hotkey, dan
menghitung hal-hal yang tidak bisa ditangani daftar alamat biasa.
Kalau ada table yang minta menjalankan script Lua waktu kamu
membukanya, nah, script semacam itulah yang dibahas di halaman ini.

## Di mana script berada

- **Table > Show Cheat Table Lua Script** buat mengedit script yang
  tersimpan di dalam table yang sedang dibuka. Script itu jalan saat
  table dimuat, setelah muncul prompt konfirmasi, kecuali prompt-nya
  kamu matikan.
- **Memory View > Tools > Lua Engine** membuka konsol interaktif
  buat coba-coba langsung di proses yang sedang ter-attach.
- Script [Auto Assembler](Auto-Assembler.md) juga bisa memanggil Lua
  lewat blok `{$lua}`.

## Catatan versi

Fork Engine punya penomoran versinya sendiri, mulai dari 0.0.1.
Makanya `getCEVersion()` mengembalikan angka kecil (misalnya `0.04`
untuk versi 0.0.2), bukan angka 7.x seperti di Cheat Engine resmi.
Script yang mengecek `getCEVersion()` dengan batas minimum 7.x akan
mengira Fork Engine terlalu tua. Kalau kamu menulis script buat Fork
Engine, cek saja fitur yang kamu butuhkan, jangan terpaku batas
versi, atau sekalian terima rentang 0.0x secara eksplisit.

Nama fungsinya sengaja tidak diubah demi kompatibilitas.
`getCEVersion`, `getCheatEngineDir`, dan teman-temannya tetap pakai
nama dari upstream supaya script yang sudah ada tetap bisa jalan.

## Fungsi umum

Ini sedikit contoh API-nya:

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

Fungsi baca dan tulisnya tersedia dalam berbagai ukuran:
`readByte`, `readSmallInteger`, `readInteger`, `readQword`,
`readFloat`, `readDouble`, `readString`, plus pasangan `write...`-nya
masing-masing. Alamat bisa ditulis sebagai angka, atau sebagai string
yang dipahami symbol handler, misalnya `"game.exe+1234"` atau nama
simbol yang sudah terdaftar.

## Referensi lengkapnya

Daftar fungsi lengkapnya sudah disertakan bersama Fork Engine
sebagai **`celua.txt`** di folder install, dan bisa dibuka lewat
**Help > Lua documentation**. File itulah acuan utamanya; halaman ini
cuma gambaran umumnya saja.

Kembali ke [Home](Home.md).
