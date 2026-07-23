# Dokumentasi Project EdTech SD (Interactive Flat Panel) - V6 (One-Time Purchase)

## 1. Overview Project
Platform penyedia materi dan mini-games interaktif untuk anak Sekolah Dasar (SD). Sistem ini digunakan oleh guru untuk mengajar di kelas menggunakan Interactive Flat Panel (IFP). Model bisnis menggunakan skema **Sekali Beli (One-Time Purchase / Lifetime Access)**, bukan langganan bulanan.

## 2. Tech Stack & Dependencies (Fase MVP - Target 10 User)
*   **Backend:** Node.js, ExpressJS.
    *   *Packages Utama:* `sequelize`, `pg`, `pg-hstore`, `bcryptjs` (Hash Password), `jsonwebtoken` (Auth), `multer` (Upload File), `@aws-sdk/client-s3` (Cloudflare R2), `cors`, `dotenv`, `zod` (Data Validation).
*   **Database:** PostgreSQL (Di-host di VPS Ubuntu).
*   **Frontend (Flutter - IFP & Web):** 
    *   *Packages Utama:* `get` (State Management, Route, DI), `dio` (HTTP Client), `shared_preferences` (Local Storage Token), `cached_network_image`, `flutter_dotenv` (Membaca file .env).
*   **Object Storage (Aset):** Cloudflare R2.
*   **Arsitektur Codebase:** Logical Monorepo dengan Makefile.

## 3. Arsitektur Repositori (Logical Monorepo)
```text
saas-edtech-monorepo/
├── backend/
│   ├── src/
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── middlewares/ 
│   │   │   ├── authMiddleware.js      # (JWT verification & Lifetime Access check)
│   │   │   ├── validateRequest.js     # (Zod validation interceptor)
│   │   │   └── errorHandler.js        # (Global error handler)
│   │   ├── models/
│   │   ├── routes/
│   │   ├── seeders/                   # (Superadmin initial data)
│   │   └── utils/
│   ├── package.json
│   └── .env
├── frontend/
│   ├── lib/                 
│   │   ├── app/
│   │   │   ├── core/                  # (Theme, Constants, API Config)
│   │   │   ├── data/                  # (Models, Providers/Services)
│   │   │   └── modules/               # (GetX: View, Controller, Binding)
│   │   └── main.dart
│   ├── pubspec.yaml
│   └── .env
├── .gitignore
├── README.md
└── Makefile
```

## 4. Environment Variables (.env Template)
**[Backend] .env**
```env
PORT=3000
DB_USERNAME=recis
DB_PASSWORD=
DB_NAME=saas_edtech_db
DB_HOST=127.0.0.1
DB_DIALECT=postgres
JWT_SECRET=supersecret_edtech_key_2026
JWT_EXPIRES_IN=7d
R2_ACCESS_KEY_ID=your_r2_access_key
R2_SECRET_ACCESS_KEY=your_r2_secret_key
R2_ENDPOINT=https://<ACCOUNT_ID>.r2.cloudflarestorage.com
R2_BUCKET_NAME=saas-edtech-assets
```
**[Frontend] .env**
```env
API_BASE_URL=http://localhost:3000/api
```

## 5. Security, Validation & Error Handling
*   **Security:** Password wajib di-hash menggunakan `bcryptjs`. Semua endpoint (kecuali login) dilindungi middleware JWT.
*   **Data Validation:** Semua payload masuk (POST/PUT) wajib divalidasi menggunakan `zod` melalui middleware sebelum menyentuh Controller.
*   **Centralized Error Handling:** Dilarang me-return HTML log error saat server crash. Wajib menggunakan Global Error Middleware di Express untuk me-return format JSON baku.
*   **Format Response Baku:**
```json
{
  "success": true,
  "message": "Deskripsi aksi (contoh: Data berhasil diambil)",
  "data": { ... } 
}
```
*   **Format Pagination (Untuk Get Data List):**
```json
{
  "success": true,
  "message": "Data materials berhasil diambil",
  "data": [ ... ],
  "meta": {
    "total_items": 150,
    "total_pages": 8,
    "current_page": 1,
    "limit": 20
  }
}
```

## 6. User Flow Utama
### A. Flow Web Dashboard
1.  Guru mendaftar dan membayar lisensi (Sekali Beli / Lifetime Access).
2.  Guru login menggunakan Email & Password (mendapatkan JWT).
3.  Melihat katalog `Materials`.
4.  Membuat `Playlists` untuk jadwal mengajar.
5.  Generate PIN 6-digit (Disimpan di tabel Users, memiliki expired time 24 jam).

### B. Flow IFP App
1.  Aplikasi Kiosk nge-hit `/api/app-version` untuk OTA Update.
2.  Guru login menggunakan PIN 6-digit (Mendapatkan JWT khusus sesi IFP).
3.  Tarik data `Playlists` hari ini.
4.  Mainkan game/materi.

## 7. Struktur Database & Relasi (PostgreSQL & Sequelize)
*Catatan: Gunakan `ON DELETE CASCADE` pada relasi agar data rapi saat dihapus.*

**A. Users**
*   `id` (UUID, PK)
*   `name` (VARCHAR)
*   `email` (VARCHAR, Unique)
*   `password_hash` (VARCHAR)
*   `role` (ENUM: 'superadmin', 'teacher')
*   `has_lifetime_access` (BOOLEAN, Default: false)  # Flag untuk lisensi
*   `purchase_date` (TIMESTAMP, Nullable)            # Kapan lisensi dibeli
*   `pin` (VARCHAR(6), Nullable)
*   `pin_expires_at` (TIMESTAMP, Nullable)
*   `timestamps` (createdAt, updatedAt)

*(Catatan: Tabel Subscriptions telah dihapus sesuai dengan model bisnis One-Time Purchase)*

**B. Materials**
*   `id` (UUID, PK)
*   `title` (VARCHAR)
*   `description` (TEXT)
*   `type` (ENUM: 'game', 'lesson')
*   `asset_url` (VARCHAR, R2 URL)
*   `grade_level` (INT)

**C. Playlists**
*   `id` (UUID, PK)
*   `user_id` (UUID, FK -> Users.id, ON DELETE CASCADE)
*   `title` (VARCHAR)
*   `date` (DATE)

**D. Playlist_Items (Pivot)**
*   `id` (UUID, PK)
*   `playlist_id` (UUID, FK -> Playlists.id, ON DELETE CASCADE)
*   `material_id` (UUID, FK -> Materials.id, ON DELETE CASCADE)
*   `order_index` (INT)

## 8. Database Seeder (Initial Data)
Sistem wajib memiliki seeder awal yang dijalankan saat setup database untuk membuat akun Superadmin.
*   **Email:** `admin@saasedtech.com`
*   **Password:** (Di-hash dengan bcrypt)
*   **Role:** `superadmin`
*   **has_lifetime_access:** `true`

## 9. Draft API Endpoints (Express Routes)
*   **Auth:**
    *   `POST /api/auth/login` (Web Email)
    *   `POST /api/auth/generate-pin` (Protected JWT)
    *   `POST /api/auth/pin-login` (IFP PIN)
*   **Materials:**
    *   `GET /api/materials?page=1&limit=20&search=keyword` (Wajib ada pagination & pencarian)
    *   `POST /api/materials` (Upload via multer -> R2, Superadmin Only)
*   **Playlists:**
    *   `POST /api/playlists`
    *   `GET /api/playlists/today`
*   **System:**
    *   `GET /api/app-version`

## 10. Flutter Android Specific Configurations
Wajib menambahkan permission berikut di `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```