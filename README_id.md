# Cheat Engine (fork AzeoLXC)

Cheat Engine membantumu melihat isi program Windows yang sedang berjalan,
mencari nilai seperti health, skor, atau jumlah item, lalu memantau atau
mengubahnya saat program berjalan. Kebanyakan orang memakainya untuk game
offline, dan alat ini juga enak buat belajar cara kerja software dari
dalam.

Ini adalah fork komunitas yang dikelola AzeoLXC, dengan build Windows
yang diterbitkan di
[halaman Releases](https://github.com/AzeoLXC/cheat-engine/releases).
Fork ini terpisah dari rilis resmi Cheat Engine.

[Read in English](README.md)

> [!NOTE]
> Pakai alat ini hanya pada software yang kamu miliki atau boleh kamu
> periksa, idealnya offline. Mengubah game online berdampak ke pemain
> lain, bisa melanggar aturan game, dan bisa membuat akunmu kena ban.

## Unduh

Ambil build terbaru dari
[Releases](https://github.com/AzeoLXC/cheat-engine/releases). Ada dua
file, dan pilihan yang benar tergantung program yang ingin kamu periksa,
bukan cuma versi Windows-mu:

- **`x64`** untuk program 64-bit. Sebagian besar game dan aplikasi
  Windows modern sudah 64-bit, jadi biasanya ini yang kamu butuhkan.
- **`x86`** untuk program 32-bit, termasuk game lama.

Cheat Engine dan program target sebaiknya sama arsitekturnya. Kalau hasil
scan kosong atau prosesnya tidak bisa dibuka, versi yang tidak cocok
adalah hal pertama yang perlu dicek.

Unduh hanya dari halaman Releases repo ini. Nama Cheat Engine sering
dipakai untuk unduhan palsu, dan situs random adalah cara gampang untuk
mendapat file yang tidak kamu minta.

## Scan pertamamu

Ini alur dasarnya, memakai nilai game yang bisa kamu lihat di layar:

1. Jalankan game atau programnya, lalu catat nilai yang bisa kamu ubah,
   misalnya skor, health, atau jumlah item.
2. Buka Cheat Engine dan pakai pemilih proses untuk memilih program yang
   sedang berjalan.
3. Ketik nilai saat ini di kotak scan, lalu klik **First Scan**.
   Biasanya hasilnya daftar alamat yang panjang. Itu normal.
4. Kembali ke program dan ubah nilainya, misalnya dengan memakai item
   atau menerima damage.
5. Ketik nilai barunya, lalu klik **Next Scan**. Daftarnya makin pendek
   setiap putaran.
6. Ulangi sampai tersisa satu atau beberapa alamat saja. Klik dua kali
   alamatnya untuk memasukkannya ke daftar, lalu ubah nilainya atau
   centang kotaknya untuk membekukannya.

Kalau kamu tidak tahu nilai pastinya, mulai dengan scan unknown initial
value, lalu persempit dengan scan increased atau decreased value saat
angkanya berubah di program.

## Fitur lainnya

Setelah nyaman dengan scan dasar, masih banyak yang bisa dijelajahi:

- Debugger dan disassembler untuk mengikuti apa yang dilakukan program
- Scripting Lua untuk mengotomatiskan scan dan membuat alat kecil
- Pointer scanning, supaya alamat yang sudah ketemu bisa ditemukan lagi
  setelah program dimulai ulang
- Trainer maker untuk membungkus perubahanmu jadi file mandiri

Kamu tidak butuh semua itu untuk mulai. Scan dasar sudah mencakup
sebagian besar alasan orang membuka Cheat Engine.

## Kalau ada masalah

- **Proses tidak bisa dibuka:** cek dulu kecocokan arsitekturnya. Kalau
  program target berjalan sebagai administrator, Cheat Engine mungkin
  juga perlu berjalan sebagai administrator. Sebagian program memang
  melindungi dirinya; tolong jangan mencoba mengakali perlindungan itu.
- **Hasil kosong, atau daftarnya habis:** nilai di layar mungkin
  dibulatkan, disimpan sebagai tipe lain, atau berubah karena hal lain
  di antara scan. Mulai scan baru dan coba tipe nilai yang berbeda.
- **Alamat tidak bekerja lagi setelah restart:** itu wajar. Alamat
  berpindah antar sesi, dan untuk itulah pointer scanning dan cheat
  table yang disimpan.
- **Windows atau antivirus menandai unduhan:** alat yang memeriksa
  memori program lain memang sering memicu software keamanan. Pastikan
  file-nya berasal dari halaman Releases repo ini, dan tolong jangan
  mematikan perlindunganmu hanya untuk menjalankan salinan dari tempat
  lain. Kalau rilis dari sini yang ditandai, buka issue dengan versi
  Windows dan antivirusmu supaya bisa diperiksa.

## Tentang fork ini

Fork ini dikelola oleh [AzeoLXC](https://github.com/AzeoLXC). Menu
**View AzeoLXC releases** di dalam aplikasi membuka halaman Releases repo
ini, jadi mengecek build yang lebih baru cukup satu klik.

Menemukan masalah pada fork ini, atau punya pertanyaan soal rilis?
Silakan pakai [GitHub Issues](https://github.com/AzeoLXC/cheat-engine/issues).

Cheat Engine sendiri berasal dari proyek upstream di
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Semua kredit untuk alat ini milik penulis asli dan para kontributornya.
