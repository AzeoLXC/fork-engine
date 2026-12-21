# Memory View

Memory View adalah tempat buat melihat kode dan isi memori program
target apa adanya. Buka lewat tombol **Memory View** di jendela
utama, atau klik kanan sebuah alamat lalu pilih **Browse this memory
region**.

## Dua bagiannya

- **Bagian atas: disassembler.** Di sini machine code program
  ditampilkan sebagai instruksi assembly, dengan alamatnya di sebelah
  kiri. Kamu bisa scroll, lompat ke alamat tertentu pakai **Ctrl+G**,
  mencari instruksi, dan menelusuri jump maupun call.
- **Bagian bawah: tampilan hex.** Isinya byte memori mentah, dengan
  kolom teks di sebelah kanan. Berguna buat memeriksa struktur data,
  string, dan nilai-nilai di sekitar alamat hasil scan-mu.

## Yang bisa kamu lakukan di sini

- **Cari tahu apa yang menulis ke alamat.** Klik kanan alamat di
  jendela utama, lalu pilih **Find out what writes to this address**.
  Fork Engine akan memasang breakpoint dan menampilkan daftar
  instruksi yang mengubah nilai itu. Ini biasanya langkah pertama
  sebelum membuat script [Auto Assembler](Auto-Assembler.md) yang
  meng-hook kodenya langsung, bukan sekadar mengunci nilai.
- **Cari tahu apa yang mengakses alamat.** Idenya mirip, tapi yang
  ini juga menangkap akses baca. Berguna kalau kamu mau paham nilai
  itu dipakai buat apa saja.
- **Pasang breakpoint** di sebuah instruksi buat menjeda program di
  titik itu, lalu memeriksa register dan stack-nya.
- **Ubah byte langsung** di tampilan hex buat eksperimen cepat.
  Backup dulu table-mu, soalnya satu byte yang salah saja bisa bikin
  target crash.

## Sedikit peringatan

Debugger akan menjeda program target. Game online dan sistem
anti-cheat bisa mendeteksi hal ini, dan proses yang terjeda juga bisa
memicu watchdog. Jadi, batasi debugging hanya untuk program offline
yang memang boleh kamu periksa, seperti disebutkan di halaman
[Home](Home.md).

Kalau hasil disassembly-nya terlihat acak dan tidak masuk akal,
kemungkinan besar yang kamu lihat itu data, bukan kode, atau build
yang ter-attach memang salah. Cek [FAQ](FAQ.md) buat penjelasan
lebih lanjut.

Kembali ke [Home](Home.md).
