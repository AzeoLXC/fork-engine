# Pointer Scan

Alamat hasil scan biasanya berubah tiap program di-restart. Datanya
pindah, jadi alamat sesi sebelumnya sekarang menunjuk ke data yang sudah
tidak relevan. **Pointer** itu alamat yang isinya alamat lain, dan
program biasanya menyimpan pointer stabil ke objek pentingnya. Pointer
scanner menelusuri mundur dari alamat yang kamu temukan sampai ketemu
titik awal yang stabil, biasanya di module utama program.

## Idenya singkatnya

Health-mu tersimpan di alamat yang berubah tiap sesi. Tapi di suatu
tempat ada pointer yang menyimpan alamat itu, pointer lain menyimpan
alamat pointer itu, dan seterusnya sampai ketemu lokasi tetap di file
programnya sendiri. Rantai itu, ditulis sebagai `game.exe+1234` plus
daftar offset, bakal selalu mengarah ke tempat yang benar tiap sesi.

## Cara scan-nya

1. Cari dulu alamatnya seperti biasa, lihat halaman
   [Attach ke Proses](Attach-to-Process.md).
2. Klik kanan alamat itu, lalu pilih **Pointer scan for this
   address**.
3. Buat percobaan pertama, pakai pengaturan bawaannya saja. **Max
   level** lebih tinggi bisa menemukan rantai lebih panjang, tapi
   scan-nya jauh lebih lama dan hasilnya jauh lebih banyak.
4. Setelah scan selesai, restart program target, cari lagi nilainya
   di alamat barunya, lalu pakai **Pointer scanner > Rescan memory**
   dengan alamat itu. Rantai yang masih mengarah ke tempat yang benar
   bakal tersisa, sisanya dibuang.
5. Ulangi rescan setelah restart satu-dua kali lagi. Biasanya yang
   tersisa tinggal sedikit rantai yang bisa diandalkan.
6. Klik dua kali hasil pilihanmu buat memasukkannya ke daftar alamat
   sebagai entri pointer.

## Tips

- Utamakan rantai yang mulai dari module utama (`game.exe+...`)
  daripada dari alokasi heap. Rantai dari module yang
  paling tetap valid setelah restart.
- Rantai pendek dengan offset kecil umumnya lebih bisa diandalkan
  daripada rantai panjang yang offset-nya besar-besar.
- Rescan pakai save atau level lain juga bagus buat menyaring hasil.
- Kalau tidak ada rantai yang tersisa, mungkin nilai itu diakses lewat
  kode, bukan pointer stabil. Biasanya jalan keluarnya bikin script
  [Auto Assembler](Auto-Assembler.md) yang meng-hook instruksi yang
  mengakses nilai itu.

Kembali ke [Home](Home.md).
