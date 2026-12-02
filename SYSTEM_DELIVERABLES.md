# 📋 SYSTEM DELIVERABLES
## POS Matcha (Point of Sale Application)
**Document Identifier:** Deliverable-02 / DPP401 / Capstone Project  
**Author / Developer:** Project Team  
**Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)  
**GitHub Repository:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha) (`branch: main`)  
**System Status:** Fully Operational, Live Deployed & Production-Ready  
**Date:** November 2026  

---

## 📑 DAFTAR ISI (TABLE OF CONTENTS)

1. [Executive Summary & System Overview](#1-executive-summary--system-overview)
2. [BAGIAN 1: USER MANUAL (PANDUAN PENGGUNA)](#bagian-1-user-manual-panduan-pengguna)
   - [1.1 Persyaratan Sistem & Akses](#11-persyaratan-sistem--akses)
   - [1.2 Modul Autentikasi (Login & Logout)](#12-modul-autentikasi-login--logout)
   - [1.3 Modul Kasir (Point of Sale Workspace)](#13-modul-kasir-point-of-sale-workspace)
   - [1.4 Modul Transaksi & Pencetakan Struk](#14-modul-transaksi--pencetakan-struk)
   - [1.5 Modul Manajemen Menu Admin (CRUD)](#15-modul-manajemen-menu-admin-crud)
   - [1.6 Modul Riwayat Transaksi & Cetak Ulang Struk](#16-modul-riwayat-transaksi--cetak-ulang-struk)
   - [1.7 Modul Keamanan: Ganti Password Admin](#17-modul-keamanan-ganti-password-admin)
3. [BAGIAN 2: SOURCE CODE & ARCHITECTURE SPECIFICATION](#bagian-2-source-code--architecture-specification)
   - [2.1 Tech Stack Detail](#21-tech-stack-detail)
   - [2.2 Struktur Direktori Proyek](#22-struktur-direktori-proyek)
   - [2.3 Modul Inti & State Management (`usePos`)](#23-modul-inti--state-management-usepos)
   - [2.4 Keamanan Route & Middleware (`middleware.ts`)](#24-keamanan-route--middleware-middlewarets)
   - [2.5 Database Schema & DDL Script (PostgreSQL Supabase)](#25-database-schema--ddl-script-postgresql-supabase)
   - [2.6 Source Code Repository & Git Access](#26-source-code-repository--git-access)
4. [BAGIAN 3: DEPLOYMENT FILES & INSTALLATION GUIDE](#bagian-3-deployment-files--installation-guide)
   - [3.1 Panduan Instalasi Lokal (Local Environment Setup)](#31-panduan-instalasi-lokal-local-environment-setup)
   - [3.2 Konfigurasi Database & Storage di Supabase](#32-konfigurasi-database--storage-di-supabase)
   - [3.3 Environment Variables Reference](#33-environment-variables-reference)
   - [3.4 Panduan Deployment Produksi (Vercel Platform)](#34-panduan-deployment-produksi-vercel-platform)
   - [3.5 Build & Health Check Scripts](#35-build--health-check-scripts)
5. [BAGIAN 4: VERIFIKASI SISTEM & TEST CASES](#bagian-4-verifikasi-sistem--test-cases)
   - [4.1 Matriks Pengujian Sistem (System Verification Matrix)](#41-matriks-pengujian-sistem-system-verification-matrix)

---

# 1. Executive Summary & System Overview

Aplikasi **POS Matcha** adalah sistem kasir berbasis web (*cloud Point of Sale*) yang dirancang khusus untuk mengelola operasional penjualan kedai minuman dan makanan berbahan dasar matcha premium. 

### Karakteristik Utama Sistem:
* **Target Pengguna:** Kasir/Barista (pencatatan pesanan & pembayaran) dan Admin/Pemilik Kedai (manajemen produk, stok, laporan, dan keamanan).
* **Arsitektur:** Jamstack Modern menggunakan **Next.js (App Router)** dan **Supabase Backend-as-a-Service**.
* **Keamanan:** Proteksi rute berbasis sesi terotentikasi (*Cookie-based SSR Auth Middleware*).
* **Desain:** Mengusung filosofi *Japanese Zen Minimalism* dengan palet warna hijau matcha organik dan tipografi modern yang responsif di perangkat desktop maupun seluler (*mobile-friendly*).

---

# BAGIAN 1: USER MANUAL (PANDUAN PENGGUNA)

## 1.1 Persyaratan Sistem & Akses

### Tautan Akses Sistem (System Access URLs):
* **Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Local Development URL:** `http://localhost:3000/`
* **Default Login Route:** [https://pos-matcha.vercel.app/login](https://pos-matcha.vercel.app/login)

### Kebutuhan Perangkat Keras & Lunak:
| Komponen | Spesifikasi Minimum | Rekomendasi |
| :--- | :--- | :--- |
| **Perangkat** | PC / Laptop / Tablet / Smartphone | Layar Tablet atau Laptop (1080p) |
| **Web Browser** | Google Chrome 100+, Edge 100+, Safari 15+ | Google Chrome / Chromium Browser |
| **Koneksi Internet** | 1 Mbps stabil (Online Cloud POS) | 5 Mbps+ Wi-Fi / LAN |
| **Printer Struk** | Printer Standar / Thermal POS Printer (58mm / 80mm) | Thermal Receipt Printer ESC/POS |

---

## 1.2 Modul Autentikasi (Login & Logout)

Aplikasi menerapkan sistem keamanan terpusat. Halaman kasir dan admin tidak dapat diakses tanpa sesi login aktif.

```
+-----------------------------------------------------------+
|                        HALAMAN LOGIN                      |
|                                                           |
|       [ Logo Daun ] Matcha POS                            |
|       "Keindahan dalam kesederhanaan."                   |
|                                                           |
|       +---------------------------------------------+     |
|       | Email    : [ admin@pos.com                ] |     |
|       | Password : [ **********                   ] |     |
|       |                                             |     |
|       | [          MASUK SEKARANG  ->             ] |     |
|       +---------------------------------------------+     |
+-----------------------------------------------------------+
```

### Langkah Login:
1. Buka browser dan arahkan URL ke alamat sistem (misal: `http://localhost:3000` atau URL hosting Vercel).
2. Jika belum login, sistem otomatis mengalihkan ke `/login`.
3. Masukkan **Alamat Email** dan **Kata Sandi** yang telah didaftarkan.
4. Klik tombol **MASUK SEKARANG**.
5. Jika kredensial valid, pengguna langsung diarahkan ke halaman utama **Aplikasi Kasir**. Jika salah, notifikasi kesalahan (*alert*) akan ditampilkan.

### Langkah Logout:
1. Buka menu **Panel Admin** melalui tombol navigasi di pojok kanan atas.
2. Klik tombol berwarna merah **KELUAR** (`SignOut`).
3. Sesi otentikasi akan dihapus secara aman dari *cookie* dan pengguna dikembalikan ke halaman login.

---

## 1.3 Modul Kasir (Point of Sale Workspace)

Halaman utama kasir (`/`) menyediakan antarmuka cepat dengan dua bagian: **Katalog Produk** (sisi kiri) dan **Keranjang Belanja / Cart** (sisi kanan).

```
+--------------------------------------------------------------------------+
| [Leaf] Matcha POS | Premium Beverages            [ Panel Admin (Gear) ] |
+--------------------------------------------------------------------------+
| [Semua Menu] [Matcha Latte] [Pure Matcha] ...   | Cari: [ matcha...    ] |
+-------------------------------------------------+------------------------+
| +-------------------+   +-------------------+   | DAFTAR BELANJA         |
| | [Gambar Matcha]   |   | [Gambar Latte]    |   | ---------------------- |
| | Uji Matcha        |   | Matcha Latte Cold |   | Uji Matcha   x2        |
| | Rp 25.000 (Stok:8)|   | Rp 30.000 (Stok:5)|   | Rp 50.000  [-] 2 [+] X |
| | [+ Tambah]        |   | [+ Tambah]        |   |                        |
| +-------------------+   +-------------------+   | METODE BAYAR:          |
| +-------------------+   +-------------------+   | [ TUNAI ]   [ QRIS ]   |
| | Ceremonial Grade  |   | Matcha Dessert    |   | ---------------------- |
| | Rp 45.000 (Stok:2)|   | Rp 35.000 (HABIS) |   | TOTAL: Rp 50.000       |
| | [+ Tambah]        |   | [ Habis ]         |   | [  BAYAR SEKARANG   ]  |
| +-------------------+   +-------------------+   +------------------------+
```

### Langkah Operasional Kasir:
1. **Filter Berdasarkan Kategori:** Klik salah satu *tab* kategori (misal: *Matcha Latte*, *Pure Matcha*, atau *Semua Menu*).
2. **Pencarian Produk:** Ketik nama produk pada kolom pencarian di pojok kanan atas filter untuk menemukan menu secara instan.
3. **Menambah Menu ke Keranjang:**
   - Klik kartu produk atau tombol **Tambah**.
   - Produk otomatis masuk ke keranjang di sisi kanan.
   - Jika stok produk `0`, tombol produk berstatus non-aktif (*Stok Habis*).
4. **Mengatur Kuantitas Pesanan:**
   - Klik ikon `+` (Tambah) untuk menambah porsi.
   - Klik ikon `-` (Kurang) untuk mengurangi porsi (jika dikurangi di bawah 1, produk otomatis terhapus dari keranjang).
   - Klik ikon `Trash` untuk menghapus item langsung dari keranjang.
   - *Catatan:* Sistem secara otomatis membatasi penambahan jumlah agar tidak melebihi stok yang tersedia di database.

---

## 1.4 Modul Transaksi & Pencetakan Struk

### Langkah Melakukan Checkout:
1. Pastikan produk dan jumlah pesanan di keranjang belanja sudah sesuai.
2. Pilih metode pembayaran pada tab **Metode Pembayaran**:
   - **TUNAI (`CASH`):** Pembayaran secara tunai langsung.
   - **QRIS (`QRIS`):** Pembayaran non-tunai melalui scan QRIS.
3. Periksa nominal pada baris **TOTAL**.
4. Klik tombol **BAYAR SEKARANG**.
5. Sistem akan:
   - Mencatat transaksi ke tabel `transactions`.
   - Mencatat setiap rincian item ke tabel `transaction_items` (termasuk harga saat transaksi).
   - Mengurangi stok produk di tabel `products` secara otomatis.
   - Mengosongkan keranjang belanja.
   - Menampilkan modal pop-up **Pembayaran Sukses**.

### Langkah Mencetak Struk:
1. Pada pop-up **Pembayaran Sukses**, klik tombol **Cetak Struk**.
2. Jendela cetak browser (*print dialog*) akan terbuka secara otomatis dengan format struk belanja POS (ukuran lebar 58mm/80mm siap cetak).
3. Pilih printer struk fisik atau pilih opsi **Save as PDF** untuk mencetak struk secara digital.
4. Klik **Tutup** untuk kembali ke mode kasir siap melayani pelanggan berikutnya.

---

## 1.5 Modul Manajemen Menu Admin (CRUD)

Akses melalui URL `/admin` atau klik tombol **Panel Admin** pada header kasir.

```
+--------------------------------------------------------------------------+
| [Leaf] Panel Pengelola | Admin: admin@pos.com                            |
| [ RIWAYAT ]  [ APLIKASI KASIR ]  [ PASSWORD ]  [ KELUAR ]               |
+------------------------------------+-------------------------------------+
| FORM TAMBAH / UBAH MENU            | DAFTAR MENU PRODUK                  |
| ---------------------------------- | ----------------------------------- |
| Nama Menu  : [ Matcha Float      ] | [Foto] Matcha Latte                 |
| Harga (Rp) : [ 32000             ] | Kategori: Beverages                 |
| Stok       : [ 20                ] | Harga: Rp 28.000 | Stok: 15         |
| Kategori   : [ Matcha Blend    v ] | [ Ubah ]  [ Hapus ]                 |
| Foto Menu  : [ Pilih File...     ] | ----------------------------------- |
|                                    | [Foto] Matcha Roll Cake             |
| [ SIMPAN PRODUK ]                  | Kategori: Desserts                  |
| (atau Batal Edit jika mode ubah)   | Harga: Rp 35.000 | Stok: 7          |
|                                    | [ Ubah ]  [ Hapus ]                 |
+------------------------------------+-------------------------------------+
```

### 1. Menambah Menu Baru:
1. Isi **Nama Produk** (contoh: *Matcha Ice Cream*).
2. Masukkan **Harga** (angka tanpa titik/koma, contoh: `25000`).
3. Masukkan jumlah **Stok** awal (contoh: `50`).
4. Pilih **Kategori** produk dari *dropdown*.
5. (Opsional) Klik **Pilih File** untuk mengunggah foto menu (format `.jpg`, `.png`, atau `.webp`).
6. Klik **SIMPAN PRODUK**. Foto akan otomatis diunggah ke Supabase Storage Bucket `product-images` dan data tersimpan ke tabel produk.

### 2. Mengubah Menu (Update):
1. Pada tabel *Daftar Menu Produk*, klik tombol **Ubah** pada baris produk yang ingin disunting.
2. Form di sebelah kiri akan berubah menjadi mode **Ubah Menu** dan terisi data produk tersebut.
3. Lakukan pengeditan nama, harga, stok, kategori, atau ganti foto jika diperlukan.
4. Klik **SIMPAN PRODUK** untuk memperbarui data, atau klik **Batal Edit** untuk membatalkan.

### 3. Menghapus Menu (Delete):
1. Klik tombol **Hapus** pada produk terkait.
2. Sistem akan menampilkan konfirmasi: *"Apakah Anda yakin ingin menghapus produk ini?"*.
3. Klik **OK**.
4. **Proteksi Integritas Data:** Jika produk tersebut sudah pernah memiliki riwayat transaksi, sistem akan menolak penghapusan dengan peringatan:
   > *"Gagal hapus: Produk ini sudah memiliki riwayat transaksi. Menghapusnya akan merusak data laporan."*
   Hal ini untuk menjamin keaslian data audit pembukuan keuangan toko.

---

## 1.6 Modul Riwayat Transaksi & Cetak Ulang Struk

Akses melalui menu Admin -> tombol **RIWAYAT** (`/admin/transactions`).

```
+--------------------------------------------------------------------------+
| [Clock] Riwayat Transaksi | Laporan Penjualan     [ <- KEMBALI KE ADMIN ]|
+--------------------------------------------------------------------------+
| ID / WAKTU        | DETAIL ITEM PEMBELIAN          | TOTAL & AKSI        |
| ----------------- | ------------------------------ | ------------------- |
| #a1b2c3d4         | - Matcha Latte Cold x2         | Rp 60.000           |
| 16/11/2026, 10:15 |   Rp 60.000                    |                     |
| [QRIS]            |                                | [ Cetak Struk ]     |
| ----------------- | ------------------------------ | ------------------- |
| #e5f6g7h8         | - Pure Ceremonial Matcha x1    | Rp 45.000           |
| 16/11/2026, 09:30 |   Rp 45.000                    |                     |
| [CASH]            |                                | [ Cetak Struk ]     |
+--------------------------------------------------------------------------+
```

### Fitur Riwayat Transaksi:
1. **Daftar Kronologis:** Transaksi diurutkan dari yang paling baru (`order by created_at desc`).
2. **Detail Komprehensif:** Menampilkan ID transaksi unik (UUID 8 karakter pertama), tanggal & jam, metode pembayaran (badge CASH / QRIS), serta nama dan jumlah tiap menu yang dipesan.
3. **Cetak Ulang Struk (Reprint):** Jika pelanggan meminta struk fisik ulang beberapa hari kemudian, kasir/admin cukup menekan tombol **Cetak Struk** pada baris transaksi tersebut.

---

## 1.7 Modul Keamanan: Ganti Password Admin

Akses melalui menu Admin -> tombol **PASSWORD** (`Key` icon).

1. Klik tombol **PASSWORD** di header Admin.
2. Pop-up modal **Ganti Password** akan muncul.
3. Masukkan **Password Baru** (minimal 6 karakter).
4. Masukkan kembali pada kolom **Konfirmasi Password Baru**.
5. Klik **SIMPAN PASSWORD**.
6. Sistem memverifikasi kecocokan password dan langsung memperbarui kredensial di layanan Supabase Auth tanpa perlu tautan email reset.

---

# BAGIAN 2: SOURCE CODE & ARCHITECTURE SPECIFICATION

## 2.1 Tech Stack Detail

| Layer | Teknologi | Versi | Peran dalam Sistem |
| :--- | :--- | :--- | :--- |
| **Framework** | Next.js (App Router) | 16.1.1 | Framework React fullstack, routing server-client, & bundling aset |
| **UI Library** | React | 19.2.3 | Komponen antarmuka deklaratif berbasis hook |
| **Language** | TypeScript | 5.x | Static typing untuk meminimalisir runtime bugs |
| **Styling** | TailwindCSS | 4.x | CSS Engine dengan token tema `@theme` untuk palet organik matcha |
| **Icons** | @phosphor-icons/react | 2.1.10 | Ikon UI modern konsisten |
| **Backend & Auth** | Supabase SSR & JS | 2.89.0 / 0.8.0 | Layanan Backend-as-a-Service (PostgreSQL, Auth, Storage) |
| **Fonts** | Geist Sans & Mono | Built-in | Tipografi sans-serif modern |

---

## 2.2 Struktur Direktori Proyek

```
pos-matcha/
├── app/
│   ├── (components)/             # Komponen modular antarmuka Kasir
│   │   ├── Cart.tsx              # Sidebar keranjang belanja & modal struk
│   │   ├── ProductCard.tsx       # Kartu display per menu produk
│   │   └── ProductList.tsx       # Grid daftar katalog menu produk
│   ├── admin/                    # Rute Dasbor Admin (/admin)
│   │   ├── (components)/         # Komponen khusus admin
│   │   │   ├── PrintReceiptButton.tsx # Komponen tombol cetak ulang struk
│   │   │   ├── ProductForm.tsx   # Form input/edit produk & upload foto
│   │   │   └── ProductTable.tsx  # Tabel daftar menu & aksi Ubah/Hapus
│   │   ├── transactions/         # Rute Riwayat Transaksi (/admin/transactions)
│   │   │   └── page.tsx          # Halaman tabel log riwayat transaksi
│   │   └── page.tsx              # Halaman utama dasbor admin
│   ├── login/                    # Rute Autentikasi Pengguna (/login)
│   │   └── page.tsx              # Halaman form login dengan visual hero
│   ├── globals.css               # Styling global & konfigurasi tema matcha Tailwind v4
│   ├── layout.tsx                # Root layout HTML & deklarasi font
│   └── page.tsx                  # Halaman kasir utama (Point of Sale)
├── hooks/
│   └── usePos.ts                 # Custom Hook pusat state management kasir & admin
├── lib/
│   └── supabaseClient.ts         # Inisialisasi Supabase Browser Client
├── public/                       # Aset publik statis (gambar hero, logo, ikon)
│   └── matcha-hero.png           # Gambar hero untuk panel login
├── types/
│   └── index.d.ts                # TypeScript Interface & Type Definitions
├── .env                          # File konfigurasi kredensial (Local Env)
├── middleware.ts                 # Next.js Server Middleware untuk proteksi route
├── next.config.ts                # Konfigurasi Next.js
├── package.json                  # Definisi paket dependensi & skrip NPM
└── tsconfig.json                 # Konfigurasi kompilator TypeScript
```

---

## 2.3 Modul Inti & State Management (`usePos`)

Semua interaksi logika transaksi kasir dan mutasi data dikonsolidasi di dalam hook [`hooks/usePos.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/hooks/usePos.ts):

* `fetchProducts()` & `fetchCategories()`: Pengambilan data real-time dari Supabase.
* `addProduct()` & `updateProduct()`: Mengunggah berkas gambar ke *bucket* `product-images`, memperoleh URL publik, dan menyimpan *payload* produk ke database.
* `deleteProduct()`: Melakukan validasi relasi pada tabel `transaction_items` sebelum menghapus produk demi menjaga integritas data.
* `addToCart()` & `updateQuantity()`: Memvalidasi ketersediaan stok fisik produk secara presisi agar tidak terjadi *overselling*.
* `handleCheckout()`: Menjalankan *batch transaction* (membuat rekod transaksi, menyisipkan item transaksi, dan mengurangi kuantitas stok produk).

---

## 2.4 Keamanan Route & Middleware (`middleware.ts`)

Sistem menerapkan validasi sesi tingkat server (*Server-side Edge Execution*) di [`middleware.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/middleware.ts):

```typescript
// Cuplikan Logika Proteksi Middleware
export async function middleware(request: NextRequest) {
  // Inisialisasi server client supabase dengan cookie session
  const { data: { user } } = await supabase.auth.getUser()

  const isHomePage = request.nextUrl.pathname === '/'
  const isAdminPage = request.nextUrl.pathname.startsWith('/admin')

  // Jika belum login dan mencoba mengakses kasir atau admin -> alihkan ke /login
  if (!user && (isHomePage || isAdminPage)) {
    return NextResponse.redirect(new URL('/login', request.url))
  }
  return response
}
```

---

## 2.5 Database Schema & DDL Script (PostgreSQL Supabase)

Berikut adalah skrip lengkap DDL SQL untuk inisialisasi basis data pada Supabase SQL Editor:

```sql
-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. TABEL KATEGORI (categories)
CREATE TABLE categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. TABEL PRODUK (products)
CREATE TABLE products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC NOT NULL CHECK (price >= 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. TABEL TRANSAKSI (transactions)
CREATE TABLE transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  total_price NUMERIC NOT NULL CHECK (total_price >= 0),
  payment_method TEXT NOT NULL CHECK (payment_method IN ('CASH', 'QRIS')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. TABEL ITEM TRANSAKSI (transaction_items)
CREATE TABLE transaction_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  transaction_id UUID REFERENCES transactions(id) ON DELETE CASCADE NOT NULL,
  product_id UUID REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  price_at_time NUMERIC NOT NULL CHECK (price_at_time >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 6. DATA MASTER AWAL (SEED DATA)
INSERT INTO categories (name) VALUES 
('Matcha Latte'),
('Pure Matcha'),
('Matcha Blend'),
('Desserts');
```

---

## 2.6 Source Code Repository & Git Access

Untuk efisiensi dan kemudahan peninjauan kode (*code review*), seluruh *source code* proyek ini dikelola dan disimpan secara terpusat pada repositori GitHub resmi:

* **Platform Repositori:** GitHub
* **URL Repositori Resmi:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha)
* **Live Deployment URL (Vercel):** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Branch Produksi (Production / Live):** `main`
* **Branch Pengembangan (Development):** `master`
* **Alur Kerja Git (Branching & Deployment Strategy):**
  Sistem menerapkan alur kerja profesional (*Git Flow*). Setiap fitur baru dan pembaruan kode dikerjakan di branch `master`. Setelah dinyatakan stabil, dibuatkan **Pull Request (PR)** dari `master` ke branch `main`. Penggabungan (*merge*) ke branch `main` akan secara otomatis memicu proses *Continuous Deployment* (CI/CD) ke server produksi Vercel.
* **Git Clone URL (Production):**
  ```bash
  git clone -b main https://github.com/dentowahyuu/pos-matcha.git
  ```

Dengan menyertakan tautan repositori GitHub di atas, tim penguji/dosen dapat langsung meninjau seluruh riwayat commit (*commit history*), arsitektur komponen, serta menguji (*reproduce*) sistem secara langsung di lingkungan lokal maupun cloud.

---

# BAGIAN 3: DEPLOYMENT FILES & INSTALLATION GUIDE

## 3.1 Panduan Instalasi Lokal (Local Environment Setup)

### 1. Kloning Source Code:
```bash
git clone -b main https://github.com/dentowahyuu/pos-matcha.git
cd pos-matcha
```

### 2. Instalasi Dependensi Node.js:
Pastikan Node.js v20+ atau v22+ LTS telah terpasang.
```bash
npm install
```

### 3. Konfigurasi Environment File:
Salin file konfigurasi atau buat file `.env` di direktori utama:
```bash
cp .env.example .env
```

Isi variabel dengan kredensial Supabase Anda.

### 4. Menjalankan Server Pengembangan:
```bash
npm run dev
```
Akses aplikasi melalui browser: `http://localhost:3000`.

---

## 3.2 Konfigurasi Database & Storage di Supabase

1. Buka [Supabase Dashboard](https://supabase.com/dashboard) dan buat proyek baru.
2. Masuk ke tab **SQL Editor**, salin seluruh skrip DDL SQL pada Bagian 2.5 di atas, lalu klik **Run**.
3. Masuk ke menu **Storage**:
   - Klik **Create Bucket**.
   - Beri nama bucket: `product-images`.
   - Centang opsi **Public Bucket** (agar foto produk dapat diakses oleh browser).
   - Klik **Save Bucket**.
4. Masuk ke menu **Authentication** -> **Users**:
   - Klik **Add User** -> **Create User**.
   - Masukkan email (misal: `admin@pos.com`) dan kata sandi untuk akun administrator pertama kali.

---

## 3.3 Environment Variables Reference

Buat file `.env` pada *root project*:

```env
# URL API Supabase Project
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co

# Kunci Anonim Publik Supabase
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key-here
```

---

## 3.4 Panduan Deployment Produksi (Vercel Platform)

Proyek ini telah dikonfigurasi secara optimal untuk di-deploy ke **Vercel** dengan pipeline otomatis (*Continuous Deployment*):

1. Lakukan *push* kode ke repositori GitHub.
2. Buka [Vercel Dashboard](https://vercel.com/) dan pilih **Add New Project**.
3. Import repositori `pos-matcha`.
4. Pada bagian **Configure Project**:
   - **Framework Preset:** `Next.js`
   - **Production Branch:** `main` *(Semua update dirilis melalui Pull Request dari `master` ke `main`)*
   - **Root Directory:** `./`
   - **Build Command:** `next build`
   - **Output Directory:** `.next`
5. Buka bagian **Environment Variables** dan tambahkan:
   - `NEXT_PUBLIC_SUPABASE_URL` = nilai URL Supabase Anda
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` = nilai ANON KEY Supabase Anda
6. Klik tombol **Deploy**. Vercel akan secara otomatis membangun aplikasi dan menyediakan tautan produksi HTTPS yang aktif (*live production URL*). Setiap kali PR di-merge ke branch `main`, Vercel akan otomatis melakukan rilis versi terbaru (*auto-deployment*).

### URL Produksi Aktif (Live Production System):
* **Domain Utama Vercel:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Status SSL / HTTPS:** Aktif & Valid (Secured by Vercel Edge Network)
* **Ketersediaan (Uptime):** 99.9% Cloud Availability

---

## 3.5 Build & Health Check Scripts

| Perintah NPM | Deskripsi |
| :--- | :--- |
| `npm run dev` | Menjalankan *local dev server* pada port `3000` |
| `npm run build` | Melakukan kompilasi produksi & pengecekan TypeScript (*typecheck*) |
| `npm run start` | Menjalankan *production server* hasil kompilasi lokal |
| `npm run lint` | Melakukan verifikasi sintaks dan aturan kualitas kode ESLint |

---

# BAGIAN 4: VERIFIKASI SISTEM & TEST CASES

## 4.1 Matriks Pengujian Sistem (System Verification Matrix)

Tabel berikut menunjukkan hasil pengujian fungsionalitas sistem (*Black-box Functional Testing*):

| ID Pengujian | Skenario Uji | Aksi yang Dilakukan | Hasil yang Diharapkan | Status |
| :---: | :--- | :--- | :--- | :---: |
| **TC-01** | Proteksi Guest Route | Mengakses `/` atau `/admin` tanpa login | Pengguna otomatis dialihkan ke `/login` oleh Middleware | **PASSED** |
| **TC-02** | Login Pengguna | Memasukkan email & kata sandi valid | Berhasil masuk ke halaman Kasir (`/`) | **PASSED** |
| **TC-03** | Filter Kategori Menu | Mengklik tab kategori (cth: Pure Matcha) | Tampilan katalog hanya menampilkan produk kategori tersebut | **PASSED** |
| **TC-04** | Pencarian Menu | Mengetik kata kunci di kotak pencarian | Produk terfilter secara instan sesuai nama | **PASSED** |
| **TC-05** | Validasi Stok Produk | Mencoba menambah produk melebihi sisa stok | Sistem mengunci penambahan kuantitas di keranjang | **PASSED** |
| **TC-06** | Checkout Transaksi | Memilih metode bayar (QRIS/Tunai) lalu klik Bayar | Transaksi tersimpan, stok database berkurang otomatis | **PASSED** |
| **TC-07** | Pencetakan Struk Kasir | Menekan tombol "Cetak Struk" | Jendela print browser terbuka dengan layout struk siap cetak | **PASSED** |
| **TC-08** | Tambah Produk Baru | Mengisi form admin beserta upload foto | Produk muncul di katalog kasir & foto tersimpan di Storage | **PASSED** |
| **TC-09** | Ubah Detail Produk | Mengedit harga & stok di panel admin | Data terupdate secara real-time di katalog | **PASSED** |
| **TC-10** | Keamanan Hapus Produk | Menghapus produk yang telah memiliki transaksi | Sistem menolak penghapusan untuk melindungi integritas laporan | **PASSED** |
| **TC-11** | Riwayat Transaksi | Membuka `/admin/transactions` | Menampilkan seluruh log penjualan kronologis | **PASSED** |
| **TC-12** | Cetak Ulang Struk | Mengklik "Cetak Struk" di riwayat transaksi | Struk transaksi lampau tercetak dengan data akurat | **PASSED** |
| **TC-13** | Ubah Password Admin | Memasukkan password baru di modal Password | Password akun berhasil diperbarui di Supabase Auth | **PASSED** |
| **TC-14** | Logout Pengguna | Mengklik tombol "KELUAR" di admin | Sesi terhapus dan dialihkan kembali ke `/login` | **PASSED** |

---

> **Catatan Pengumpulan Dokumen:**  
> Sesuai instruksi checklist *"PLEASE SUBMIT ALL DOCUMENTS (ALL IN PDF FILE)"*, dokumen ini dapat langsung diekspor menjadi file **PDF** melalui fitur **Print to PDF** di browser atau menggunakan ekstensi VS Code (*Markdown PDF*) dengan tata letak dokumen formal siap cetak.
