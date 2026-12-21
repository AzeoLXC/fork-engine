# Attach ke Proses

Sebelum bisa scan apa pun, Fork Engine harus membuka dulu program
yang mau kamu periksa. Langkah ini yang disebut attach ke proses.

## Membuka proses

1. Jalankan program target dulu, lalu masuk ke bagian di mana nilai
   yang mau kamu ubah sudah terlihat di layar.
2. Di Fork Engine, klik tombol proses di pojok kiri atas (ikon
   komputer), atau pakai **File > Open Process**.
3. Pilih programmu dari daftar, lalu klik **Open**. Kalau attach-nya
   berhasil, nama prosesnya akan muncul di bagian atas jendela utama.

Di daftar itu tampil program-program yang sedang berjalan beserta
ikonnya. Kalau programmu tidak ada di sana, bisa jadi programnya
belum jalan, atau jalan sebagai user lain atau dengan hak
administrator. Kalau begitu, coba jalankan Fork Engine sebagai
administrator juga.

## Pilih build yang benar

Pakai build yang arsitekturnya cocok dengan target:

- Program 64-bit: **Fork Engine (x64)**
- Program 32-bit: **Fork Engine (x86)**

Kalau build-nya tidak cocok, prosesnya bisa gagal dibuka, atau scan
tidak menghasilkan apa pun padahal nilainya jelas-jelas ada.

## Scan pertamamu

1. Ketik nilai yang kamu lihat di program ke kotak **Value**, lalu
   klik **First Scan**.
2. Balik ke programnya dan ubah nilainya (kena damage, belanja pakai
   uang di game, atau ambil item).
3. Masukkan nilai barunya, lalu klik **Next Scan**. Ulangi sampai
   tersisa beberapa alamat saja.
4. Klik dua kali alamatnya buat memasukkannya ke daftar alamat di
   bagian bawah. Di situ kamu bisa mengunci atau mengubah nilainya.

Kalau angka pastinya tidak ditampilkan, tipe scan seperti **Increased
value** atau **Decreased value** tetap bisa dipakai tanpa perlu tahu
angkanya sama sekali.

## Catatan

- Sebagian program memang melindungi dirinya supaya tidak bisa
  dibuka. Fork Engine tidak bisa attach ke semuanya, dan itu wajar.
- Begitu program target ditutup, sesinya selesai. Alamat yang sudah
  kamu temukan bisa berpindah di sesi berikutnya. Halaman
  [Pointer Scan](Pointer-Scan.md) menjelaskan cara mencari alamat
  yang tetap awet.

Kembali ke [Home](Home.md).
