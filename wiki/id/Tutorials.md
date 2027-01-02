# Tutorial

Fork Engine sudah membawa program tutorial klasik: target latihan
kecil dengan nilai yang sudah diketahui, buat belajar scanner tanpa
harus membuka game beneran. Buka dari menu **Help**:

- **Fork Engine Tutorial** - tutorial 32-bit. Attach pakai
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - tutorial 64-bit. Attach pakai
  **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - beberapa game kecil buat latihan
  setelah dasar-dasarnya terasa gampang.

## Yang kamu pelajari di tiap tahap

Tutorialnya mengajarkan skill inti satu per satu, berurutan:

1. Scan nilai pasti lalu mempersempit hasilnya.
2. Scan unknown initial value (increased/decreased) buat angka yang
   tidak ditampilkan.
3. Nilai float dan double, seperti health bar yang bukan bilangan
   bulat.
4. Mencari instruksi yang menulis ke alamat, plus menangani kode yang
   menyentuh banyak objek sekaligus.
5. Pointer: nilai yang pindah tiap sesi dan cara melacaknya. Cara
   otomatisnya dibahas di halaman [Pointer Scan](Pointer-Scan.md).
6. Code injection pakai [Auto Assembler](Auto-Assembler.md).
7. Struktur data, supaya dari satu alamat kamu bisa sampai ke field
   lain di objek yang sama.

## Tips mengerjakannya

- Kerjakan berurutan di percobaan pertama, soalnya tahap berikutnya
  mengandalkan tahap sebelumnya.
- Kalau scan kosong, cek dulu build-nya cocok atau tidak (tutorial
  x86 pakai Fork Engine x86), lalu baca ulang petunjuk tahap itu.
  Jebakan yang paling sering kejadian ada di [FAQ](FAQ.md).
- Kalau sudah berhasil, ulangi tahap yang sama dengan cara lain.
  Misalnya, selesaikan tahap pointer manual dulu, lalu pakai pointer
  scanner, dan bandingkan.

Kalau tutorialnya sudah terasa membosankan, berarti kamu siap pindah ke
game offline beneran. Mulainya dari
[Attach ke Proses](Attach-to-Process.md).

Kembali ke [Home](Home.md).
