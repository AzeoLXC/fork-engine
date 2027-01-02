# Attach ke Proses

Sebelum bisa scan apa pun, Fork Engine harus membuka dulu program
yang mau kamu periksa. Ini yang disebut attach ke proses.

## Membuka proses

1. Jalankan program target dulu, lalu buka sampai nilai yang mau kamu
   ubah kelihatan di layar.
2. Di Fork Engine, klik tombol proses di pojok kiri atas (ikon
   komputer), atau pakai **File > Open Process**.
3. Pilih programmu dari daftar, lalu klik **Open**. Kalau berhasil
   attach, nama prosesnya muncul di bagian atas jendela utama.

Daftar itu menampilkan program yang sedang berjalan beserta ikonnya.
Kalau programmu tidak muncul, mungkin programnya belum jalan, atau
jalan pakai user lain atau hak administrator. Coba jalankan Fork
Engine sebagai administrator juga.

## Pilih build yang benar

Samakan build-nya dengan targetmu:

- Program 64-bit: **Fork Engine (x64)**
- Program 32-bit: **Fork Engine (x86)**

Build yang tidak cocok bisa bikin proses gagal dibuka, atau scan
kosong padahal nilainya jelas ada.

## Scan pertamamu

1. Ketik nilai yang kamu lihat di program ke kotak **Value**, lalu
   klik **First Scan**.
2. Balik ke programnya dan ubah nilainya (kena damage, pakai uang di
   game, atau ambil item).
3. Masukkan nilai barunya, lalu klik **Next Scan**. Ulangi sampai
   tersisa beberapa alamat saja.
4. Klik dua kali alamatnya buat masukin ke daftar alamat di bagian
   bawah. Di situ kamu bisa mengunci atau mengubah nilainya.

Kalau angka pastinya tidak ditampilkan, tipe scan seperti **Increased
value** atau **Decreased value** tetap bisa dipakai tanpa perlu tahu
angkanya sama sekali.

## Catatan

- Sebagian program memang melindungi dirinya supaya tidak bisa
  dibuka. Fork Engine tidak bisa attach ke semuanya, dan itu wajar.
- Begitu program target ditutup, sesinya selesai. Alamat yang sudah
  kamu temukan bisa berpindah di sesi berikutnya. Halaman
  [Pointer Scan](Pointer-Scan.md) menjelaskan cara mencari alamat
  yang tetap valid setelah restart.

Kembali ke [Home](Home.md).
