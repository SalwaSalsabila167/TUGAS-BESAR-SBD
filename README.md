# 🏪 DATABASE PROJECT

### Sistem Pengelolaan Pembelian, Penjualan, dan Persediaan Barang

\<p align="center">   \<b>✨ TOKO CANDRA CELL ✨\</b>\<br>   Tugas Besar Sistem Basis Data · 2026\<br>   Program Studi Teknik Informatika · STITEK Bontang \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge\&logo=mysql\&logoColor=white)">   \<img src="[https://img.shields.io/badge/Project-Academic-blueviolet?style=for-the-badge](https://img.shields.io/badge/Project-Academic-blueviolet?style=for-the-badge)">   \<img src="[https://img.shields.io/badge/Tables-08-2E8B57?style=for-the-badge](https://img.shields.io/badge/Tables-08-2E8B57?style=for-the-badge)"> \</p>

---

## 📌 01. PROJECT OVERVIEW

Selamat datang di repository **Database Toko Candra Cell!** 👋

Repository ini merupakan dokumentasi pengerjaan Tugas Besar Mata Kuliah Sistem Basis Data yang berfokus pada perancangan dan implementasi basis data untuk pengelolaan pembelian, penjualan, serta persediaan barang pada Toko Candra Cell.

Proyek ini dirancang untuk menghasilkan struktur basis data yang terorganisasi, memiliki relasi antartabel, dan mendukung pengelolaan informasi secara lebih terstruktur.

## 🎯 02. PROJECT OBJECTIVES

- 📂 Mengorganisasi data barang, kategori, dan supplier.
- 🛒 Mengelola transaksi pembelian dan penjualan.
- 📦 Mendukung pencatatan perubahan stok barang.
- 🔗 Menerapkan relasi Primary Key dan Foreign Key.
- 🧩 Melakukan normalisasi data dari UNF, 1NF, 2NF, hingga 3NF.
- 💻 Mengimplementasikan basis data menggunakan MySQL.

## 🗂️ 03. DATABASE OVERVIEW

Database `db_toko_kelontong` terdiri dari **8 tabel utama**:

| No. | Nama Tabel         | Fungsi                       |
| :-: | ------------------ | ---------------------------- |
|  01 | `kategori`         | Mengelola kategori barang    |
|  02 | `supplier`         | Menyimpan data pemasok       |
|  03 | `barang`           | Menyimpan informasi barang   |
|  04 | `pembelian`        | Mencatat transaksi pembelian |
|  05 | `detail_pembelian` | Menyimpan rincian pembelian  |
|  06 | `penjualan`        | Mencatat transaksi penjualan |
|  07 | `detail_penjualan` | Menyimpan rincian penjualan  |
|  08 | `mutasi_stok`      | Mencatat perubahan stok      |

## 🖼️ 04. DATABASE RECORDS PREVIEW

Berikut merupakan dokumentasi isi data dari delapan tabel yang telah diimplementasikan.

### 🏷️ 01 — Tabel Kategori

Mengelola pengelompokan barang berdasarkan jenis dan kebutuhan produk.



### 🏢 02 — Tabel Supplier

Menyimpan informasi pemasok yang menyediakan barang untuk toko.



### 📦 03 — Tabel Barang

Menyimpan informasi barang, kode barang, harga jual, satuan, dan stok.



### 🛒 04 — Tabel Pembelian

Mencatat transaksi pembelian barang dari supplier.



### 🧾 05 — Tabel Detail Pembelian

Menyimpan rincian barang, jumlah, harga beli, dan subtotal setiap transaksi pembelian.



### 🧺 06 — Tabel Detail Penjualan

Menyimpan rincian barang yang terjual, jumlah, harga jual, dan subtotal.



### 📊 07 — Tabel Mutasi Stok

Mencatat perubahan persediaan barang, baik stok masuk, stok keluar, maupun penyesuaian.



### 💰 08 — Tabel Penjualan

Menyimpan informasi transaksi penjualan, tanggal, metode pembayaran, dan total penjualan.



## ⚙️ 05. IMPLEMENTATION & TESTING

Implementasi basis data dilakukan menggunakan:

| Tools         | Kegunaan                    |
| ------------- | --------------------------- |
| 🐬 MySQL      | Sistem manajemen basis data |
| 🖥️ Laragon   | Lingkungan server lokal     |
| 🌐 phpMyAdmin | Pengelolaan database        |
| ⌨️ MySQL CMD  | Eksekusi perintah SQL       |

Pengujian database mencakup:

- `CREATE` — Membuat database dan tabel.
- `INSERT` — Menambahkan data.
- `SELECT` — Menampilkan data.
- `UPDATE` — Memperbarui data.
- `DELETE` — Menghapus data.
- `JOIN` — Menggabungkan data dari beberapa tabel.

## 👩🏻‍💻 06. STUDENT INFORMATION

| Keterangan       | Identitas                         |
| ---------------- | --------------------------------- |
| Nama             | Salwa Salsabila                   |
| NIM              | 202512019                         |
| Program Studi    | Teknik Informatika                |
| Perguruan Tinggi | STITEK Bontang                    |
| Dosen Pengampu   | Ir. Abadi Nugroho, S.Kom., M.Kom. |

## 📁 07. REPOSITORY CONTENTS

| File / Folder           | Keterangan                                |
| ----------------------- | ----------------------------------------- |
| `README.md`             | Dokumentasi proyek                        |
| `db_toko_kelontong.sql` | Backup struktur dan data database         |
| `sc tubes/`             | Dokumentasi visual delapan tabel database |

---

\<p align="center">
&#x20; \<b>✨ THANK YOU FOR VISITING ✨\</b>\<br>
&#x20; \<i>Designed & Documented with dedication.\</i>\<br>\<br>
&#x20; © 2026 · Tugas Besar Sistem Basis Data\<br>
&#x20; \<b>STITEK Bontang\</b>
\</p>
