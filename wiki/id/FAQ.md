# FAQ

## Fork Engine sama saja dengan Cheat Engine?

Ini fork: asalnya dari Cheat Engine karya Dark Byte dan para
kontributornya, tapi dikelola terpisah oleh AzeoLXC, dengan nama,
logo, installer, dan penomoran versinya sendiri. Table, trainer,
script Lua, dan plugin tetap kompatibel. Bedanya lengkap ada di
[About](About.md).

## Bayar tidak? Tombol donasinya di mana?

Tidak ada. Fork Engine memang gratis dan non-donasi: tanpa Patreon,
tanpa iklan, tanpa microtransaction. Kalau ada halaman download yang
minta uang, itu bukan halaman resmi. Ambil saja dari
[halaman GitHub Releases](https://github.com/AzeoLXC/fork-engine/releases).

## Antivirus menandai installer-nya. Ini virus bukan?

Memory scanner dan debugger memang gampang dicurigai antivirus,
soalnya kerjanya membuka proses lain dan mengubah memorinya. Itu saja
sudah bisa memicu deteksi generik, bahkan di build yang bersih.
Download cuma dari halaman Releases resmi di atas, dan kalau mau lebih
yakin, cocokkan file-nya dengan `SHA256SUMS.txt` yang diterbitkan.
Langkah verifikasinya ada di `SECURITY.md` di repo.

## Scan-nya kosong terus. Salahnya di mana?

Biasanya salah satu dari ini, urut dari yang paling sering:

1. **Build-nya tidak cocok.** Target 64-bit butuh
   **Fork Engine (x64)**, target 32-bit butuh **Fork Engine (x86)**.
2. **Tipe nilainya salah.** Health yang tampil sebagai bar bisa saja
   float, bukan integer 4-byte. Coba **All**, atau scan
   increased/decreased, jangan nilai pasti.
3. **Angka tampilannya dibulatkan.** Bar yang kelihatan 100 bisa saja
   aslinya 99.6. Scan float dengan opsi tampilan dibulatkan bisa
   membantu di kasus kayak gini.
4. **Prosesnya dilindungi.** Sebagian program, apalagi game online
   dengan anti-cheat, memang tidak bisa dibuka sama sekali.

## Kemarin alamatnya bisa dipakai, hari ini kok salah?

Itu normal, datanya memang pindah. Pakai
[Pointer Scan](Pointer-Scan.md) buat mencari rantai yang
tetap valid setelah restart, atau bikin script
[Auto Assembler](Auto-Assembler.md) yang meng-hook kodenya langsung.

## Table-nya minta Cheat Engine 7.x dan menolak jalan

Versi Fork Engine mulai dari 0.0.1, jadi `getCEVersion()`
mengembalikan angka kecil seperti `0.04`. Script yang kaku mengecek
7.x bakal salah mengira angka itu "terlalu lama". Fiturnya ada, yang
bermasalah cuma pengecekannya. Detail dan cara mengatasinya ada di
halaman [Lua](Lua.md).

## Pengaturan Cheat Engine-mu ke mana?

Fork Engine menyimpan pengaturannya terpisah dari Cheat Engine resmi,
jadi keduanya bisa dipakai bareng. Pengaturan lama tidak ikut diimpor
otomatis; atur preferensimu sekali di Fork Engine dan pengaturan itu
bakal tetap tersimpan.

## CE Share-nya ke mana?

Secara default mati. Fork Engine tidak menampilkan setup komunitas
saat pertama kali dibuka seperti upstream, dan tidak mengambil daftar
server cheatengine.org waktu startup. File CE Share-nya tetap ikut
terpasang: ubah nama `autorun/ceshare.lua.disabled` jadi
`ceshare.lua`, lalu restart Fork Engine kalau mau mengaktifkannya
manual.

## Lapor bug atau minta bantuan ke mana?

Buka issue di [repo GitHub](https://github.com/AzeoLXC/fork-engine).
Tulis versi Fork Engine yang kamu pakai, build-nya x64 atau x86, dan
kamu lagi ngapain waktu masalahnya muncul. Screenshot juga sangat
membantu.

Kembali ke [Home](Home.md).
