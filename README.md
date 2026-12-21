# 🏪 DATABASE PROJECT
### Sistem Pengelolaan Pembelian, Penjualan, dan Persediaan Barang

<p align="center">
  **✨ TOKO CANDRA CELL ✨**

  Tugas Besar Sistem Basis Data · 2026

  Program Studi Teknik Informatika · STITEK Bontang
</p>

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Project](https://img.shields.io/badge/Project-Academic-blueviolet?style=for-the-badge)
![Tables](https://img.shields.io/badge/Database_Tables-08-2E8B57?style=for-the-badge)

---

## 📌 01. PROJECT OVERVIEW

Selamat datang di repository **Database Toko Candra Cell!** 👋

Repository ini merupakan dokumentasi pengerjaan Tugas Besar Mata Kuliah Sistem Basis Data yang berfokus pada perancangan dan implementasi basis data untuk pengelolaan pembelian, penjualan, serta persediaan barang pada Toko Candra Cell.

Proyek ini dirancang untuk menghasilkan struktur basis data yang terorganisasi, memiliki relasi antartabel, dan mendukung pengelolaan informasi secara lebih terstruktur.

## 🎯 02. PROJECT OBJECTIVES

Tujuan dari perancangan basis data ini adalah:

- 📂 Mengorganisasi data barang, kategori, dan supplier.
- 🛒 Mengelola transaksi pembelian dan penjualan.
- 📦 Mendukung pencatatan perubahan stok barang.
- 🔗 Menerapkan relasi Primary Key dan Foreign Key.
- 🧩 Melakukan normalisasi data dari UNF, 1NF, 2NF, hingga 3NF.
- 💻 Mengimplementasikan basis data menggunakan MySQL.

## 🗂️ 03. DATABASE OVERVIEW

Database `db_toko_kelontong` terdiri dari **8 tabel utama** yang saling berhubungan.

| No. | Nama Tabel | Fungsi |
|:---:|---|---|
| 01 | `kategori` | Mengelola kategori barang |
| 02 | `supplier` | Menyimpan data pemasok |
| 03 | `barang` | Menyimpan informasi barang |
| 04 | `pembelian` | Mencatat transaksi pembelian |
| 05 | `detail_pembelian` | Menyimpan rincian pembelian |
| 06 | `penjualan` | Mencatat transaksi penjualan |
| 07 | `detail_penjualan` | Menyimpan rincian penjualan |
| 08 | `mutasi_stok` | Mencatat perubahan stok |

## 🖼️ 04. DATABASE RECORDS PREVIEW

Berikut merupakan dokumentasi visual isi data dari delapan tabel yang telah diimplementasikan pada database MySQL.

### 🏷️ 01 — Tabel Kategori

Mengelola pengelompokan barang berdasarkan jenis dan kebutuhan produk.

![Tabel Kategori](<sc tubes/Screenshot 2026-12-21 233211.png>)

---

### 🏢 02 — Tabel Supplier

Menyimpan informasi pemasok yang menyediakan barang untuk toko.

![Tabel Supplier](<sc tubes/Screenshot 2026-12-21 233229.png>)

---

### 📦 03 — Tabel Barang

Menyimpan informasi barang, kode barang, harga jual, satuan, dan stok.

![Tabel Barang](<sc tubes/Screenshot 2026-12-21 233246.png>)

---

### 🛒 04 — Tabel Pembelian

Mencatat transaksi pembelian barang dari supplier.

![Tabel Pembelian](<sc tubes/Screenshot 2026-12-21 233315.png>)

---

### 🧾 05 — Tabel Detail Pembelian

Menyimpan rincian barang, jumlah, harga beli, dan subtotal setiap transaksi pembelian.

![Tabel Detail Pembelian](<sc tubes/Screenshot 2026-12-21 233335.png>)

---

### 🧺 06 — Tabel Detail Penjualan

Menyimpan rincian barang yang terjual, jumlah, harga jual, dan subtotal.

![Tabel Detail Penjualan](<sc tubes/Screenshot 2026-12-21 233354.png>)

---

### 📊 07 — Tabel Mutasi Stok

Mencatat perubahan persediaan barang, baik stok masuk, stok keluar, maupun penyesuaian.

![Tabel Mutasi Stok](<sc tubes/Screenshot 2026-12-21 233415.png>)

---

### 💰 08 — Tabel Penjualan

Menyimpan informasi transaksi penjualan, tanggal, metode pembayaran, dan total penjualan.

![Tabel Penjualan](<sc tubes/Screenshot 2026-12-21 233609.png>)

---

## ⚙️ 05. IMPLEMENTATION & TESTING

Implementasi basis data dilakukan menggunakan beberapa perangkat berikut:

| Tools | Kegunaan |
|---|---|
| 🐬 MySQL | Sistem manajemen basis data |
| 🖥️ Laragon | Lingkungan server lokal |
| 🌐 phpMyAdmin | Pengelolaan database |
| ⌨️ MySQL CMD | Eksekusi perintah SQL |

Pengujian database mencakup:

- `CREATE` — Membuat database dan tabel.
- `INSERT` — Menambahkan data.
- `SELECT` — Menampilkan data.
- `UPDATE` — Memperbarui data.
- `DELETE` — Menghapus data.
- `JOIN` — Menggabungkan data dari beberapa tabel.

## 👩🏻‍💻 06. STUDENT INFORMATION

| Keterangan | Identitas |
|---|---|
| Nama | Salwa Salsabila |
| NIM | 202512019 |
| Program Studi | Teknik Informatika |
| Perguruan Tinggi | STITEK Bontang |
| Dosen Pengampu | Ir. Abadi Nugroho, S.Kom., M.Kom. |

## 📁 07. REPOSITORY CONTENTS

| File / Folder | Keterangan |
|---|---|
| `README.md` | Dokumentasi proyek |
| `db_toko_kelontong.sql` | Backup struktur dan data database |
| `sc tubes/` | Dokumentasi visual delapan tabel database |

---

## ✨ THANK YOU FOR VISITING!

Terima kasih telah mengunjungi repository proyek ini.

*Designed & documented with dedication.*

**DATABASE PROJECT · 2026**

STITEK Bontang 🎓
