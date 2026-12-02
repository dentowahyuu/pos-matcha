-- ============================================================================
-- POS Matcha - Database Schema & Seed Data (PostgreSQL / Supabase)
-- ============================================================================
-- This file contains the relational schema (DDL), indexes, and initial seed
-- data for the POS Matcha application. It can be executed directly in the
-- Supabase SQL Editor or any standard PostgreSQL client (pgAdmin/DBeaver/psql).
-- ============================================================================

-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 2. CATEGORIES TABLE (categories)
CREATE TABLE IF NOT EXISTS categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. PRODUCTS TABLE (products)
CREATE TABLE IF NOT EXISTS products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC NOT NULL CHECK (price >= 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. TRANSACTIONS TABLE (transactions)
CREATE TABLE IF NOT EXISTS transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  total_price NUMERIC NOT NULL CHECK (total_price >= 0),
  payment_method TEXT NOT NULL CHECK (payment_method IN ('CASH', 'QRIS')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. TRANSACTION ITEMS TABLE (transaction_items)
CREATE TABLE IF NOT EXISTS transaction_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  transaction_id UUID REFERENCES transactions(id) ON DELETE CASCADE NOT NULL,
  product_id UUID REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  price_at_time NUMERIC NOT NULL CHECK (price_at_time >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 6. INDEXES (Query Optimization)
CREATE INDEX IF NOT EXISTS idx_products_category_id ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_transaction_items_transaction_id ON transaction_items(transaction_id);
CREATE INDEX IF NOT EXISTS idx_transaction_items_product_id ON transaction_items(product_id);
CREATE INDEX IF NOT EXISTS idx_transactions_created_at ON transactions(created_at DESC);

-- 7. INITIAL SEED DATA
INSERT INTO categories (name) VALUES
  ('Matcha Latte'),
  ('Pure Matcha'),
  ('Matcha Blend'),
  ('Desserts');

-- ============================================================================
-- SUPABASE STORAGE CONFIGURATION NOTE (OPTIONAL - IF USING SUPABASE)
-- ============================================================================
-- The application uses a public bucket named 'product-images' to store
-- uploaded menu photos. If running in Supabase SQL Editor, you may uncomment
-- the statement below to create the bucket automatically:
--
-- INSERT INTO storage.buckets (id, name, public)
-- VALUES ('product-images', 'product-images', true)
-- ON CONFLICT (id) DO NOTHING;
-- ============================================================================
