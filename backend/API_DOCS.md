# SaaS EdTech API Documentation (V6)

Base URL: `http://localhost:3000`

Semua endpoint kecuali `/login` dan `/system` membutuhkan header **Authorization** dengan format `Bearer <token>`.

---

## 1. System & App

### 1.1 Get App Version
Mengecek status ketersediaan server dan versinya.
- **URL**: `/api/system/app-version`
- **Method**: `GET`
- **Auth Required**: No
- **Response**:
  ```json
  {
    "success": true,
    "message": "App version retrieved",
    "data": {
      "version": "1.0.0"
    }
  }
  ```

---

## 2. Authentication

### 2.1 Web Login (Guru / Superadmin)
Melakukan otentikasi ke Web Dashboard menggunakan Email dan Password.
- **URL**: `/api/auth/login`
- **Method**: `POST`
- **Auth Required**: No
- **Body**:
  ```json
  {
    "email": "admin@saasedtech.com",
    "password": "superadmin123"
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "message": "Login berhasil",
    "data": {
      "token": "eyJhbGci...",
      "user": {
        "id": "uuid...",
        "name": "Super Administrator",
        "email": "admin@saasedtech.com",
        "role": "superadmin",
        "has_lifetime_access": true
      }
    }
  }
  ```

### 2.2 Generate Kiosk PIN
Hanya bisa diakses oleh akun guru yang memiliki **Lifetime Access**. Digunakan di Web Dashboard untuk menampilkan angka PIN sementara.
- **URL**: `/api/auth/generate-pin`
- **Method**: `POST`
- **Auth Required**: Yes (Bearer Token)
- **Response**:
  ```json
  {
    "success": true,
    "message": "PIN berhasil di-generate",
    "data": {
      "pin": "582910",
      "expires_at": "2026-07-22T10:00:00.000Z"
    }
  }
  ```

### 2.3 IFP Kiosk PIN Login
Digunakan di aplikasi IFP (Interactive Flat Panel) agar guru bisa masuk sesi mengajar tanpa perlu mengetik email/password.
- **URL**: `/api/auth/pin-login`
- **Method**: `POST`
- **Auth Required**: No
- **Body**:
  ```json
  {
    "pin": "582910"
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "message": "Login IFP berhasil",
    "data": {
      "token": "eyJhbGci...",
      "user": {
        "id": "uuid...",
        "name": "Teacher Name",
        "role": "teacher"
      }
    }
  }
  ```

---

## 3. Materials

### 3.1 Get All Materials
Mengambil daftar pustaka pembelajaran. Mendukung sistem *pagination* (halaman) dan *search* (pencarian judul).
- **URL**: `/api/materials`
- **Method**: `GET`
- **Auth Required**: Yes (Bearer Token)
- **Query Params (Optional)**:
  - `page`: Nomor halaman (Default: 1)
  - `limit`: Batas per halaman (Default: 20)
  - `search`: Keyword pencarian judul
- **Response**:
  ```json
  {
    "success": true,
    "message": "Data materials berhasil diambil",
    "data": [
      {
        "id": "uuid...",
        "title": "Belajar Berhitung 1-10",
        "description": "Game edukatif berhitung",
        "type": "game",
        "grade_level": 1,
        "asset_url": "https://bucket.../asset.zip",
        "createdAt": "...",
        "updatedAt": "..."
      }
    ],
    "meta": {
      "total_items": 45,
      "total_pages": 3,
      "current_page": 1,
      "limit": 20
    }
  }
  ```

### 3.2 Upload Material
**(Hanya Superadmin)** Mengunggah data materi baru (termasuk filenya) ke R2/S3.
- **URL**: `/api/materials`
- **Method**: `POST`
- **Auth Required**: Yes (Bearer Token + Role: superadmin)
- **Content-Type**: `multipart/form-data`
- **Form Data**:
  - `title` (text)
  - `description` (text, opsional)
  - `type` (text, enum: 'game', 'lesson')
  - `grade_level` (text/number)
  - `file` (File)
- **Response**:
  ```json
  {
    "success": true,
    "message": "Material berhasil ditambahkan",
    "data": {
      "id": "uuid...",
      "title": "...",
      "asset_url": "https://dummy-url...",
      "type": "game",
      "grade_level": 1
    }
  }
  ```

---

## 4. Playlists

### 4.1 Create Playlist
Membuat daftar koleksi materi untuk diajarkan oleh guru.
- **URL**: `/api/playlists`
- **Method**: `POST`
- **Auth Required**: Yes (Bearer Token)
- **Body**:
  ```json
  {
    "title": "Pelajaran Matematika Kelas 1",
    "date": "2026-07-21",
    "material_ids": [
      "uuid-material-1",
      "uuid-material-2"
    ]
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "message": "Playlist berhasil dibuat",
    "data": {
      "id": "uuid...",
      "user_id": "uuid...",
      "title": "Pelajaran Matematika Kelas 1",
      "date": "2026-07-21"
    }
  }
  ```

### 4.2 Get Today's Playlist
Digunakan secara otomatis oleh IFP Kiosk untuk menayangkan jadwal materi guru di hari tersebut.
- **URL**: `/api/playlists/today`
- **Method**: `GET`
- **Auth Required**: Yes (Bearer Token)
- **Response**:
  ```json
  {
    "success": true,
    "message": "Playlist hari ini berhasil diambil",
    "data": [
      {
        "id": "uuid-playlist...",
        "title": "Pelajaran Matematika Kelas 1",
        "date": "2026-07-21",
        "PlaylistItems": [
          {
            "id": "uuid-pivot...",
            "order_index": 0,
            "Material": {
              "id": "uuid-material-1",
              "title": "Belajar Berhitung 1-10",
              "asset_url": "..."
            }
          },
          {
            "id": "uuid-pivot-2...",
            "order_index": 1,
            "Material": {
              "id": "uuid-material-2",
              "title": "Kuis Penjumlahan",
              "asset_url": "..."
            }
          }
        ]
      }
    ]
  }
  ```
