# 📋 SYSTEM DELIVERABLES
## POS Matcha (Point of Sale Application)
**Course / Document Identifier:** CPP401 — Final Project System Deliverables  
**Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)  
**GitHub Repository:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha) (`branch: main`)  
**System Status:** Fully Operational, Live Deployed & Production-Ready  
**Date:** December 2026  

---

## 📑 TABLE OF CONTENTS

1. [Executive Summary & System Overview](#1-executive-summary--system-overview)
2. [PART 1: USER MANUAL](#part-1-user-manual)
   - [1.1 System Requirements & Access URLs](#11-system-requirements--access-urls)
   - [1.2 Authentication Module (Login & Logout)](#12-authentication-module-login--logout)
   - [1.3 Cashier Module (Point of Sale Workspace)](#13-cashier-module-point-of-sale-workspace)
   - [1.4 Checkout & Receipt Printing Module](#14-checkout--receipt-printing-module)
   - [1.5 Admin Product Management Module (CRUD)](#15-admin-product-management-module-crud)
   - [1.6 Transaction History & Receipt Reprint Module](#16-transaction-history--receipt-reprint-module)
   - [1.7 Security Module: Change Admin Password](#17-security-module-change-admin-password)
3. [PART 2: SOURCE CODE & ARCHITECTURE SPECIFICATION](#part-2-source-code--architecture-specification)
   - [2.1 Tech Stack Specification](#21-tech-stack-specification)
   - [2.2 Project Directory Structure](#22-project-directory-structure)
   - [2.3 Core Logic & State Management (`usePos`)](#23-core-logic--state-management-usepos)
   - [2.4 Route Protection & Middleware (`middleware.ts`)](#24-route-protection--middleware-middlewarets)
   - [2.5 Database Schema & DDL Script (PostgreSQL / Supabase)](#25-database-schema--ddl-script-postgresql--supabase)
   - [2.6 Source Code Repository & Git Access](#26-source-code-repository--git-access)
4. [PART 3: DEPLOYMENT FILES & INSTALLATION GUIDE](#part-3-deployment-files--installation-guide)
   - [3.1 Local Environment Setup](#31-local-environment-setup)
   - [3.2 Database & Storage Configuration in Supabase](#32-database--storage-configuration-in-supabase)
   - [3.3 Environment Variables Reference](#33-environment-variables-reference)
   - [3.4 Production Deployment Guide (Vercel Platform)](#34-production-deployment-guide-vercel-platform)
   - [3.5 Build & Health Check Scripts](#35-build--health-check-scripts)
5. [PART 4: SYSTEM VERIFICATION & TEST CASES](#part-4-system-verification--test-cases)
   - [4.1 System Verification Matrix](#41-system-verification-matrix)

---

# 1. Executive Summary & System Overview

**POS Matcha** is a cloud-based web Point of Sale (POS) application built to streamline sales and inventory operations for a specialty matcha beverage store.

### Key System Highlights:
* **Target Users:** Cashiers/Baristas (order entry, cart adjustments, checkout, and receipt printing) and Administrators/Store Owners (menu CRUD, inventory stock updates, sales history tracking, and password management).
* **Architecture:** Modern full-stack web architecture powered by **Next.js (App Router)** and **Supabase Backend-as-a-Service** (PostgreSQL, Authentication, and Object Storage).
* **Security:** Server-side session verification using Next.js SSR Middleware (`@supabase/ssr`) that protects all cashier and admin routes.
* **UI/UX Design:** Built around a calm *Japanese organic matcha* palette with responsive desktop and mobile drawer layouts.

---

# PART 1: USER MANUAL

## 1.1 System Requirements & Access URLs

### System Access URLs:
* **Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Default Login Route:** [https://pos-matcha.vercel.app/login](https://pos-matcha.vercel.app/login)
* **Local Development URL:** `http://localhost:3000/`

### Hardware & Software Requirements:
| Component | Minimum Requirement | Recommended |
| :--- | :--- | :--- |
| **Device** | PC / Laptop / Tablet / Smartphone | Tablet or Laptop (1080p display) |
| **Web Browser** | Google Chrome 100+, Microsoft Edge 100+, Safari 15+ | Latest Google Chrome / Chromium |
| **Internet Connection** | Stable 1 Mbps connection (Cloud POS) | 5 Mbps+ Wi-Fi / LAN |
| **Receipt Printer** | Standard printer / Thermal POS Printer (58mm / 80mm) | ESC/POS Thermal Receipt Printer |

---

## 1.2 Authentication Module (Login & Logout)

The application enforces centralized authentication. Neither the cashier workspace (`/`) nor the admin dashboard (`/admin`) can be accessed without an active authenticated session.

*(Note: Because the live interface is localized in Indonesian for store operations, actual button labels appear in Indonesian as noted below.)*

```
+-----------------------------------------------------------+
|                         LOGIN PAGE                        |
|                                                           |
|       [ Leaf Icon ] Matcha POS                            |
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

### How to Sign In:
1. Open the browser and navigate to the application URL (`https://pos-matcha.vercel.app/` or `http://localhost:3000`).
2. Unauthenticated visitors are automatically redirected to `/login`.
3. Enter your registered **Email** (*Alamat Email*) and **Password** (*Kata Sandi*).
4. Click **MASUK SEKARANG** (*Sign In Now*).
5. Upon successful authentication, the user is redirected to the main **Cashier Workspace (`/`)**. Invalid credentials display an inline error alert.

### How to Sign Out:
1. Navigate to **Panel Admin** from the top-right header button on the cashier page.
2. Click the red **KELUAR** (*Sign Out*) button in the admin header.
3. The session cookie is cleared and the user is redirected back to `/login`.

---

## 1.3 Cashier Module (Point of Sale Workspace)

The main cashier page (`/`) provides a split layout featuring the **Product Catalog** on the left and the **Shopping Cart** (*Daftar Belanja*) on the right (accessible via a floating cart button and slide-over drawer on mobile devices).

```
+--------------------------------------------------------------------------+
| [Leaf] Matcha POS | Premium Beverages            [ Panel Admin (Gear) ] |
+--------------------------------------------------------------------------+
| [Semua Menu] [Matcha Latte] [Pure Matcha] ...   | Search: [ matcha...  ] |
+-------------------------------------------------+------------------------+
| +-------------------+   +-------------------+   | DAFTAR BELANJA (CART)  |
| | [Matcha Image]    |   | [Latte Image]     |   | ---------------------- |
| | Uji Matcha        |   | Matcha Latte Cold |   | Uji Matcha   x2        |
| | Rp 25.000 (Stok:8)|   | Rp 30.000 (Stok:5)|   | Rp 50.000  [-] 2 [+] X |
| +-------------------+   +-------------------+   |                        |
| +-------------------+   +-------------------+   | PAYMENT METHOD:        |
| | Ceremonial Grade  |   | Matcha Dessert    |   | [ TUNAI ]   [ QRIS ]   |
| | Rp 45.000 (Stok:2)|   | Rp 35.000 (HABIS) |   | ---------------------- |
| +-------------------+   +-------------------+   | TOTAL: Rp 50.000       |
|                                                 | [  BAYAR SEKARANG   ]  |
+-------------------------------------------------+------------------------+
```

### Cashier Operating Steps:
1. **Filter by Category:** Click any category pill at the top (e.g., **Semua Menu** / *All Menu*, *Matcha Latte*, *Pure Matcha*).
2. **Search Products:** Type a product name into the search input (*Cari produk matcha...*) to filter the grid instantaneously.
3. **Add Products to Cart:**
   - Click any available product card to add 1 unit to the cart.
   - Product cards with `0` stock display an out-of-stock overlay (**HABIS**) and are disabled.
   - Cards that reach maximum available stock display a **Maks di Keranjang** (*Max in Cart*) badge to prevent overselling.
4. **Adjust Order Quantities:**
   - Click `+` to increment quantity (capped at current stock).
   - Click `-` to decrement quantity (reducing below `1` removes the item from the cart).
   - Click the `Trash` icon to remove an item immediately.

---

## 1.4 Checkout & Receipt Printing Module

### Checkout Steps:
1. Verify all items and quantities in the cart sidebar.
2. Select a payment method under **Metode Pembayaran**:
   - **TUNAI (`CASH`):** Cash payment.
   - **QRIS (`QRIS`):** Digital QRIS payment.
3. Review the calculated **TOTAL** amount.
4. Click **BAYAR SEKARANG** (*Pay Now*).
5. The system executes the checkout transaction:
   - Inserts a new record into `transactions`.
   - Inserts each item into `transaction_items` (storing `price_at_time`).
   - Updates `products` to deduct sold quantities from `stock`.
   - Clears the cart and displays the **Pembayaran Sukses** (*Payment Successful*) receipt modal.

### Receipt Printing Steps:
1. Inside the **Pembayaran Sukses** modal, click **Cetak Struk** (*Print Receipt*).
2. A new print-formatted window opens automatically with a thermal-friendly receipt layout (58mm/80mm compatible), triggering the browser print dialog.
3. Select a physical receipt printer or choose **Save as PDF**.
4. Click **Tutup** (*Close*) to dismiss the modal and start the next order.

---

## 1.5 Admin Product Management Module (CRUD)

Access via `/admin` or by clicking **Panel Admin** in the cashier header.

```
+--------------------------------------------------------------------------+
| [Leaf] Panel Pengelola | Admin: admin@pos.com                            |
| [ RIWAYAT ]  [ APLIKASI KASIR ]  [ PASSWORD ]  [ KELUAR ]               |
+------------------------------------+-------------------------------------+
| ADD / EDIT MENU FORM               | PRODUCT MENU LIST                   |
| ---------------------------------- | ----------------------------------- |
| Name       : [ Matcha Float      ] | [Img] Matcha Latte                  |
| Price (Rp) : [ 32000             ] | Price: Rp 28.000 | Stock: 15 pcs    |
| Stock      : [ 20                ] | [ Ubah ]  [ Hapus ]                 |
| Category   : [ Matcha Blend    v ] | ----------------------------------- |
| Image      : [ Choose File...    ] | [Img] Matcha Roll Cake              |
|                                    | Price: Rp 35.000 | Stock: 7 pcs     |
| [ TAMBAH PRODUK / SIMPAN PERUBAHAN]| [ Ubah ]  [ Hapus ]                 |
+------------------------------------+-------------------------------------+
```

### 1. Create a New Product:
1. Enter **Nama Produk** (*Product Name*).
2. Enter **Harga (Rp)** (*Price*) and initial **Stok** (*Stock*).
3. Select a **Kategori** (*Category*) from the dropdown.
4. *(Optional)* Choose an image file under **Gambar Produk (Opsional)**.
5. Click **TAMBAH PRODUK** (*Add Product*). If an image is selected, it is uploaded to the `product-images` bucket in Supabase Storage and its public URL is saved with the product record.

### 2. Update an Existing Product:
1. Click **Ubah** (*Edit*) next to the desired product in the table.
2. The left-hand form switches to edit mode (**Ubah Menu**) and pre-fills the product's current values.
3. Modify any fields or upload a replacement image (leave the file input empty to keep the current image).
4. Click **SIMPAN PERUBAHAN** (*Save Changes*), or click **Batal Edit** (*Cancel Edit*) to abort.

### 3. Delete a Product:
1. Click **Hapus** (*Delete*) on the target product row and confirm the browser prompt.
2. **Referential Integrity Protection:** Before deleting, the system checks `transaction_items`. If the product has been sold in any past transaction, deletion is blocked with an alert:
   > *"Gagal hapus: Produk ini sudah memiliki riwayat transaksi. Menghapusnya akan merusak data laporan."*
   This ensures historical sales reports remain accurate.

---

## 1.6 Transaction History & Receipt Reprint Module

Access via **Panel Admin** → **RIWAYAT** (`/admin/transactions`).

```
+--------------------------------------------------------------------------+
| [Clock] Riwayat Transaksi | Sales Report          [ <- KEMBALI KE ADMIN ]|
+--------------------------------------------------------------------------+
| ID / TIMESTAMP    | ITEM DETAILS                   | TOTAL & ACTION      |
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

### Key Features:
1. **Chronological Sales Log:** Lists all transactions ordered newest-first (`created_at DESC`).
2. **Complete Order Breakdown:** Displays the shortened transaction ID (`#xxxxxxxx`), localized timestamp, payment method badge (`CASH` or `QRIS`), itemized menu names, quantities, line subtotals (using historical `price_at_time`), and grand total.
3. **Receipt Reprint:** Click **Cetak Struk** (*Print Receipt*) on any row to open the formatted receipt print window for that historical transaction.

---

## 1.7 Security Module: Change Admin Password

Access via **Panel Admin** → **PASSWORD** button (`Key` icon).

1. Click **PASSWORD** in the admin header bar.
2. Enter **Password Baru** (*New Password*, minimum 6 characters) and **Konfirmasi Password Baru** (*Confirm New Password*).
3. Click **SIMPAN PASSWORD** (*Save Password*).
4. The app validates password confirmation and minimum length, then updates the active user's credentials directly via `supabase.auth.updateUser({ password: newPassword })`.

---

# PART 2: SOURCE CODE & ARCHITECTURE SPECIFICATION

## 2.1 Tech Stack Specification

| Layer | Technology | Version | Role in System |
| :--- | :--- | :--- | :--- |
| **Framework** | Next.js (App Router) | 16.1.1 | Full-stack React framework, file-based routing, & production bundling |
| **UI Library** | React | 19.2.3 | Declarative component-based user interface |
| **Language** | TypeScript | 5.x | Static type checking for reliability and maintainability |
| **Styling** | Tailwind CSS | 4.x | Utility-first styling with custom `@theme` tokens in `globals.css` |
| **Icons** | @phosphor-icons/react | 2.1.10 | Consistent minimalist icon library |
| **Backend & Auth** | Supabase SSR & JS | 2.89.0 / 0.8.0 | Backend-as-a-Service (PostgreSQL, Auth, & Storage) |
| **Fonts** | Geist Sans & Mono | Built-in (`next/font`) | Optimized typography |

---

## 2.2 Project Directory Structure

```text
pos-matcha/
├── app/
│   ├── (components)/              # Cashier UI components
│   │   ├── Cart.tsx               # Shopping cart sidebar, payment selector, & receipt modal
│   │   ├── ProductCard.tsx        # Individual product card with stock indicators
│   │   └── ProductList.tsx        # Responsive grid wrapper for product cards
│   ├── admin/                     # Admin Dashboard route (/admin)
│   │   ├── (components)/          # Admin-specific UI components
│   │   │   ├── PrintReceiptButton.tsx # Historical receipt reprint trigger
│   │   │   ├── ProductForm.tsx    # Create/Edit product form with image upload
│   │   │   └── ProductTable.tsx   # Product inventory table with Edit/Delete actions
│   │   ├── transactions/          # Transaction History route (/admin/transactions)
│   │   │   └── page.tsx           # Chronological sales history view
│   │   └── page.tsx               # Admin Dashboard main page
│   ├── login/                     # Authentication route (/login)
│   │   └── page.tsx               # Split-panel login page with matcha hero artwork
│   ├── globals.css                # Global styles & Tailwind v4 custom matcha theme
│   ├── layout.tsx                 # Root HTML layout & metadata
│   └── page.tsx                   # Main Cashier POS workspace (/)
├── hooks/
│   └── usePos.ts                  # Custom React hook for POS state & Supabase operations
├── lib/
│   └── supabaseClient.ts          # Supabase browser client instance
├── public/                        # Static public assets
│   └── matcha-hero.png            # Hero image rendered on the login page
├── types/
│   └── index.d.ts                 # TypeScript interfaces (Category, Product, CartItem, Transaction)
├── .env                           # Local environment variables (gitignored)
├── .env.example                   # Safe template for environment variables
├── database.sql                   # PostgreSQL / Supabase DDL schema & seed data
├── middleware.ts                  # Next.js Edge Middleware for route protection
├── next.config.ts                 # Next.js configuration
├── package.json                   # Dependencies and NPM scripts
└── tsconfig.json                  # TypeScript compiler configuration
```

---

## 2.3 Core Logic & State Management (`usePos`)

All cashier state, product CRUD operations, and checkout transactions are centralized inside [`hooks/usePos.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/hooks/usePos.ts):

* `fetchProducts()` & `fetchCategories()`: Fetches sorted products and categories from Supabase PostgreSQL.
* `addProduct()` & `updateProduct()`: Uploads optional product images to the `product-images` storage bucket, retrieves public URLs, and inserts/updates records in `products`.
* `deleteProduct()`: Queries `transaction_items` count before deletion to prevent deleting products referenced by historical transactions.
* `addToCart()` & `updateQuantity()`: Enforces stock boundaries so cart quantities cannot exceed available product inventory.
* `handleCheckout()`: Creates a new row in `transactions`, inserts line items into `transaction_items`, deducts product `stock`, resets the cart, and returns the created transaction for receipt rendering.

---

## 2.4 Route Protection & Middleware (`middleware.ts`)

Server-side session verification is handled in [`middleware.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/middleware.ts):

```typescript
// Route protection logic in middleware.ts
export async function middleware(request: NextRequest) {
  const { data: { user } } = await supabase.auth.getUser()

  const isHomePage = request.nextUrl.pathname === '/'
  const isAdminPage = request.nextUrl.pathname.startsWith('/admin')

  // Redirect unauthenticated requests to /login
  if (!user && (isHomePage || isAdminPage)) {
    return NextResponse.redirect(new URL('/login', request.url))
  }
  return response
}
```

---

## 2.5 Database Schema & DDL Script (PostgreSQL / Supabase)

The complete SQL initialization script is also provided as [`database.sql`](https://github.com/dentowahyuu/pos-matcha/blob/main/database.sql) in the repository root:

```sql
-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 2. CATEGORIES TABLE
CREATE TABLE IF NOT EXISTS categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. PRODUCTS TABLE
CREATE TABLE IF NOT EXISTS products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC NOT NULL CHECK (price >= 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  image_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. TRANSACTIONS TABLE
CREATE TABLE IF NOT EXISTS transactions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  total_price NUMERIC NOT NULL CHECK (total_price >= 0),
  payment_method TEXT NOT NULL CHECK (payment_method IN ('CASH', 'QRIS')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. TRANSACTION ITEMS TABLE
CREATE TABLE IF NOT EXISTS transaction_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  transaction_id UUID REFERENCES transactions(id) ON DELETE CASCADE NOT NULL,
  product_id UUID REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  price_at_time NUMERIC NOT NULL CHECK (price_at_time >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 6. INDEXES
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
```

---

## 2.6 Source Code Repository & Git Access

All source code, database scripts, and documentation are hosted publicly on GitHub for review and reproducibility:

* **Repository Platform:** GitHub
* **Repository URL:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha)
* **Live Deployment URL (Vercel):** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Production Branch:** `main`
* **Development Branch:** `master`
* **Branching & CI/CD Workflow:**
  Features and updates are developed on `master` and merged into `main` via Pull Requests (PR). Every merge into `main` automatically triggers Continuous Deployment on Vercel.
* **Git Clone Command (Production):**
  ```bash
  git clone -b main https://github.com/dentowahyuu/pos-matcha.git
  ```

---

# PART 3: DEPLOYMENT FILES & INSTALLATION GUIDE

## 3.1 Local Environment Setup

### 1. Clone the Source Code:
```bash
git clone -b main https://github.com/dentowahyuu/pos-matcha.git
cd pos-matcha
```

### 2. Install Node.js Dependencies:
Ensure Node.js v20+ or v22+ LTS is installed:
```bash
npm install
```

### 3. Configure Environment Variables:
Copy the template file to `.env`:
```bash
cp .env.example .env
```
Populate the variables with your Supabase project credentials.

### 4. Start the Development Server:
```bash
npm run dev
```
Access the application at `http://localhost:3000`.

---

## 3.2 Database & Storage Configuration in Supabase

1. Sign in to [Supabase Dashboard](https://supabase.com/dashboard) and create a new project.
2. Open **SQL Editor**, paste the contents of `database.sql` (or Section 2.5 above), and click **Run**.
3. Open **Storage**:
   - Click **New bucket**.
   - Name the bucket `product-images`.
   - Enable **Public bucket** so product images load in the web client.
   - Save the bucket.
4. Open **Authentication** → **Users**:
   - Click **Add user** → **Create new user**.
   - Enter an email (e.g., `admin@pos.com`) and password for the initial admin/cashier account.

---

## 3.3 Environment Variables Reference

Configure `.env` in the project root (see `.env.example`):

```env
# Supabase Project API URL
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co

# Supabase Public Anon Key
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key-here
```

---

## 3.4 Production Deployment Guide (Vercel Platform)

The project is deployed on **Vercel** with automatic Git integration:

1. Push updates to GitHub (`master` → PR → `main`).
2. In [Vercel Dashboard](https://vercel.com/), click **Add New Project** and import `pos-matcha`.
3. Configure build settings:
   - **Framework Preset:** `Next.js`
   - **Production Branch:** `main`
   - **Root Directory:** `./`
   - **Build Command:** `next build`
   - **Output Directory:** `.next`
4. Add **Environment Variables**:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
5. Click **Deploy**. Any subsequent Pull Request merged into `main` automatically deploys the updated release.

### Live Production Environment:
* **Primary Vercel Domain:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **SSL / HTTPS:** Enabled (Vercel Edge Network)

---

## 3.5 Build & Health Check Scripts

| NPM Script | Description |
| :--- | :--- |
| `npm run dev` | Starts the local Next.js development server on port `3000` |
| `npm run build` | Builds the production bundle and runs TypeScript type checking |
| `npm run start` | Serves the compiled production build locally |
| `npm run lint` | Runs ESLint code quality and syntax checks |

---

# PART 4: SYSTEM VERIFICATION & TEST CASES

## 4.1 System Verification Matrix

The following functional test cases verify end-to-end system behavior:

| Test ID | Test Scenario | Action Performed | Expected Result | Status |
| :---: | :--- | :--- | :--- | :---: |
| **TC-01** | Unauthenticated Route Protection | Access `/` or `/admin` without signing in | Middleware redirects visitor to `/login` | **PASSED** |
| **TC-02** | User Login | Submit valid email and password on `/login` | Authenticated session created; redirected to `/` | **PASSED** |
| **TC-03** | Category Filtering | Click a category pill (e.g., *Pure Matcha*) | Product grid displays only matching category items | **PASSED** |
| **TC-04** | Live Product Search | Type a keyword into the search bar | Product grid filters dynamically by product name | **PASSED** |
| **TC-05** | Cart Stock Validation | Attempt to add more units than available `stock` | Cart caps item quantity at available stock | **PASSED** |
| **TC-06** | Transaction Checkout | Select `CASH` or `QRIS` and click `BAYAR SEKARANG` | Transaction & items saved; product stock deducted in DB | **PASSED** |
| **TC-07** | Receipt Printing | Click `Cetak Struk` in the success modal | Print-ready receipt window opens with accurate totals | **PASSED** |
| **TC-08** | Create Product | Submit new product with image via Admin form | Product added to DB and image uploaded to `product-images` | **PASSED** |
| **TC-09** | Update Product | Edit price/stock of an existing product | Updated details reflected immediately in catalog and table | **PASSED** |
| **TC-10** | Delete Protection | Attempt to delete a product with sales history | Deletion blocked to preserve `transaction_items` integrity | **PASSED** |
| **TC-11** | Transaction History | Navigate to `/admin/transactions` | Chronological list of past orders and line items loaded | **PASSED** |
| **TC-12** | Reprint Historical Receipt | Click `Cetak Struk` on a past transaction row | Historical receipt opens with recorded `price_at_time` | **PASSED** |
| **TC-13** | Change Admin Password | Submit matching new password in `PASSWORD` modal | Password updated via Supabase Auth `updateUser()` | **PASSED** |
| **TC-14** | User Logout | Click `KELUAR` in `/admin` | Session cleared; redirected back to `/login` | **PASSED** |

---

> **Submission Note:**  
> This document can be exported directly to **PDF** using VS Code (*Markdown PDF*) or your browser's **Print → Save as PDF** feature for formal project submission.
