# Sistem Informasi Rekrutmen Pengurus Himpunan & Volunteer Prodi TI

Implementasi aplikasi web **Sistem Informasi Rekrutmen Pengurus Himpunan dan Pendaftaran Volunteer Program Studi Teknologi Informasi UIN Walisongo Semarang** menggunakan **HTML, CSS, `app.js`**, dan database **Supabase (PostgreSQL + Storage)**, siap diunggah ke **GitHub** dan di-deploy ke **Vercel**.

## Struktur Berkas

```text
si-rekrutmen-prodi-ti/
├── index.html                   # Halaman utama aplikasi (SPA)
├── styles.css                   # Desain responsif (navy, aksen amber, seat grid kuota)
├── app.js                       # Logika aplikasi, routing, validasi, & integrasi Supabase
├── vercel.json                  # Konfigurasi deployment statis Vercel
├── README.md                    # Panduan setup Supabase, GitHub, & Vercel
└── database/
    ├── supabase_schema.sql      # Skema 8 tabel PostgreSQL + RLS + bucket Storage
    └── supabase_seed.sql        # Data simulasi awal + akun uji + sinkronisasi sequence
```

## 1. Setup Database di Supabase

1. Buat proyek baru di [Supabase](https://supabase.com).
2. Buka **SQL Editor** dan jalankan isi `database/supabase_schema.sql`.
3. Setelah berhasil, jalankan isi `database/supabase_seed.sql` untuk mengisi data simulasi (5 penyelenggara, 8 mahasiswa, 7 program, 14 divisi, 10 pendaftaran, 12 dokumen, 8 hasil seleksi, dan 10 akun).
4. Buka **Project Settings → API**, salin **Project URL** dan **anon public key**, lalu masukkan ke `DEFAULT_SUPABASE_CONFIG` di bagian atas `app.js` (atau masukkan langsung lewat tombol **Hubungkan Supabase** di antarmuka web).

> **Catatan:** Jika Supabase belum dihubungkan, aplikasi otomatis berjalan dalam **Mode Demo Lokal** menggunakan `localStorage` dengan data simulasi yang sama.

## 2. Akun Uji Coba

| Peran | Username / NIM | Kata Sandi |
| :--- | :--- | :--- |
| Admin Panitia | `admin` | `admin123` |
| Penguji | `penguji1` | `penguji123` |
| Mahasiswa (data Tugas 1) | `25080960001` | `demo123` |

## 3. Upload ke GitHub & Deploy ke Vercel

1. Inisialisasi dan push ke repositori GitHub:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: SI Rekrutmen Prodi TI dengan Supabase"
   git branch -M main
   git remote add origin https://github.com/<USERNAME>/<NAMA-REPO>.git
   git push -u origin main
   ```
2. Buka [Vercel](https://vercel.com) → **Add New Project** → impor repositori GitHub tersebut → klik **Deploy** (Framework Preset: **Other**, Build Command kosong, Output Directory `.`).
