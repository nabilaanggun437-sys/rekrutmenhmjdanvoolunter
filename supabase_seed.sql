-- ============================================================================
-- Supabase (PostgreSQL) Seed Data Simulasi
-- Jalankan setelah supabase_schema.sql pada SQL Editor Supabase
-- ============================================================================

INSERT INTO penyelenggara (id_penyelenggara, nama_penyelenggara, jenis_penyelenggara, kontak) VALUES
(1, 'Himpunan Mahasiswa Teknologi Informasi (HMTI)', 'Himpunan Mahasiswa', '081298760001'),
(2, 'Panitia Techno Fest 2026', 'Panitia Kegiatan', '081298760002'),
(3, 'Panitia Seminar Nasional Teknologi', 'Panitia Kegiatan', '081298760003'),
(4, 'Panitia Orientasi Mahasiswa Baru Prodi TI', 'Panitia Kegiatan', '081298760004'),
(5, 'Panitia Workshop Pemrograman Web', 'Panitia Kegiatan', '081298760005')
ON CONFLICT (id_penyelenggara) DO NOTHING;

INSERT INTO mahasiswa (id_mahasiswa, nim, program_studi, angkatan, nama_lengkap, no_hp) VALUES
(1, '25080960001', 'Teknologi Informasi', 2025, 'Aulia Rahmawati', '081234560001'),
(2, '25080960002', 'Teknologi Informasi', 2025, 'Bagas Prasetyo', '081234560002'),
(3, '25080960003', 'Teknologi Informasi', 2025, 'Citra Maharani', '081234560003'),
(4, '24080960011', 'Teknologi Informasi', 2024, 'Dimas Ardiansyah', '081234560004'),
(5, '24080960012', 'Teknologi Informasi', 2024, 'Eka Putri Lestari', '081234560005'),
(6, '23080960021', 'Teknologi Informasi', 2023, 'Fajar Nugroho', '081234560006'),
(7, '25080960007', 'Teknologi Informasi', 2025, 'Gita Salsabila', '081234560007'),
(8, '24080960013', 'Teknologi Informasi', 2024, 'Hafidz Maulana', '081234560008')
ON CONFLICT (id_mahasiswa) DO NOTHING;

INSERT INTO program_rekrutmen (id_program, nama_program, jenis_rekrutmen, deskripsi, tgl_tutup, tgl_buka, id_penyelenggara) VALUES
(1, 'Open Recruitment Pengurus HMTI 2026/2027', 'Pengurus Himpunan', 'Rekrutmen pengurus himpunan periode 2026/2027', '2026-09-15', '2026-09-01', 1),
(2, 'Volunteer Techno Fest 2026', 'Volunteer', 'Relawan acara Techno Fest tingkat prodi', '2026-10-10', '2026-10-01', 2),
(3, 'Volunteer Seminar Nasional Teknologi', 'Volunteer', 'Relawan seminar nasional teknologi', '2026-10-18', '2026-10-05', 3),
(4, 'Volunteer Orientasi Mahasiswa Baru', 'Volunteer', 'Relawan orientasi mahasiswa baru prodi', '2026-08-12', '2026-08-01', 4),
(5, 'Volunteer Workshop Pemrograman Web', 'Volunteer', 'Relawan workshop pemrograman web', '2026-11-10', '2026-11-01', 5),
(6, 'Open Recruitment Pengurus HMTI 2027/2028', 'Pengurus Himpunan', 'Rekrutmen pengurus himpunan periode 2027/2028', (CURRENT_DATE + INTERVAL '14 days')::date, (CURRENT_DATE - INTERVAL '7 days')::date, 1),
(7, 'Volunteer Workshop UI/UX 2027', 'Volunteer', 'Relawan workshop desain antarmuka tingkat prodi', (CURRENT_DATE + INTERVAL '14 days')::date, (CURRENT_DATE - INTERVAL '7 days')::date, 5)
ON CONFLICT (id_program) DO NOTHING;

INSERT INTO divisi (id_divisi, nama_divisi, kuota, id_program) VALUES
(1, 'Kominfo dan Media', 4, 1),
(2, 'Pengembangan Keilmuan', 4, 1),
(3, 'Sekretaris dan Humas', 3, 1),
(4, 'Acara', 5, 2),
(5, 'Dokumentasi', 3, 2),
(6, 'Registrasi', 4, 3),
(7, 'Konsumsi', 3, 3),
(8, 'Pendamping Kelompok', 6, 4),
(9, 'Perlengkapan', 3, 5),
(10, 'Publikasi', 2, 5),
(11, 'Kominfo dan Media', 3, 6),
(12, 'Sekretaris dan Humas', 2, 6),
(13, 'Publikasi', 2, 7),
(14, 'Perlengkapan', 2, 7)
ON CONFLICT (id_divisi) DO NOTHING;

INSERT INTO pendaftaran (id_pendaftaran, tgl_daftar, alasan_daftar, id_divisi, id_mahasiswa) VALUES
(1, '2026-09-02', 'Ingin belajar desain dan pengelolaan media organisasi', 1, 1),
(2, '2026-09-03', 'Tertarik mengembangkan kegiatan keilmuan mahasiswa', 2, 2),
(3, '2026-09-05', 'Ingin melatih kemampuan administrasi dan komunikasi', 3, 3),
(4, '2026-10-02', 'Ingin menambah pengalaman kepanitiaan acara prodi', 4, 4),
(5, '2026-10-03', 'Memiliki minat di bidang fotografi dan dokumentasi', 5, 5),
(6, '2026-10-06', 'Ingin ikut serta dalam acara nasional prodi', 6, 6),
(7, '2026-08-02', 'Ingin membantu mahasiswa baru beradaptasi', 8, 7),
(8, '2026-09-07', 'Memiliki pengalaman membuat konten digital', 1, 8),
(9, '2026-11-02', 'Ingin belajar publikasi kegiatan workshop', 10, 1),
(10, '2026-10-04', 'Ingin berkontribusi pada kegiatan prodi', 4, 2)
ON CONFLICT (id_pendaftaran) DO NOTHING;

INSERT INTO dokumen_pendaftaran (id_dokumen, nama_file, jenis_dokumen, tgl_unggah, id_pendaftaran) VALUES
(1, 'cv_aulia_rahmawati.pdf', 'CV', '2026-09-02', 1),
(2, 'sp_aulia_rahmawati.pdf', 'Surat Pernyataan', '2026-09-02', 1),
(3, 'cv_bagas_prasetyo.pdf', 'CV', '2026-09-03', 2),
(4, 'sp_bagas_prasetyo.pdf', 'Surat Pernyataan', '2026-09-03', 2),
(5, 'cv_citra_maharani.pdf', 'CV', '2026-09-05', 3),
(6, 'sp_citra_maharani.pdf', 'Surat Pernyataan', '2026-09-05', 3),
(7, 'cv_dimas_ardiansyah.pdf', 'CV', '2026-10-02', 4),
(8, 'cv_eka_putri.pdf', 'CV', '2026-10-03', 5),
(9, 'sk_fajar_nugroho.pdf', 'Surat Kesediaan', '2026-10-06', 6),
(10, 'sk_gita_salsabila.pdf', 'Surat Kesediaan', '2026-08-02', 7),
(11, 'cv_hafidz_maulana.pdf', 'CV', '2026-09-07', 8),
(12, 'sp_hafidz_maulana.pdf', 'Surat Pernyataan', '2026-09-07', 8)
ON CONFLICT (id_dokumen) DO NOTHING;

INSERT INTO hasil_seleksi (id_seleksi, tgl_seleksi, catatan, status_seleksi, nilai_seleksi, id_pendaftaran) VALUES
(1, '2026-09-18', 'Portofolio desain baik', 'Lulus', 88.50, 1),
(2, '2026-09-18', 'Wawancara baik', 'Lulus', 82.00, 2),
(3, '2026-09-19', 'Masuk daftar tunggu', 'Cadangan', 74.50, 3),
(4, '2026-10-12', 'Pengalaman panitia memadai', 'Lulus', 85.00, 4),
(5, '2026-10-12', 'Masuk daftar tunggu dokumentasi', 'Cadangan', 79.00, 5),
(6, '2026-10-20', 'Jadwal bentrok dengan kegiatan lain', 'Tidak Lulus', 68.00, 6),
(7, '2026-08-14', 'Komunikasi sangat baik', 'Lulus', 90.00, 7),
(8, '2026-09-19', 'Portofolio konten sangat baik', 'Lulus', 91.00, 8)
ON CONFLICT (id_seleksi) DO NOTHING;

-- SHA-256 hex digest:
-- admin123   -> 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- penguji123 -> cc0450240136e91771af507203a03c50b8f20788bce16618bd425855ba5f0a51
-- demo123    -> d3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791
INSERT INTO akun (id_akun, username, password_hash, role, nama_tampil, id_mahasiswa) VALUES
(1, 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'admin', 'Admin Panitia', NULL),
(2, 'penguji1', 'cc0450240136e91771af507203a03c50b8f20788bce16618bd425855ba5f0a51', 'penguji', 'Penguji Wawancara', NULL),
(3, '25080960001', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Aulia Rahmawati', 1),
(4, '25080960002', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Bagas Prasetyo', 2),
(5, '25080960003', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Citra Maharani', 3),
(6, '24080960011', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Dimas Ardiansyah', 4),
(7, '24080960012', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Eka Putri Lestari', 5),
(8, '23080960021', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Fajar Nugroho', 6),
(9, '25080960007', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Gita Salsabila', 7),
(10, '24080960013', 'd3ad9315b7be5dd53b31a273b3b3aba5defe700808305aa16a3062b76658a791', 'mahasiswa', 'Hafidz Maulana', 8)
ON CONFLICT (id_akun) DO NOTHING;

-- Sinkronisasi ulang sequence IDENTITY agar INSERT berikutnya aman
SELECT setval(pg_get_serial_sequence('penyelenggara', 'id_penyelenggara'), COALESCE((SELECT MAX(id_penyelenggara) FROM penyelenggara), 1), true);
SELECT setval(pg_get_serial_sequence('mahasiswa', 'id_mahasiswa'), COALESCE((SELECT MAX(id_mahasiswa) FROM mahasiswa), 1), true);
SELECT setval(pg_get_serial_sequence('program_rekrutmen', 'id_program'), COALESCE((SELECT MAX(id_program) FROM program_rekrutmen), 1), true);
SELECT setval(pg_get_serial_sequence('divisi', 'id_divisi'), COALESCE((SELECT MAX(id_divisi) FROM divisi), 1), true);
SELECT setval(pg_get_serial_sequence('pendaftaran', 'id_pendaftaran'), COALESCE((SELECT MAX(id_pendaftaran) FROM pendaftaran), 1), true);
SELECT setval(pg_get_serial_sequence('dokumen_pendaftaran', 'id_dokumen'), COALESCE((SELECT MAX(id_dokumen) FROM dokumen_pendaftaran), 1), true);
SELECT setval(pg_get_serial_sequence('hasil_seleksi', 'id_seleksi'), COALESCE((SELECT MAX(id_seleksi) FROM hasil_seleksi), 1), true);
SELECT setval(pg_get_serial_sequence('akun', 'id_akun'), COALESCE((SELECT MAX(id_akun) FROM akun), 1), true);
