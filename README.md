# Tugas Rutin 2 - Aplikasi Console Kasir Sederhana

## (a) Identitas Mahasiswa
* **Nama:** Hafizham Mufti Siregar
* **NIM:** 4243250020
* **Kelas:** PSIK 24D
* **Mata Kuliah:** Pemrograman Mobile

---

## (b) Tangkapan Layar Pengujian Program

### 1. Skenario Pesanan Valid (Mendapat Diskon >= Rp100.000)

<img width="497" height="461" alt="Screenshot 2026-12-08 205638" src="https://github.com/user-attachments/assets/e9a0025c-0d4c-4823-b442-ca257540ecb8" />


### 2. Skenario Pesanan Mengandung Kode Salah / Jumlah Tidak Valid

<img width="573" height="342" alt="pesanan gagal" src="https://github.com/user-attachments/assets/741a66d2-3bc7-4d52-acf0-73d8e1db8c05" />

---

## (c) Penjelasan Perbedaan var, final, const dan Null safety

var, final dan const bekerja secara berbeda dalam mengelola nilai variable. var memungkinkan nilai variabel diubah kembali selama tipe datanya tetap sama seperti nilai awal. final membuat variabel hanya dapat diisi satu kali saat program berjalan (runtime), misalnya pada baris ke-28 (`final String input = stdin.readLineSync() ?? '';`) yang nilainya baru diketahui setelah pengguna mengetikkan pesanan. Sementara itu, `const` digunakan untuk nilai tetap yang sudah pasti sejak kode dikompilasi (compile-time).

Penerapan *null safety* pada program ini sangat berperan mencegah *crash* akibat data kosong. Pada baris ke-28, operator `?? ''` memastikan variabel `input` tetap berisi teks kosong jika `readLineSync()` mengembalikan `null`. Selain itu, pada baris ke-46 (`final produk = katalog[kode];`), pencarian kode yang tidak terdaftar akan menghasilkan nilai `null`. Melalui pengecekan eksplisit `if (produk == null)` pada baris ke-48 dan validasi `int.tryParse` pada baris ke-43, program dapat menolak input yang salah dengan aman tanpa berhenti secara paksa.

---

## (d) Pernyataan Penggunaan AI
Dalam pengerjaan Tugas ini saya menggunakan AI gemini untuk membantu memverifikasi kesesuaian isi kode dengan ketentuan modul. membantu memahami peran dan penggunaan map, fold dan set. seluruh kode telah diuji coba secara mandiri di vscode dan dipahami alur kerjanya.
Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Gemini) untuk memverifikasi kesesuaian struktur kode dengan spesifikasi modul, membantu menyusun logika pemrosesan *string* serta koleksi (`map`, `fold`, `Set`), dan merapikan kerangka dokumentasi. Seluruh kode program telah diuji coba secara mandiri di lingkungan lokal dan dipahami alur kerjanya.
