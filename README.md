# 🍃 POS Matcha - Point of Sale Application

A modern web-based Point of Sale (POS) application specifically designed to manage sales operations for a specialty matcha beverage store. It combines a calm, minimalist aesthetic (*Japanese organic matcha theme*) with fast, secure, and efficient cashier workflows.

* **🌐 Live Production URL:** [https://pos-matcha.vercel.app/](https://pos-matcha.vercel.app/)
* **📦 GitHub Repository:** [https://github.com/dentowahyuu/pos-matcha](https://github.com/dentowahyuu/pos-matcha) (Branch: `main`)

---

## 🛠️ Tech Stack

This project is built on a modern full-stack web architecture for high performance, type safety, and maintainability:

### 1. Frontend & Application Logic
*   **Next.js 16.1.1 (App Router):** React framework providing structured routing, asset optimization, and server-client separation.
*   **React 19.2.3 & TypeScript:** Type-safe UI components and centralized state management via a custom React hook (`usePos`).
*   **Phosphor Icons (`@phosphor-icons/react`):** Minimalist, consistent icon set matching the organic UI design.

### 2. Backend & Database (Supabase)
*   **PostgreSQL (Supabase Database):** Relational database storing categories, products, transactions, and itemized transaction records.
*   **Supabase Auth:** Secure user authentication protecting both the cashier workspace and admin dashboard from unauthorized access.
*   **Supabase Storage:** Object storage (`product-images` bucket) for hosting product menu images uploaded from the admin panel.
*   **Supabase SSR (`@supabase/ssr`):** Hybrid cookie-based session handling across Next.js middleware and client components.

### 3. Styling & Design System
*   **Tailwind CSS v4:** Modern CSS engine with custom theme tokens configured in `app/globals.css` using `@theme`.
*   **Custom Matcha Palette:** Organic green spectrum (`matcha-50` to `matcha-950`) paired with a warm off-white/stone background for comfortable extended cashier usage.

---

## 🔄 Application Flow

The application implements two primary workflows protected by **Next.js Middleware (`middleware.ts`)**:

```mermaid
graph TD
    A[Web Visitor] --> B{Active Session?}
    B -- No --> C[Login Page /login]
    C -->|Submit Email & Password| D[Supabase Auth]
    D -->|Success| E[Cashier Page /]
    B -- Yes --> E
    
    E --> F[Filter Category / Search Product]
    F --> G[Add Item to Cart]
    G --> H[Select Payment Method: CASH / QRIS]
    H --> I[Checkout]
    I -->|Deduct Stock & Record Transaction| J[Success Receipt Modal]
    J --> K[Print Receipt]
    
    E -->|Navigate| L[Admin Panel /admin]
    L --> M[Manage Products: Add / Edit / Delete]
    L --> N[Transaction History /admin/transactions]
    L --> O[Change Admin Password]
    L --> P[Sign Out]
```

### 1. Authentication & Route Protection
1. Users request the cashier (`/`) or admin (`/admin` and `/admin/transactions`) routes.
2. `middleware.ts` validates the active session on the server using `supabase.auth.getUser()`.
3. Unauthenticated visitors are automatically redirected to `/login`.
4. Upon signing in with valid credentials, the session is stored in cookies and the user is redirected to `/`.

### 2. Cashier Workflow (`/`)
1. **Menu Catalog:** Displays all products with real-time category tabs (`Semua Menu` / All Menu and database categories) and a live search bar.
2. **Shopping Cart:**
   * Click any available product card to add it to the cart.
   * Real-time stock validation prevents adding quantities beyond available stock.
   * Adjust item quantities (`+` / `-`) or remove items directly from the cart sidebar (or slide-over drawer on mobile).
3. **Checkout & Stock Deduction:**
   * Select a payment method: **TUNAI (`CASH`)** or **QRIS (`QRIS`)**.
   * Clicking **BAYAR SEKARANG** (*Pay Now*) records the order in `transactions` and `transaction_items`, automatically deducts product stock in `products`, clears the cart, and opens a **Success Receipt Modal** with print/PDF receipt support.

### 3. Admin Dashboard Workflow (`/admin`)
1. **Product CRUD Management:** Admins can add new products (including optional image upload to Supabase Storage), edit existing product details, and delete unused products.
   > [!IMPORTANT]
   > **Data Integrity Protection:** Products that already appear in `transaction_items` cannot be deleted, preserving historical sales and financial reporting accuracy.
2. **Transaction History (`/admin/transactions`):** Displays all past transactions chronologically with transaction IDs, timestamps, payment methods, itemized quantities/prices, and a **Print Receipt** (*Cetak Struk*) button to reprint historical receipts.
3. **Admin Password Management:** Admins can update their account password directly via the **PASSWORD** modal using `supabase.auth.updateUser()`.

---

## 🗄️ Database Schema & Storage

The PostgreSQL database hosted on Supabase uses the following relational schema (see [`database.sql`](./database.sql)):

### 1. `categories` Table
Stores product menu categories.
*   `id` (`UUID`, Primary Key, Default: `gen_random_uuid()`)
*   `name` (`TEXT`, Not Null) — e.g., `"Matcha Latte"`, `"Desserts"`
*   `created_at` (`TIMESTAMPTZ`, Default: `now()`)

### 2. `products` Table
Stores product catalog items and inventory counts.
*   `id` (`UUID`, Primary Key, Default: `gen_random_uuid()`)
*   `name` (`TEXT`, Not Null)
*   `price` (`NUMERIC`, Not Null)
*   `stock` (`INTEGER`, Not Null, Default: `0`)
*   `category_id` (`UUID`, Foreign Key → `categories.id`, `ON DELETE SET NULL`)
*   `image_url` (`TEXT`, Nullable) — Public image URL from Supabase Storage
*   `created_at` (`TIMESTAMPTZ`, Default: `now()`)

### 3. `transactions` Table
Stores completed checkout headers.
*   `id` (`UUID`, Primary Key, Default: `gen_random_uuid()`)
*   `total_price` (`NUMERIC`, Not Null)
*   `payment_method` (`TEXT`, Not Null) — `'CASH'` or `'QRIS'`
*   `created_at` (`TIMESTAMPTZ`, Default: `now()`)

### 4. `transaction_items` Table
Stores line items per transaction (junction table between `transactions` and `products`).
*   `id` (`UUID`, Primary Key, Default: `gen_random_uuid()`)
*   `transaction_id` (`UUID`, Foreign Key → `transactions.id`, `ON DELETE CASCADE`)
*   `product_id` (`UUID`, Foreign Key → `products.id`, `ON DELETE SET NULL`)
*   `quantity` (`INTEGER`, Not Null)
*   `price_at_time` (`NUMERIC`, Not Null) — Captures unit price at the moment of sale to preserve historical reporting accuracy
*   `created_at` (`TIMESTAMPTZ`, Default: `now()`)

### 5. Supabase Storage Bucket
*   **Bucket Name:** `product-images`
*   **Access Control:** Public read access for rendering product thumbnails in the cashier and admin views.

---

## 🛠️ Installation & Local Setup Guide

Follow these steps to run **POS Matcha** on your local machine:

### 1. Prerequisites
Ensure you have installed:
*   [Node.js](https://nodejs.org/) (v20+ or v22+ LTS recommended)
*   A [Supabase](https://supabase.com/) account and project

### 2. Clone Repository & Install Dependencies
```bash
# Clone the production branch (main)
git clone -b main https://github.com/dentowahyuu/pos-matcha.git

# Navigate into the project directory
cd pos-matcha

# Install dependencies
npm install
```

### 3. Configure Environment Variables
Copy `.env.example` to `.env` (or `.env.local`) in the project root, then fill in your Supabase Project URL and Anon Key from the Supabase Dashboard:
```bash
cp .env.example .env
```
```env
NEXT_PUBLIC_SUPABASE_URL=https://<project-id>.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=<your-supabase-anon-key>
```

### 4. Setup Database & Storage in Supabase
1. Open your Supabase project dashboard and navigate to **SQL Editor**.
2. Copy and execute the contents of [`database.sql`](./database.sql) to create all tables, constraints, indexes, and initial category seed data.
3. Navigate to **Storage** → **New bucket**, create a bucket named `product-images`, and set it as a **Public bucket**.
4. Navigate to **Authentication** → **Users** → **Add user** to create an admin/cashier login account.

### 5. Run the Development Server
```bash
npm run dev
```
Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## 📁 Project Directory Structure

```text
pos-matcha/
├── app/
│   ├── (components)/          # Cashier UI components (Cart, ProductCard, ProductList)
│   ├── admin/
│   │   ├── (components)/      # Admin components (PrintReceiptButton, ProductForm, ProductTable)
│   │   ├── transactions/      # Transaction History sub-page (/admin/transactions)
│   │   └── page.tsx           # Admin Dashboard (/admin)
│   ├── login/
│   │   └── page.tsx           # Login page (/login)
│   ├── favicon.ico
│   ├── globals.css            # Global styles & Tailwind CSS v4 @theme palette
│   ├── layout.tsx             # Root HTML layout & Geist font configuration
│   └── page.tsx               # Main Cashier POS page (/)
├── hooks/
│   └── usePos.ts              # Custom hook for POS state, Supabase CRUD, & checkout logic
├── lib/
│   └── supabaseClient.ts      # Supabase browser client initialization
├── public/                    # Static public assets (including matcha-hero.png)
├── types/
│   └── index.d.ts             # TypeScript interfaces (Category, Product, CartItem, Transaction)
├── .env                       # Local environment credentials (ignored by Git)
├── .env.example               # Safe environment variable template
├── database.sql               # PostgreSQL / Supabase DDL schema & seed data
├── SYSTEM_DELIVERABLES.md     # Full System Deliverables (User Manual, Architecture, Deployment, Test Cases)
├── middleware.ts              # Next.js SSR auth middleware protecting / and /admin/*
├── next.config.ts             # Next.js configuration
├── tsconfig.json              # TypeScript configuration
└── package.json               # Project dependencies & NPM scripts
```
