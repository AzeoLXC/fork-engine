# FAQ

## Apakah Fork Engine sama dengan Cheat Engine?

Ini fork-nya: berbasis Cheat Engine karya Dark Byte dan para
kontributornya, tapi dikelola terpisah oleh AzeoLXC, dengan nama,
logo, installer, dan penomoran versinya sendiri. Table, trainer,
script Lua, dan plugin tetap kompatibel. Perbedaan lengkapnya ada di
[About](About.md).

## Apakah berbayar? Di mana tombol donasinya?

Tidak ada, dan memang tidak berbayar. Fork Engine adalah proyek
non-donasi: tanpa Patreon, tanpa iklan, tanpa microtransaction. Kalau
ada halaman download yang meminta uang, itu bukan dari kami. Ambil
saja dari
[halaman GitHub Releases](https://github.com/AzeoLXC/fork-engine/releases).

## Antivirusku menandai installer-nya. Apakah terinfeksi?

Memory scanner dan debugger memang kelihatan mencurigakan di mata
antivirus, karena kerjanya membuka proses lain dan mengubah
memorinya. Itu saja sudah cukup buat memicu deteksi generik, bahkan
untuk build yang bersih. Download hanya dari halaman Releases resmi
di atas, dan kalau mau lebih yakin, cocokkan file-nya dengan
`SHA256SUMS.txt` yang diterbitkan. Langkah verifikasinya dijelaskan
di `SECURITY.md` di repo.

## Scan tidak menemukan apa pun. Apa yang salah?

Penyebab paling umum, urut dari yang paling sering kejadian:

1. **Build-nya salah.** Target 64-bit butuh **Fork Engine (x64)**,
   target 32-bit butuh **Fork Engine (x86)**.
2. **Tipe nilainya salah.** Health yang tampil sebagai bar mungkin
   tersimpan sebagai float, bukan integer 4-byte. Coba tipe **All**,
   atau scan increased/decreased saja, bukan nilai pasti.
3. **Angka yang tampil sudah dibulatkan.** Bar yang menunjukkan 100
   bisa saja nilai aslinya 99.6. Di kasus seperti ini, scan float
   dengan opsi pembulatan tampilan bisa membantu.
4. **Prosesnya dilindungi.** Sebagian program, terutama game online
   dengan anti-cheat, memang memblokir akses sama sekali.

## Alamatnya kemarin bekerja, hari ini salah.

Itu normal, datanya memang berpindah. Pakai
[Pointer Scan](Pointer-Scan.md) buat mencari rantai yang tetap awet
setelah restart, atau buat script [Auto Assembler](Auto-Assembler.md)
yang meng-hook kodenya langsung.

## Table bilang butuh Cheat Engine 7.x dan menolak berjalan.

Penomoran versi Fork Engine mulai dari 0.0.1, jadi `getCEVersion()`
mengembalikan angka kecil seperti `0.04`. Script yang mengecek versi
7.x secara kaku akan salah mengira angka itu "terlalu tua". Fiturnya
sebenarnya ada, pengecekannya saja yang bermasalah. Detail dan cara
mengatasinya ada di halaman [Lua](Lua.md).

## Setting Cheat Engine-ku ke mana?

Fork Engine menyimpan setting-nya terpisah dari Cheat Engine resmi,
jadi keduanya bisa terpasang bareng. Setting lama tidak diimpor
otomatis. Atur saja preferensimu sekali di Fork Engine, nanti akan
tersimpan sendiri.

## Di mana aku melaporkan bug atau minta bantuan?

Buka issue di [repo GitHub](https://github.com/AzeoLXC/fork-engine).
Sertakan versi Fork Engine yang kamu pakai, build-nya x64 atau x86,
dan ceritakan kamu lagi ngapain waktu masalahnya muncul. Screenshot
juga sangat membantu.

Kembali ke [Home](Home.md).
