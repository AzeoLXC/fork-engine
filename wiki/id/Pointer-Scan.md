# Pointer Scan

Alamat hasil scan biasanya berubah setiap kali program di-restart.
Datanya berpindah tempat, jadi alamat dari sesi sebelumnya sekarang
menunjuk ke data yang sudah tidak relevan. **Pointer** adalah alamat
yang isinya alamat lain, dan program biasanya menyimpan pointer yang
stabil ke objek-objek pentingnya. Pointer scanner bekerja mundur dari
alamat yang kamu temukan, mencari titik awal yang stabil, biasanya di
dalam module utama program.

## Idenya dalam satu paragraf

Nilai health-mu tersimpan di alamat yang berubah tiap sesi. Tapi di
suatu tempat, ada pointer yang menyimpan alamat itu, lalu pointer
lain yang menyimpan alamat pointer itu, dan begitu seterusnya,
sampai akhirnya sampai di lokasi tetap di dalam file program itu
sendiri. Rantai inilah, yang ditulis sebagai `game.exe+1234` plus
daftar offset, yang akan selalu mengarah ke tempat yang benar di
setiap sesi.

## Menjalankan scan

1. Cari alamatnya dengan cara biasa dulu, seperti di
   [Attach ke Proses](Attach-to-Process.md).
2. Klik kanan alamat itu, lalu pilih **Pointer scan for this
   address**.
3. Buat percobaan pertama, pakai saja pengaturan bawaannya. **Max
   level** yang lebih tinggi memang bisa menemukan rantai yang lebih
   panjang, tapi prosesnya jauh lebih lama dan hasilnya jauh lebih
   banyak.
4. Setelah scan selesai, restart program targetnya, cari lagi
   nilainya di alamat yang baru, lalu pakai **Pointer scanner >
   Rescan memory** dengan alamat baru itu. Rantai yang masih mengarah
   ke tempat yang benar akan tersisa, sisanya terbuang.
5. Ulangi rescan setelah satu-dua kali restart lagi. Yang tersisa
   biasanya tinggal daftar pendek berisi rantai yang bisa diandalkan.
6. Klik dua kali hasil yang kamu mau buat memasukkannya ke daftar
   alamat sebagai entri pointer.

## Tips

- Utamakan rantai yang berawal di module utama (`game.exe+...`)
  daripada yang berawal di alokasi heap. Rantai berbasis module
  paling awet menghadapi restart.
- Rantai yang pendek dengan offset kecil umumnya lebih bisa
  diandalkan daripada rantai panjang dengan offset yang besar-besar.
- Rescan pakai save atau level yang berbeda juga filter tambahan
  yang bagus.
- Kalau tidak ada rantai yang tersisa, bisa jadi nilai itu memang
  diakses lewat kode, bukan lewat pointer yang stabil. Dalam kasus
  seperti itu, cara yang biasa dipakai adalah membuat script
  [Auto Assembler](Auto-Assembler.md) yang meng-hook instruksi yang
  mengaksesnya.

Kembali ke [Home](Home.md).
