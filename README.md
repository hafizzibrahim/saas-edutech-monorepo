# SaaS EdTech Project (Monorepo)

Platform SaaS penyedia materi dan mini-games interaktif untuk anak Sekolah Dasar (SD) yang digunakan di kelas melalui Interactive Flat Panel (IFP).

## Struktur Repositori

- `backend`: REST API menggunakan Node.js (Express) & PostgreSQL.
- `frontend`: Kiosk IFP (Android) & Dashboard Web menggunakan Flutter.

## Cara Menjalankan Development (Makefile)

Pastikan berada di root direktori project ini.

- **Menjalankan Backend saja:**
  ```bash
  make dev-backend
  ```

- **Menjalankan Frontend saja:**
  ```bash
  make dev-frontend
  ```

- **Menjalankan Keduanya:**
  ```bash
  make dev
  ```
