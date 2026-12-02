# 📋 SYSTEM DELIVERABLES
## POS Matcha (Point of Sale Application)

| Field | Details |
| :--- | :--- |
| **Document Identifier** | Deliverable-02 / CPP401 / Capstone Project |
| **Author / Developer** | Dento Wahyu Suseno (C30109230013) |
| **Live Production URL** | [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/) |
| **GitHub Repository** | [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha) (`branch: main`) |
| **System Status** | Fully Operational, Live Deployed & Production-Ready |
| **Date** | December 2026 |

---

## 📑 TABLE OF CONTENTS

1. [Executive Summary & System Overview](#1-executive-summary--system-overview)
2. [PART 1: USER MANUAL](#part-1-user-manual)
   - [1.1 System Requirements & Access](#11-system-requirements--access)
   - [1.2 Authentication Module (Login & Logout)](#12-authentication-module-login--logout)
   - [1.3 Cashier Module (Point of Sale Workspace)](#13-cashier-module-point-of-sale-workspace)
   - [1.4 Transaction & Receipt Printing Module](#14-transaction--receipt-printing-module)
   - [1.5 Admin Menu Management Module (CRUD)](#15-admin-menu-management-module-crud)
   - [1.6 Transaction History & Receipt Reprint Module](#16-transaction-history--receipt-reprint-module)
   - [1.7 Security Module: Change Admin Password](#17-security-module-change-admin-password)
3. [PART 2: SOURCE CODE & ARCHITECTURE SPECIFICATION](#part-2-source-code--architecture-specification)
   - [2.1 Tech Stack Detail](#21-tech-stack-detail)
   - [2.2 Project Directory Structure](#22-project-directory-structure)
   - [2.3 Core Module & State Management (`usePos`)](#23-core-module--state-management-usepos)
   - [2.4 Route Security & Middleware (`middleware.ts`)](#24-route-security--middleware-middlewarets)
   - [2.5 Database Schema & DDL Script (PostgreSQL Supabase)](#25-database-schema--ddl-script-postgresql-supabase)
   - [2.6 Source Code Repository & Git Access](#26-source-code-repository--git-access)
4. [PART 3: DEPLOYMENT FILES & INSTALLATION GUIDE](#part-3-deployment-files--installation-guide)
   - [3.1 Local Environment Setup Guide](#31-local-environment-setup-guide)
   - [3.2 Supabase Database & Storage Configuration](#32-supabase-database--storage-configuration)
   - [3.3 Environment Variables Reference](#33-environment-variables-reference)
   - [3.4 Production Deployment Guide (Vercel Platform)](#34-production-deployment-guide-vercel-platform)
   - [3.5 Build & Health Check Scripts](#35-build--health-check-scripts)
5. [PART 4: SYSTEM VERIFICATION & TEST CASES](#part-4-system-verification--test-cases)
   - [4.1 System Verification Matrix](#41-system-verification-matrix)

---

# 1. Executive Summary & System Overview

The **POS Matcha** application is a web-based cashier system (*cloud Point of Sale*) specifically designed to manage sales operations for specialty matcha-based beverage and food outlets.

### Key System Characteristics:
* **Target Users:** Cashiers/Baristas (order recording & payment processing) and Admins/Store Owners (product management, inventory control, sales reports, and account security).
* **Architecture:** Modern full-stack web architecture built with **Next.js (App Router)** and **Supabase Backend-as-a-Service**.
* **Security:** Authenticated session-based route protection (*Cookie-based SSR Auth Middleware*).
* **Design Philosophy:** Inspired by *Japanese Zen Minimalism* featuring an organic matcha green color palette and modern typography that is responsive across desktop and mobile devices.

---

# PART 1: USER MANUAL

## 1.1 System Requirements & Access

### System Access URLs:
* **Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Local Development URL:** `http://localhost:3000/`
* **Default Login Route:** [https://pos-matcha.vercel.app/login](https://pos-matcha.vercel.app/login)

### Hardware & Software Requirements:
| Component | Minimum Specification | Recommended |
| :--- | :--- | :--- |
| **Device** | PC / Laptop / Tablet / Smartphone | Tablet or Laptop Screen (1080p) |
| **Web Browser** | Google Chrome 100+, Edge 100+, Safari 15+ | Google Chrome / Chromium Browser |
| **Internet Connection** | 1 Mbps stable (Online Cloud POS) | 5 Mbps+ Wi-Fi / LAN |
| **Receipt Printer** | Standard Printer / Thermal POS Printer (58mm / 80mm) | Thermal Receipt Printer ESC/POS |

---

## 1.2 Authentication Module (Login & Logout)

The application enforces centralized security. Both the cashier workspace and admin dashboard are inaccessible without an active authenticated session.

![POS Matcha Login Page](./docs/screenshots/01-login.png)  
*Figure 1.1: Login Page (`/login`)*

### Login Steps:
1. Open your web browser and navigate to the system URL (e.g., `http://localhost:3000` or [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)).
2. If not authenticated, the system automatically redirects to `/login`.
3. Enter your registered **Email Address** (*Alamat Email*) and **Password** (*Kata Sandi*).
4. Click the **MASUK SEKARANG** (*Sign In Now*) button.
5. If credentials are valid, the user is immediately redirected to the main Cashier Workspace (`/`). If invalid, an error notification alert is displayed.

### Logout Steps:
1. Open **Panel Admin** via the navigation button in the top-right corner of the cashier page.
2. Click the red **KELUAR** (*Logout*) button (`SignOut`).
3. The authentication session is securely cleared from browser cookies and the user is returned to the login page.

---

## 1.3 Cashier Module (Point of Sale Workspace)

The main cashier workspace (`/`) provides a streamlined two-column interface: **Product Catalog** (left panel) and **Shopping Cart / Daftar Belanja** (right panel, also accessible as a slide-over drawer on mobile).

![POS Matcha Cashier Workspace](./docs/screenshots/02-cashier.png)  
*Figure 1.2: Cashier Workspace (`/`)*

### Cashier Operational Steps:
1. **Filter by Category:** Click any category tab (e.g., **Semua Menu** / *All Menu*, **Makanan** / *Food*, **Minuman** / *Beverages*, *Matcha Latte*, *Pure Matcha*) to filter items.
2. **Product Search:** Type a product name into the search bar (*Cari produk matcha...*) at the top right of the filter section to locate items instantly.
3. **Add Items to Cart:** Click any available product card. The item is immediately added to the cart panel on the right. If product stock is `0`, the item card is disabled (**HABIS** / *Out of Stock*).
4. **Adjust Order Quantities:** Click the `+` icon to increase quantity, the `-` icon to decrease quantity (reducing below `1` automatically removes the item from the cart), or the `Trash` icon to remove an item directly. The system automatically prevents adding quantities exceeding available database stock (displaying a **Maks di Keranjang** / *Max in Cart* indicator).

---

## 1.4 Transaction & Receipt Printing Module

### Checkout Steps:
1. Verify that all products and quantities in the shopping cart are accurate.
2. Select a payment method under **Metode Pembayaran**: **TUNAI (`CASH`)** for direct cash payments, or **QRIS (`QRIS`)** for cashless QRIS scan payments.
3. Review the final amount on the **TOTAL** row.
4. Click **BAYAR SEKARANG** (*Pay Now*). The system records the transaction in the `transactions` table, logs each line item in `transaction_items` (preserving the unit price at the time of sale via `price_at_time`), deducts product stock automatically in the `products` table, clears the cart, and opens the **Pembayaran Sukses** (*Payment Successful*) confirmation modal.

### Receipt Printing Steps:
1. On the **Pembayaran Sukses** modal, click **Cetak Struk** (*Print Receipt*).
2. The browser print dialog opens automatically formatted for thermal POS receipt paper (58mm/80mm width ready).
3. Select a physical receipt printer or choose **Save as PDF** to generate a digital receipt.
4. Click **Tutup** (*Close*) to return to the cashier workspace ready for the next customer.

---

## 1.5 Admin Menu Management Module (CRUD)

Accessible via `/admin` or by clicking the **Panel Admin** button in the cashier header.

![POS Matcha Admin Panel](./docs/screenshots/03-admin.png)  
*Figure 1.3: Admin Menu Management Panel (`/admin`)*

### 1. Adding a New Menu Item:
1. Enter the **Nama Produk** (*Product Name*, e.g., *Matcha Ice Cream*).
2. Enter the **Harga (Rp)** (*Price* as a numeric value without dots or commas, e.g., `25000`).
3. Enter the initial **Stok** (*Stock* quantity, e.g., `50`).
4. Select a product **Kategori** (*Category*) from the dropdown menu.
5. *(Optional)* Click **Choose File** under **Gambar Produk (Opsional)** to upload a product image (`.jpg`, `.png`, or `.webp`).
6. Click **TAMBAH PRODUK** (*Add Product*). The image is automatically uploaded to the Supabase Storage bucket `product-images` and the record is saved to the `products` table.

### 2. Updating a Menu Item (Update):
1. In the **Daftar Menu Produk** (*Product Menu List*) table, click the **Ubah** (*Edit*) button on the row of the product you wish to modify.
2. The form on the left switches to **Ubah Menu** (*Edit Menu*) mode and pre-populates with the existing product details.
3. Modify the name, price, stock, category, or upload a replacement image as needed.
4. Click **SIMPAN PERUBAHAN** (*Save Changes*) to apply changes, or click **Batal Edit** (*Cancel Edit*) to discard.

### 3. Deleting a Menu Item (Delete):
1. Click the **Hapus** (*Delete*) button on the target product row.
2. The system prompts for confirmation: *"Apakah Anda yakin ingin menghapus produk ini?"*.
3. Click **OK**.
4. **Data Integrity Protection:** If the product has existing transaction history in `transaction_items`, the system blocks deletion with the warning:
   > *"Gagal hapus: Produk ini sudah memiliki riwayat transaksi. Menghapusnya akan merusak data laporan."*
   This safeguards accounting and audit trail integrity.

---

## 1.6 Transaction History & Receipt Reprint Module

Accessible from the Admin Dashboard → **RIWAYAT** button (`/admin/transactions`).

![POS Matcha Transaction History](./docs/screenshots/04-transactions.png)  
*Figure 1.4: Transaction History Page (`/admin/transactions`)*

### Transaction History Features:
* **Chronological Log:** Transactions are sorted from newest to oldest (`order by created_at desc`).
* **Comprehensive Details:** Displays the unique transaction ID (first 8 characters of UUID), date & timestamp, payment method badge (`CASH` / `QRIS`), and itemized breakdown with quantities and historical prices (`price_at_time`).
* **Receipt Reprint:** If a customer requests a duplicate receipt at a later time, cashiers or admins can click the **CETAK** (*Print*) button on the corresponding transaction row. Click **KEMBALI KE ADMIN** (*Back to Admin*) to return to `/admin`.

---

## 1.7 Security Module: Change Admin Password

Accessible from the Admin Dashboard → **PASSWORD** button (`Key` icon).

1. Click the **PASSWORD** button in the Admin header.
2. The **Ganti Password** (*Change Password*) modal dialog will appear.
3. Enter the **Password Baru** (*New Password*, minimum 6 characters).
4. Re-enter the password in the **Konfirmasi Password Baru** (*Confirm New Password*) field.
5. Click **SIMPAN PASSWORD** (*Save Password*). The system validates password matching and immediately updates credentials in Supabase Auth (`supabase.auth.updateUser`) without requiring a password-reset email link.

---

# PART 2: SOURCE CODE & ARCHITECTURE SPECIFICATION

## 2.1 Tech Stack Detail

| Layer | Technology | Version | System Role |
| :--- | :--- | :--- | :--- |
| **Framework** | Next.js (App Router) | 16.1.1 | Fullstack React framework, server-client routing, & asset bundling |
| **UI Library** | React | 19.2.3 | Declarative hook-based UI component architecture |
| **Language** | TypeScript | 5.x | Static typing to prevent runtime bugs and ensure type safety |
| **Styling** | TailwindCSS | 4.x | Utility-first CSS engine with `@theme` tokens for organic matcha palette |
| **Icons** | @phosphor-icons/react | 2.1.10 | Consistent modern UI iconography |
| **Backend & Auth** | Supabase SSR & JS | 2.89.0 / 0.8.0 | Backend-as-a-Service (PostgreSQL, Auth, Storage) |
| **Fonts** | Geist Sans & Mono | Built-in | Modern sans-serif and monospace typography |

---

## 2.2 Project Directory Structure

```text
pos-matcha/
├── app/
│   ├── (components)/             # Modular Cashier UI components
│   │   ├── Cart.tsx              # Shopping cart sidebar & receipt modal
│   │   ├── ProductCard.tsx       # Individual menu item display card
│   │   └── ProductList.tsx       # Product catalog grid view
│   ├── admin/                    # Admin Dashboard routes (/admin)
│   │   ├── (components)/         # Admin-specific components
│   │   │   ├── PrintReceiptButton.tsx # Transaction receipt reprint button
│   │   │   ├── ProductForm.tsx   # Product creation/edit form & image upload
│   │   │   └── ProductTable.tsx  # Product catalog table & Edit/Delete actions
│   │   ├── transactions/         # Transaction History route (/admin/transactions)
│   │   │   └── page.tsx          # Chronological transaction log page
│   │   └── page.tsx              # Main Admin Dashboard page
│   ├── login/                    # User Authentication route (/login)
│   │   └── page.tsx              # Login form page with hero visual
│   ├── globals.css               # Global styles & Tailwind v4 matcha theme tokens
│   ├── layout.tsx                # Root HTML layout & font configuration
│   └── page.tsx                  # Main Cashier workspace (Point of Sale)
├── docs/
│   └── screenshots/              # UI screenshots embedded in documentation
├── hooks/
│   └── usePos.ts                 # Centralized custom hook for cashier & admin state
├── lib/
│   └── supabaseClient.ts         # Supabase browser client initialization
├── public/                       # Static public assets (hero image, logos, icons)
│   └── matcha-hero.png           # Hero visual for login screen
├── types/
│   └── index.d.ts                # TypeScript interfaces & type definitions
├── .env                          # Environment credentials file (gitignored)
├── .env.example                  # Safe environment variable template
├── database.sql                  # PostgreSQL / Supabase DDL schema & seed data
├── SYSTEM_DELIVERABLES.md        # Formal System Deliverables documentation
├── middleware.ts                 # Next.js Server Middleware for route protection
├── next.config.ts                # Next.js configuration
├── package.json                  # Project dependencies & NPM scripts
└── tsconfig.json                 # TypeScript compiler configuration
```

---

## 2.3 Core Module & State Management (`usePos`)

All cashier transaction logic and data mutations are consolidated within the custom hook [`hooks/usePos.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/hooks/usePos.ts):

* `fetchProducts()` & `fetchCategories()`: Real-time catalog and category retrieval from Supabase.
* `addProduct()` & `updateProduct()`: Uploads image files to the `product-images` storage bucket, retrieves public URLs, and persists product payloads to the database.
* `deleteProduct()`: Validates foreign-key usage in `transaction_items` prior to deletion to preserve historical reporting integrity.
* `addToCart()` & `updateQuantity()`: Validates physical stock availability in real time to prevent overselling.
* `handleCheckout()`: Executes checkout operations (inserts transaction header, inserts transaction line items, and decrements product stock).

---

## 2.4 Route Security & Middleware (`middleware.ts`)

The system enforces server-side session validation (*Server-side Edge Execution*) via [`middleware.ts`](https://github.com/dentowahyuu/pos-matcha/blob/main/middleware.ts):

```typescript
// Route Protection Middleware Snippet
export async function middleware(request: NextRequest) {
  // Initialize Supabase server client with session cookies
  const { data: { user } } = await supabase.auth.getUser()

  const isHomePage = request.nextUrl.pathname === '/'
  const isAdminPage = request.nextUrl.pathname.startsWith('/admin')

  // Redirect unauthenticated users attempting to access cashier or admin routes to /login
  if (!user && (isHomePage || isAdminPage)) {
    return NextResponse.redirect(new URL('/login', request.url))
  }
  return response
}
```

---

## 2.5 Database Schema & DDL Script (PostgreSQL Supabase)

Below is the complete SQL DDL script for initializing the database schema in the Supabase SQL Editor (also available in [`database.sql`](https://github.com/dentowahyuu/pos-matcha/blob/main/database.sql)):

```sql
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

-- 7. INITIAL MASTER DATA (SEED DATA)
INSERT INTO categories (name) VALUES
  ('Matcha Latte'),
  ('Pure Matcha'),
  ('Matcha Blend'),
  ('Desserts');
```

---

## 2.6 Source Code Repository & Git Access

For transparency and ease of code review, the entire project source code is maintained in the official GitHub repository:

* **Repository Platform:** GitHub
* **Official Repository URL:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha)
* **Live Deployment URL (Vercel):** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **Production Branch (Live):** `main`
* **Development Branch:** `master`
* **Git Workflow (Branching & Deployment Strategy):** The project follows a structured Git Flow workflow. New features and code updates are developed on the `master` branch. Once verified and stable, a Pull Request (PR) is opened from `master` to `main`. Merging into `main` automatically triggers Continuous Deployment (CI/CD) to the Vercel production environment.
* **Git Clone URL (Production):**
  ```bash
  git clone -b main https://github.com/dentowahyuu/pos-matcha.git
  ```

Through the GitHub repository above, evaluators and instructors can inspect the full commit history, component architecture, and reproduce the system locally or in the cloud.

---

# PART 3: DEPLOYMENT FILES & INSTALLATION GUIDE

## 3.1 Local Environment Setup Guide

### 1. Clone Source Code:
```bash
git clone -b main https://github.com/dentowahyuu/pos-matcha.git
cd pos-matcha
```

### 2. Install Node.js Dependencies:
Ensure Node.js v20+ or v22+ LTS is installed on your machine.
```bash
npm install
```

### 3. Configure Environment Variables:
Copy the sample environment configuration file or create a `.env` file in the project root, then populate it with your Supabase credentials:
```bash
cp .env.example .env
```

### 4. Start the Development Server:
Access the application in your web browser at `http://localhost:3000`.
```bash
npm run dev
```

---

## 3.2 Supabase Database & Storage Configuration

1. Open the [Supabase Dashboard](https://supabase.com/dashboard) and create a new project.
2. Navigate to the **SQL Editor** tab, paste the complete SQL DDL script from Section 2.5 above (or [`database.sql`](https://github.com/dentowahyuu/pos-matcha/blob/main/database.sql)), and click **Run**.
3. Navigate to the **Storage** menu: Click **Create Bucket**, name it `product-images`, check the **Public Bucket** option (so product photos are publicly accessible in browsers), and click **Save Bucket**.
4. Navigate to **Authentication** → **Users**: Click **Add User** → **Create User**. Enter an email address (e.g., `admin@pos.com`) and password for the initial administrator account.

---

## 3.3 Environment Variables Reference

Create a `.env` file in the root directory of the project:

```env
# Supabase Project API URL
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co

# Supabase Public Anonymous Key
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key-here
```

---

## 3.4 Production Deployment Guide (Vercel Platform)

This project is pre-configured for seamless deployment on **Vercel** with an automated Continuous Deployment pipeline:

1. Push your source code to your GitHub repository.
2. Open the [Vercel Dashboard](https://vercel.com/) and click **Add New Project**.
3. Import the `pos-matcha` repository.
4. Under **Configure Project**:
   - **Framework Preset:** `Next.js`
   - **Production Branch:** `main` *(all production releases are merged via Pull Requests from `master` to `main`)*
   - **Root Directory:** `./`
   - **Build Command:** `next build`
   - **Output Directory:** `.next`
5. Expand the **Environment Variables** section and add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` using your Supabase project values.
6. Click **Deploy**. Vercel will automatically build the application and provision an active HTTPS production URL. Subsequent PR merges into `main` automatically trigger new production deployments.

### Active Live Production System:
* **Primary Vercel Domain:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **SSL / HTTPS Status:** Active & Valid (Secured by Vercel Edge Network)
* **Availability (Uptime):** 99.9% Cloud Availability

---

## 3.5 Build & Health Check Scripts

| NPM Command | Description |
| :--- | :--- |
| `npm run dev` | Starts the local development server on port `3000` |
| `npm run build` | Compiles the production bundle and runs TypeScript type checking |
| `npm run start` | Starts the local production server from the compiled build |
| `npm run lint` | Runs ESLint syntax and code quality verification |

---

# PART 4: SYSTEM VERIFICATION & TEST CASES

## 4.1 System Verification Matrix

The table below summarizes the functional verification results (*Black-Box Functional Testing*):

| Test ID | Test Scenario | Action Performed | Expected Result | Status |
| :---: | :--- | :--- | :--- | :---: |
| **TC-01** | Guest Route Protection | Access `/` or `/admin` without logging in | User is automatically redirected to `/login` by Middleware | **PASSED** |
| **TC-02** | User Authentication | Enter valid email & password credentials | User successfully logs into the Cashier Workspace (`/`) | **PASSED** |
| **TC-03** | Category Menu Filtering | Click a category tab (e.g., *Semua Menu*, *Makanan*, *Minuman*) | Catalog view filters to display only items in that category | **PASSED** |
| **TC-04** | Real-Time Menu Search | Type a keyword into the search bar | Products filter instantaneously matching the query | **PASSED** |
| **TC-05** | Stock Limit Validation | Attempt to add quantity exceeding available stock | System locks cart quantity at maximum available stock | **PASSED** |
| **TC-06** | Transaction Checkout | Select payment method (`TUNAI`/`QRIS`) and click `BAYAR SEKARANG` | Transaction is saved and database stock decrements automatically | **PASSED** |
| **TC-07** | Cashier Receipt Printing | Click `Cetak Struk` after checkout | Browser print dialog opens with formatted thermal receipt layout | **PASSED** |
| **TC-08** | Add New Product | Submit admin product form with image upload | Product appears in catalog and image is stored in Supabase Storage | **PASSED** |
| **TC-09** | Edit Product Details | Update product price & stock in Admin Panel | Changes reflect immediately in the live product catalog | **PASSED** |
| **TC-10** | Delete Integrity Guard | Attempt to delete a product with past transactions | System blocks deletion to protect historical financial reports | **PASSED** |
| **TC-11** | Transaction History Log | Navigate to `/admin/transactions` | Displays complete chronological sales log with item details | **PASSED** |
| **TC-12** | Receipt Reprint | Click `CETAK` on a historical transaction row | Past transaction receipt prints accurately with original prices | **PASSED** |
| **TC-13** | Admin Password Change | Submit new password in the `PASSWORD` modal | Account password updates immediately in Supabase Auth | **PASSED** |
| **TC-14** | User Logout | Click `KELUAR` in the Admin Panel | Session cookies are cleared and user redirects to `/login` | **PASSED** |

---

> **Submission Note:**  
> This document is also provided in Word (`.docx`) format and can be exported directly to **PDF** for formal academic submission.
