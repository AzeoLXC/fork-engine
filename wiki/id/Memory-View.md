# Memory View

Di Memory View kamu bisa melihat kode dan isi memori program target
apa adanya. Buka lewat tombol **Memory View** di jendela utama, atau
klik kanan alamat lalu pilih **Browse this memory region**.

## Isinya dua bagian

- **Bagian atas: disassembler.** Machine code program ditampilkan
  sebagai instruksi assembly, alamatnya di kiri. Kamu bisa scroll,
  lompat ke alamat pakai **Ctrl+G**, cari instruksi, dan mengikuti
  jump maupun call.
- **Bagian bawah: tampilan hex.** Isinya byte memori mentah, kolom
  teksnya di kanan. Berguna buat memeriksa struktur data, string, dan
  nilai di sekitar alamat yang kamu temukan.

## Yang bisa kamu lakukan di sini

- **Cari instruksi yang menulis ke alamat.** Klik kanan alamat di
  jendela utama, lalu pilih **Find out what writes to this address**.
  Fork Engine memasang breakpoint lalu menampilkan instruksi apa saja
  yang mengubah nilai itu. Biasanya ini langkah pertama sebelum bikin
  script [Auto Assembler](Auto-Assembler.md) yang meng-hook kodenya,
  bukan cuma mengunci nilai.
- **Cari instruksi yang mengakses alamat.** Mirip, tapi akses baca
  juga ikut tertangkap. Berguna kalau kamu mau tahu nilai itu dipakai
  buat apa saja.
- **Pasang breakpoint** di instruksi buat menjeda program di titik itu
  dan memeriksa register serta stack.
- **Ubah byte langsung** di tampilan hex buat coba-coba cepat. Backup
  dulu table-mu; satu byte salah saja bisa bikin target crash.

## Hati-hati

Debugger menjeda program target. Game online dan anti-cheat bisa
menyadari ini, dan proses yang berhenti juga bisa memicu watchdog.
Jadi debugging-nya buat program offline yang memang boleh kamu
periksa saja, seperti di halaman [Home](Home.md).

Kalau disassembly-nya terlihat acak, kemungkinan yang kamu lihat itu
data, bukan kode, atau build yang kamu pakai buat attach salah. Cek
[FAQ](FAQ.md) buat penjelasan lainnya.

Kembali ke [Home](Home.md).
