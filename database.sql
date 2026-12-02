-- ============================================================================
-- POS Matcha - Database Schema & Seed Data (PostgreSQL / Supabase)
-- ============================================================================
-- File ini berisi struktur tabel (DDL) dan data awal (Seed Data) untuk
-- aplikasi POS Matcha. Dapat dijalankan langsung melalui Supabase SQL Editor
-- maupun PostgreSQL client standar (pgAdmin / DBeaver / psql).
-- ============================================================================

-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 2. TABEL KATEGORI (categories)
CREATE TABLE IF NOT EXISTS categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. TABEL PRODUK (products)
CREATE TABLE IF NOT EXISTS products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC NOT NULL CHECK (price >= 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. TABEL TRANSAKSI (transactions)
CREATE TABLE IF NOT EXISTS transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  total_price NUMERIC NOT NULL CHECK (total_price >= 0),
  payment_method TEXT NOT NULL CHECK (payment_method IN ('CASH', 'QRIS')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. TABEL ITEM TRANSAKSI (transaction_items)
CREATE TABLE IF NOT EXISTS transaction_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  transaction_id UUID REFERENCES transactions(id) ON DELETE CASCADE NOT NULL,
  product_id UUID REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  price_at_time NUMERIC NOT NULL CHECK (price_at_time >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 6. INDEXES (Optimasi Query)
CREATE INDEX IF NOT EXISTS idx_products_category_id ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_transaction_items_transaction_id ON transaction_items(transaction_id);
CREATE INDEX IF NOT EXISTS idx_transaction_items_product_id ON transaction_items(product_id);
CREATE INDEX IF NOT EXISTS idx_transactions_created_at ON transactions(created_at DESC);

-- 7. DATA MASTER AWAL (SEED DATA)
INSERT INTO categories (name) VALUES
  ('Matcha Latte'),
  ('Pure Matcha'),
  ('Matcha Blend'),
  ('Desserts');

-- ============================================================================
-- CATATAN KONFIGURASI SUPABASE STORAGE (OPSIONAL - JIKA MENGGUNAKAN SUPABASE)
-- ============================================================================
-- Aplikasi menggunakan bucket bernama 'product-images' dengan akses Public.
-- Jika dijalankan di Supabase SQL Editor, Anda dapat menghapus tanda komentar
-- di bawah ini untuk membuat bucket secara otomatis:
--
-- INSERT INTO storage.buckets (id, name, public)
-- VALUES ('product-images', 'product-images', true)
-- ON CONFLICT (id) DO NOTHING;
-- ============================================================================
