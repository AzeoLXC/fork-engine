# Tutorial

Fork Engine sudah dilengkapi program tutorial klasiknya: target
latihan kecil dengan nilai yang sudah diketahui, dibuat khusus buat
belajar scanner tanpa perlu repot membuka game beneran. Buka dari
menu **Help**:

- **Fork Engine Tutorial** - tutorial 32-bit. Attach pakai
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - tutorial 64-bit. Attach pakai
  **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - beberapa game kecil buat latihan
  lanjutan setelah dasar-dasarnya sudah terasa gampang.

## Yang diajarkan tahap-tahapnya

Tutorial ini membahas skill intinya satu per satu, secara berurutan:

1. Scan nilai pasti dan cara mempersempit hasilnya.
2. Scan unknown initial value (increased/decreased) buat angka yang
   tidak ditampilkan.
3. Nilai float dan double, misalnya health bar yang nilainya bukan
   bilangan bulat.
4. Mencari tahu apa yang menulis ke sebuah alamat, dan menangani kode
   yang menyentuh banyak objek sekaligus.
5. Pointer: nilai yang berpindah tiap sesi, dan cara melacaknya.
   Halaman [Pointer Scan](Pointer-Scan.md) membahas cara otomatisnya.
6. Code injection pakai [Auto Assembler](Auto-Assembler.md).
7. Struktur data, supaya dari satu alamat yang ketemu kamu bisa
   sampai ke field lain di objek yang sama.

## Cara memaksimalkannya

- Kerjakan tahapnya berurutan dulu di percobaan pertama, soalnya
  tahap berikutnya mengandalkan materi tahap sebelumnya.
- Kalau scan tidak menemukan apa pun, cek dulu build-nya sudah cocok
  atau belum (tutorial x86 dipasangkan dengan Fork Engine x86), lalu
  baca ulang petunjuk di tahap itu. Kesalahan yang paling sering
  terjadi dirangkum di [FAQ](FAQ.md).
- Setelah berhasil, ulangi tahap yang sama dengan cara berbeda.
  Misalnya, selesaikan tahap pointer secara manual, lalu ulangi
  pakai pointer scanner, dan bandingkan hasilnya.

Kalau tutorialnya sudah terasa gampang, berarti kamu siap pindah ke
game offline beneran. Mulainya dari
[Attach ke Proses](Attach-to-Process.md).

Kembali ke [Home](Home.md).
