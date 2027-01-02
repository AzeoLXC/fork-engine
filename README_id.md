<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Dengan Fork Engine, kamu bisa melihat isi program Windows yang
sedang berjalan, mencari nilai seperti health, skor, atau jumlah
item, lalu memantau atau mengubahnya langsung saat program berjalan.
Kebanyakan orang memakainya buat game offline, tapi tool ini juga
enak buat belajar cara kerja software dari dalam.

Fork Engine adalah fork komunitas Cheat Engine yang dikelola
AzeoLXC. Build Windows-nya dirilis di
[halaman Releases](https://github.com/AzeoLXC/fork-engine/releases),
dan fork ini terpisah dari rilis resmi Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Pakai tool ini hanya untuk software milikmu sendiri atau yang
> memang boleh kamu periksa, sebaiknya yang offline saja. Mengubah
> game online berdampak ke pemain lain, bisa melanggar aturan game,
> dan akunmu bisa kena ban.

## Download

Download build terbaru dari
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Ada dua
varian, dan dua-duanya berisi build x86 dan x64:

- **`Fork-Engine_..._universal_Setup.exe`** pilihan normalnya.
  Jalankan installer itu, lalu pilih mau install buat akunmu saja
  atau buat semua akun di PC. Install per-user tidak butuh hak
  administrator. Setelah terpasang, Fork Engine muncul di Start Menu
  dan bisa di-uninstall dari Windows Settings seperti aplikasi lain.
  Update checker di dalam aplikasi mengunduh varian ini.
- **`Fork-Engine_..._portable.zip`** tidak perlu install. Ekstrak di
  mana saja, lalu jalankan `forkengine-x86_64.exe` atau
  `forkengine-i386.exe` dari folder hasil ekstrak. Pengaturan tetap
  disimpan di registry `HKEY_CURRENT_USER\Software\Fork Engine`,
  jadi portable-nya di file, bukan di pengaturan.

Varian mana pun yang kamu pilih, isinya kedua build. Mana yang perlu kamu
jalankan tergantung program yang mau kamu periksa, bukan cuma
versi Windows-mu:

- **Fork Engine (x64)** untuk program 64-bit. Kebanyakan game dan
  aplikasi Windows modern sudah 64-bit, jadi biasanya yang ini yang
  kamu pakai.
- **Fork Engine (x86)** untuk program 32-bit, termasuk game lama.

Arsitektur Fork Engine dan program target harus cocok. Kalau
hasil scan kosong atau prosesnya tidak bisa dibuka, cek dulu apakah
build yang kamu pakai sudah cocok.

Download hanya dari halaman Releases repo ini. Nama tool seperti
ini sering dipakai buat menyebarkan file palsu, jadi jangan asal
ambil dari situs acak kalau tidak mau dapat file yang tidak jelas
asalnya.

## Scan pertamamu

Alur dasarnya seperti ini, contohnya pakai nilai game yang terlihat
di layar:

1. Jalankan game atau programnya, lalu catat nilai yang mau kamu
   ubah, misalnya skor, health, atau jumlah item.
2. Buka Fork Engine, lalu pilih program yang sedang berjalan lewat
   tombol proses.
3. Ketik nilai yang sekarang tampil di kotak scan, lalu klik
   **First Scan**. Hasilnya biasanya berupa daftar alamat yang
   panjang. Itu wajar.
4. Balik ke programnya dan ubah nilainya, misalnya dengan memakai
   item atau kena damage.
5. Ketik nilai barunya, lalu klik **Next Scan**. Setiap putaran,
   daftarnya akan makin pendek.
6. Ulangi sampai tersisa satu atau beberapa alamat saja. Klik dua
   kali alamatnya buat memasukkannya ke daftar di bawah, lalu ubah
   nilainya atau centang kotaknya supaya nilainya terkunci (freeze).

Kalau nilai pastinya tidak kamu ketahui, mulai saja dengan scan
**Unknown initial value**, lalu saring daftarnya dengan scan
**Increased value** atau **Decreased value** setiap kali angkanya
berubah di program.

## Fitur lainnya

Kalau scan dasar sudah lancar, masih banyak fitur lain yang bisa
kamu coba:

- Debugger dan disassembler buat menelusuri apa yang dilakukan
  program
- Scripting Lua buat mengotomatiskan scan dan bikin tool kecil
  sendiri
- Pointer scanning, supaya alamat yang sudah ketemu bisa dicari
  lagi setelah program di-restart
- Trainer maker buat mengemas perubahanmu jadi file trainer
  standalone

Semua itu tidak wajib buat mulai. Scan dasar saja sudah cukup untuk
kebanyakan kebutuhan orang yang membuka Fork Engine.

## Kompatibilitas

Yang berubah cuma namanya, formatnya tetap sama. Cheat table
(`.CT`), trainer (`.CETRAINER`), script Lua, dan plugin dari Cheat
Engine tetap bisa dipakai seperti sebelumnya.

Satu-satunya pengecualian adalah pengaturan. Fork Engine menyimpan
pengaturannya sendiri di `HKEY_CURRENT_USER\Software\Fork Engine`,
terpisah dari Cheat Engine resmi, jadi pengaturan lamamu di Cheat
Engine tidak ikut terbawa.

Fitur komunitas CE Share dari upstream mati secara default: tidak
ada popup setup saat pertama kali jalan, dan daftar server tidak
diambil saat startup. File-nya tetap disertakan kalau kamu mau
mengaktifkannya manual. Ubah nama `autorun/ceshare.lua.disabled`
jadi `ceshare.lua`, lalu restart Fork Engine buat mengaktifkannya.

## Kalau ada masalah

- **Proses tidak bisa dibuka:** cek dulu arsitekturnya sudah cocok
  atau belum. Kalau program target jalan sebagai administrator, Fork
  Engine mungkin juga perlu dijalankan sebagai administrator.
  Sebagian program memang melindungi dirinya sendiri, dan
  perlindungan itu jangan coba-coba diakali.
- **Tidak ada hasil, atau daftarnya kosong:** nilai yang tampil di
  layar mungkin sudah dibulatkan, tersimpan sebagai tipe lain, atau
  berubah karena hal lain di antara dua scan. Mulai scan baru dan
  coba tipe nilai yang berbeda.
- **Alamatnya tidak bekerja lagi setelah restart:** itu wajar.
  Alamat memang berpindah tiap sesi, dan di situlah gunanya pointer
  scanning dan cheat table yang kamu simpan.
- **Windows atau antivirus menandai file-nya:** tool yang memeriksa
  memori program lain memang sering memicu peringatan keamanan.
  Pastikan file yang kamu download berasal dari halaman Releases
  repo ini, dan jangan matikan perlindungan antivirus cuma buat
  menjalankan file dari sumber lain. Kalau rilis dari sini yang
  ditandai, buka issue dan sertakan versi Windows serta antivirus
  yang kamu pakai supaya bisa dicek.

## Dibangun dari source

Fork Engine dibuat standalone dan mudah diaudit. Aplikasinya, Lua,
VEH debugger, speedhack, tutorial, launcher, library TCC, Java
agent, dan hook Direct3D semuanya di-build di CI dari source di
repo ini. SQLite, LuaFileSystem, libipt, dan libmikmod disertakan
di `third_party/` lengkap dengan lisensi upstream-nya. Binary
prebuilt yang tersisa cuma `dbghelp.dll`/`symsrv.dll` dari
Microsoft. Stub trainer standalone juga di-build di CI dari
source-nya.

Semua komponen pihak ketiga, pemiliknya, dan lisensinya tercantum
di [THIRD_PARTY.md](THIRD_PARTY.md). Installer rilis juga disertai
`SHA256SUMS.txt` supaya hasil download bisa diverifikasi.

## Tentang fork ini

Fork ini dikelola oleh [AzeoLXC](https://github.com/AzeoLXC). Link
**Fork maintained by AzeoLXC** di jendela About aplikasi akan membuka
repo ini, jadi buat cek build yang lebih baru tinggal klik saja.

Ada masalah di fork ini, atau ada pertanyaan soal rilis? Langsung
saja ke [GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine berbasis Cheat Engine dari proyek upstream di
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Kredit untuk tool aslinya sepenuhnya milik penulisnya, Dark Byte, dan
para kontributornya.

Komponen pihak ketiga, pemiliknya, dan lisensinya tercantum di
[THIRD_PARTY.md](THIRD_PARTY.md).
