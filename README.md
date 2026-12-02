# 🍃 POS Matcha - Point of Sale Application

Aplikasi kasir modern berbasis web yang dirancang khusus untuk mengelola penjualan kedai minuman matcha premium. Aplikasi ini memadukan estetika desain yang tenang dan minimalis (*Japanese organic matcha theme*) dengan fungsionalitas kasir yang cepat, aman, dan efisien.

* **🌐 Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **📦 GitHub Repository:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha) (Branch: `main`)

---

## 🛠️ Tech Stack (Teknologi yang Digunakan)

Proyek ini dibangun di atas fondasi teknologi modern untuk memastikan performa maksimal, skalabilitas, dan kemudahan pemeliharaan:

### 1. Frontend & Logic
*   **Next.js 16.1.1 (App Router):** Framework React untuk perutean (*routing*) yang cepat, optimasi aset, dan struktur proyek yang rapi.
*   **React 19.2.3 & TypeScript:** Memastikan penulisan kode yang aman (*type-safe*) dengan performa rendering mutakhir menggunakan *Custom Hooks* (`usePos`).
*   **Phosphor Icons (`@phosphor-icons/react`):** Library ikon bergaya minimalis dan modern yang serasi dengan desain keseluruhan aplikasi.

### 2. Backend & Database (Supabase)
*   **PostgreSQL (Supabase DB):** Database relasional untuk menyimpan data produk, kategori, transaksi, dan riwayat item transaksi secara konsisten.
*   **Supabase Auth:** Autentikasi pengguna secara aman untuk mengunci halaman kasir dan dasbor admin dari akses yang tidak terorisasi.
*   **Supabase Storage:** Penyimpanan objek (*bucket* `product-images`) untuk menyimpan gambar produk yang diunggah oleh admin.
*   **Supabase SSR (`@supabase/ssr`):** Mengelola sesi autentikasi secara hibrida antara *server-side* dan *client-side*.

### 3. Styling & Aesthetics
*   **TailwindCSS v4:** Menggunakan arsitektur CSS terbaru dengan performa kompilasi instan dan kustomisasi variabel tema langsung di dalam file `globals.css` menggunakan aturan `@theme`.
*   **Custom Matcha Palette:** Menggunakan palet warna organik khas matcha (mulai dari hijau daun muda `matcha-50` hingga hijau pekat `matcha-900`) dipadukan dengan latar belakang kertas hangat (*warm off-white / stone background*) untuk kenyamanan visual jangka panjang bagi kasir.

---

## 🔄 App Flow (Alur Aplikasi)

Aplikasi memiliki dua alur kerja utama berdasarkan otorisasi pengguna yang dikontrol melalui **Next.js Middleware (`middleware.ts`)**.

```mermaid
graph TD
    A[Pengunjung Web] --> B{Punya Sesi Aktif?}
    B -- Tidak --> C[Halaman Login /login]
    C -->|Input Email & Password| D[Supabase Auth]
    D -->|Sukses| E[Halaman Kasir /]
    B -- Ya --> E
    
    E --> F[Pilih Kategori / Cari Produk]
    F --> G[Tambah ke Keranjang]
    G --> H[Pilih Metode Pembayaran: Tunai / QRIS]
    H --> I[Bayar Sekarang]
    I -->|Kurangi Stok & Catat Transaksi| J[Tampilkan Modal Sukses]
    J --> K[Cetak Struk Pembayaran]
    
    E -->|Navigasi| L[Dasbor Admin /admin]
    L --> M[Kelola Produk: Tambah/Ubah/Hapus]
    L --> N[Riwayat Transaksi /admin/transactions]
    L --> O[Ganti Password Admin]
    L --> P[Keluar / Logout]
```

### 1. Alur Autentikasi & Proteksi
1. Pengguna mengakses halaman kasir (`/`) atau admin (`/admin`).
2. Middleware memeriksa status login menggunakan `supabase.auth.getUser()`.
3. Jika sesi tidak ditemukan, pengguna langsung diarahkan (*redirect*) ke `/login`.
4. Setelah masuk dengan email dan kata sandi yang valid, token sesi disimpan di dalam *cookie* dan pengguna diarahkan ke halaman kasir utama.

### 2. Alur Kasir (`/`)
1. **Daftar Menu:** Menampilkan seluruh produk aktif. Kasir dapat memfilter produk berdasarkan kategori (Semua, Matcha Latte, Pure Matcha, dll.) dan mencari nama produk melalui kolom pencarian dinamis.
2. **Keranjang Belanja:** 
    *   Klik produk untuk menambahkannya ke keranjang.
    *   Sistem memvalidasi batas stok produk secara real-time.
    *   Kasir dapat menambah/mengurangi jumlah produk atau menghapus produk dari daftar belanja.
3. **Pembayaran & Pengurangan Stok:**
    *   Kasir memilih metode pembayaran: **CASH (Tunai)** atau **QRIS**.
    *   Ketika tombol *Bayar Sekarang* ditekan, transaksi dicatat ke database Supabase, dan stok produk secara otomatis dikurangi.
    *   Keranjang dikosongkan dan modal sukses muncul dengan opsi mencetak struk secara fisik atau menyimpannya dalam format PDF.

### 3. Alur Panel Admin (`/admin`)
1. **CRUD Produk:** Admin dapat menambah menu produk baru (termasuk mengunggah gambar produk), memperbarui detail produk, serta menghapusnya.
    > [!IMPORTANT]
    > **Keamanan Integritas Data:** Produk yang sudah memiliki riwayat transaksi di dalam database tidak dapat dihapus untuk mencegah kerusakan data pada laporan keuangan historis.
2. **Riwayat Penjualan (`/admin/transactions`):** Halaman khusus untuk memantau semua transaksi masuk lengkap dengan waktu transaksi, metode pembayaran, detail produk yang dibeli, dan tombol untuk mencetak ulang struk lama.
3. **Manajemen Password:** Admin dapat memperbarui kata sandi akun mereka kapan saja melalui modal aman yang terhubung langsung ke layanan pembaruan pengguna Supabase.

---

## 🗄️ Database Schema & Storage (Struktur Database)

Database PostgreSQL di-host di Supabase dengan skema relasional berikut:

### 1. Tabel `categories`
Menyimpan kategori menu minuman/makanan.
*   `id` (UUID, Primary Key, Default: `gen_random_uuid()`)
*   `name` (Text, Not Null) - *Contoh: "Matcha Latte", "Desserts"*
*   `created_at` (Timestamp with timezone, Default: `now()`)

### 2. Tabel `products`
Menyimpan detail informasi produk menu.
*   `id` (UUID, Primary Key, Default: `gen_random_uuid()`)
*   `name` (Text, Not Null)
*   `price` (Numeric, Not Null)
*   `stock` (Integer, Not Null, Default: `0`)
*   `category_id` (UUID, Foreign Key ke `categories.id` dengan relasi `ON DELETE SET NULL`)
*   `image_url` (Text, Nullable) - *Menyimpan tautan publik gambar produk dari Supabase Storage*
*   `created_at` (Timestamp with timezone, Default: `now()`)

### 3. Tabel `transactions`
Menyimpan rangkuman transaksi penjualan kasir.
*   `id` (UUID, Primary Key, Default: `gen_random_uuid()`)
*   `total_price` (Numeric, Not Null)
*   `payment_method` (Text, Not Null) - *Nilai: 'CASH' atau 'QRIS'*
*   `created_at` (Timestamp with timezone, Default: `now()`)

### 4. Tabel `transaction_items`
Menyimpan rincian item produk yang terjual dalam suatu transaksi (Tabel Relasi *Many-to-Many* antara `transactions` dan `products`).
*   `id` (UUID, Primary Key, Default: `gen_random_uuid()`)
*   `transaction_id` (UUID, Foreign Key ke `transactions.id` dengan relasi `ON DELETE CASCADE`)
*   `product_id` (UUID, Foreign Key ke `products.id` dengan relasi `ON DELETE SET NULL`)
*   `quantity` (Integer, Not Null)
*   `price_at_time` (Numeric, Not Null) - *Menyimpan harga produk saat transaksi dilakukan demi keandalan laporan keuangan di masa depan*
*   `created_at` (Timestamp with timezone, Default: `now()`)

### 5. Supabase Storage Bucket
*   **Bucket Name:** `product-images`
*   **Access Control:** Publik untuk pembacaan (*Public Read Access*), terproteksi untuk operasi tulis (*Write Access*) hanya bagi admin yang terautentikasi.

---

## 🛠️ Panduan Setup & Menjalankan Proyek

Ikuti langkah-langkah berikut untuk menjalankan proyek POS Matcha di komputer lokal Anda:

### 1. Prasyarat (Prerequisites)
Pastikan Anda sudah menginstal:
*   [Node.js](https://nodejs.org/) (Rekomendasi versi LTS terbaru)
*   Akun [Supabase](https://supabase.com/) untuk hosting database.

### 2. Kloning Proyek & Instal Dependensi
```bash
# Kloning repositori branch produksi (main)
git clone -b main https://github.com/dentowahyuu/pos-matcha.git

# Pindah ke direktori proyek
cd pos-matcha

# Instal seluruh paket dependensi
npm install
```

### 3. Konfigurasi Environment Variables
Salin file `.env.example` menjadi `.env` (atau `.env.local`) di root direktori proyek, lalu masukkan URL API dan Kunci Anonim dari Dashboard Supabase Anda:
```bash
cp .env.example .env
```
```env
NEXT_PUBLIC_SUPABASE_URL=https://<project-id>.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=<your-supabase-anon-key>
```

### 4. Setup Database di Supabase SQL Editor
Buka dashboard project Supabase Anda, masuk ke menu **SQL Editor**, lalu jalankan isi file [`database.sql`](./database.sql) (atau salin kueri di bawah ini) untuk membuat tabel-tabel yang diperlukan:

```sql
-- Buat Tabel Kategori
CREATE TABLE categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Buat Tabel Produk
CREATE TABLE products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC NOT NULL,
  stock INTEGER NOT NULL DEFAULT 0,
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Buat Tabel Transaksi
CREATE TABLE transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  total_price NUMERIC NOT NULL,
  payment_method TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Buat Tabel Detail Item Transaksi
CREATE TABLE transaction_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  transaction_id UUID REFERENCES transactions(id) ON DELETE CASCADE NOT NULL,
  product_id UUID REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL,
  price_at_time NUMERIC NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Masukkan Data Kategori Awal (Opsional)
INSERT INTO categories (name) VALUES 
('Matcha Latte'),
('Pure Matcha'),
('Matcha Blend'),
('Desserts');
```

> [!NOTE]
> Jangan lupa untuk membuat Storage Bucket baru bernama `product-images` di menu **Storage** Supabase dan ubah hak aksesnya menjadi **Public** agar gambar produk dapat dimuat di frontend.

### 5. Jalankan Development Server
```bash
npm run dev
```
Buka browser Anda dan akses halaman [http://localhost:3000](http://localhost:3000).

---

## 📁 Struktur Direktori Proyek

```text
pos-matcha/
├── app/
│   ├── (components)/       # Komponen global kasir (Cart, ProductList, dll.)
│   ├── admin/
│   │   ├── (components)/   # Komponen khusus admin (ProductForm, ProductTable, dll.)
│   │   ├── transactions/   # Sub-page Riwayat Transaksi (/admin/transactions)
│   │   └── page.tsx        # Dashboard Admin utama (/admin)
│   ├── login/
│   │   └── page.tsx        # Halaman Login Admin (/login)
│   ├── favicon.ico
│   ├── globals.css         # Styling global & Kustomisasi Tema Tailwind v4
│   └── layout.tsx          # Root Layout aplikasi
├── hooks/
│   └── usePos.ts           # React Custom Hook untuk manajemen state POS & transaksi
├── lib/
│   └── supabaseClient.ts   # Inisialisasi Klien Supabase
├── types/
│   └── index.d.ts          # Type definition / Deklarasi tipe TypeScript
├── .env                    # Konfigurasi variabel lingkungan (diabaikan oleh git)
├── .env.example            # Template konfigurasi environment variables
├── database.sql            # Skema database PostgreSQL / Supabase & seed data
├── SYSTEM_DELIVERABLES.md  # Dokumentasi lengkap System Deliverables (User Manual, Arsitektur, Deployment)
├── middleware.ts           # Next.js Middleware untuk proteksi hak akses rute
├── next.config.ts          # Konfigurasi Next.js
├── tsconfig.json           # Konfigurasi TypeScript
└── package.json            # Daftar pustaka dependensi & skrip eksekusi
```
