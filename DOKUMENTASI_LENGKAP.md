# 📘 Dokumentasi Lengkap — **TukarSkill**
### *Platform Pertukaran Kemampuan Peer-to-Peer Antar Mahasiswa Berbasis PHP & MySQLi*

> **"Tukar Skill. Dapat Skill. Empower Your Future."**  
> **Mata Kuliah:** COSC6050 — Programming for Business *(Final Project Lecture)*  
> **Program Studi:** Computer Science · Universitas Bina Nusantara  
> **Tim Pengembang:** **Kelompok 3**  
> **Versi Dokumen:** 2.0 (Dokumentasi Terpusat & Panduan Lengkap Sistem)

---

## Daftar Isi
1. [Identitas Proyek & Tim Pengembang](#1-identitas-proyek--tim-pengembang)
2. [Latar Belakang, Solusi & Keselarasan SDG](#2-latar-belakang-solusi--keselarasan-sdg)
3. [Arsitektur Aplikasi & Katalog Lengkap File Kode](#3-arsitektur-aplikasi--katalog-lengkap-file-kode)
4. [Alur Kerja Sistem & Arsitektur Database (11 Tabel)](#4-alur-kerja-sistem--arsitektur-database-11-tabel)
5. [Dokumentasi Mendalam Seluruh Fitur & Logika Bisnis](#5-dokumentasi-mendalam-seluruh-fitur--logika-bisnis)
6. [Keamanan Aplikasi & Standar Kode Bersih](#6-keamanan-aplikasi--standar-kode-bersih)
7. [Panduan Instalasi, Menjalankan Lokal & Akun Demo](#7-panduan-instalasi-menjalankan-lokal--akun-demo)
8. [Pemetaan Rubrik Penilaian (100 Poin) & Kesesuaian Soal](#8-pemetaan-rubrik-penilaian-100-poin--kesesuaian-soal)
9. [Tantangan, Pembelajaran & Rencana Pengembangan](#9-tantangan-pembelajaran--rencana-pengembangan)

---

## 1. Identitas Proyek & Tim Pengembang

**TukarSkill** adalah aplikasi web dinamis berbasis **Native PHP 8.2** dan **MySQLi** (tanpa *framework*) yang memfasilitasi mahasiswa lintas jurusan untuk saling bertukar keahlian secara gratis (*peer-to-peer*). Aplikasi ini dirancang dengan prinsip **High Reliability & Zero External CDN Dependencies**, di mana seluruh aset visual SVG, ikonografi, stylesheet, dan skrip interaktif tersimpan secara lokal sehingga 100% andal di lingkungan lokal/offline maupun presentasi kelas.

### Anggota Kelompok 3

| No | Nama Lengkap | NIM | Peran Utama |
|---:|---|---|---|
| 1 | **Rangga Alrasya Nazriel Alamsyah** | `2902691122` | Full-Stack Architect & Backend Engine |
| 2 | **Jennifer Lovinda Tampinongkol** | `2902662860` | UI/UX Designer & Frontend System |
| 3 | **Liftya Muthi Pradipta** | `2902666165` | Creative Asset & Graphic Illustrator |
| 4 | **Lucky Fadlan Kusuma Anggoro** | `2902656750` | Database & Recommendation Algorithm Engineer |
| 5 | **Revano Hartojo** | `2902703734` | Business Logic, QA & SDG Alignment |

---

## 2. Latar Belakang, Solusi & Keselarasan SDG

### Permasalahan Nyata di Lingkungan Kampus
1. **Mahalnya Akses Pelatihan Tambahan**: Mahasiswa sering membutuhkan *skill* praktis di luar kurikulum prodi (misalnya desain Figma, web PHP, Python, atau TOEFL), namun terhambat biaya kursus/les privat berbayar.
2. **Potensi Kolaborasi Lintas Jurusan Belum Terhubung**: Mahasiswa Computer Science jago *coding*, mahasiswa DKV jago ilustrasi, mahasiswa Sastra Inggris fasih TOEFL, namun belum ada wadah terstruktur untuk saling mempertemukan mereka berdasarkan kecocokan jadwal dan kebutuhan timbal balik.
3. **Ketiadaan Bukti Kontribusi Belajar**: Sesi belajar antar teman sering tidak tercatat sebagai portofolio kompetensi yang bisa diverifikasi.

### Kontribusi Nyata terhadap Sustainable Development Goals (SDGs)

| Tujuan SDG | Target Spesifik | Implementasi Nyata di TukarSkill |
|---|---|---|
| **SDG 4 — Quality Education** *(Pilar Utama)* | **Target 4.4 & 4.7** | Menghapus biaya les melalui barter ilmu *peer-to-peer*, menyediakan silabus terstruktur di `ai-planner.php`, serta menerbitkan **Sertifikat Bukti Barter SDG 4** siap cetak (`certificate.php`) lengkap dengan nomor seri & hash verifikasi SHA-256. |
| **SDG 10 — Reduced Inequalities** *(Pendukung)* | **Target 10.2 & 10.3** | Memberikan akses belajar yang setara bagi seluruh mahasiswa tanpa memandang kemampuan finansial melalui sistem **Swap Gratis** dan **Skill Points** (+20 poin bonus awal). |
| **SDG 8 — Decent Work & Economic Growth** *(Pendukung)* | **Target 8.6** | Membantu mahasiswa membangun keahlian teknis lintas disiplin, portofolio mini-project, serta kesiapan kerja sebelum lulus kuliah. |

---

## 3. Arsitektur Aplikasi & Katalog Lengkap File Kode

Seluruh file sumber (`.php`, `.css`, `.js`) ditulis bersih tanpa komentar inline yang menumpuk, sehingga tabel di bawah ini menjadi **referensi tunggal resmi** fungsi setiap file dan folder di dalam proyek.

### A. Struktur Direktori Utama
```text
pfbFinalLec/
├── admin/                  # Modul Panel Administrator (role = 'admin')
├── assets/                 # Stylesheet CSS, Vanilla JS, logo & ilustrasi SVG lokal
├── config/                 # Koneksi MySQLi & safe error handling
├── docs/                   # Proposal, System Design, Diagram Mermaid & backup SQL
├── includes/               # Template reusable (header, footer, auth, helper, icons)
├── tests/                  # Automated Smoke Test Suite (26 skenario uji)
├── uploads/avatars/        # Koleksi avatar SVG & foto profil user
├── docs.sql                # Database dump utama siap impor di phpMyAdmin
└── DOKUMENTASI_LENGKAP.md  # Dokumentasi lengkap seluruh sistem (dokumen ini)
```

### B. Katalog File Inti, Halaman User & Panel Admin

| File | Akses / Role | Fungsi & Tanggung Jawab Utama |
|---|---|---|
| `config/db.php` | Internal | Membuka koneksi MySQLi ke `127.0.0.1:3306` database `tukarskill` dengan timeout 2 detik, charset `utf8mb4`, serta helper `is_db_connected()` dan pesan error ramah jika MySQL/DB belum aktif. |
| `includes/functions.php` | Global | Mengelola `ob_start()` & `session_start()` (aman CLI), helper sanitasi XSS `e()`, flash message (`set_flash()`, `get_flash()`), CSRF (`csrf_token()`, `csrf_field()`, `verify_csrf()`), guard role (`is_logged_in()`, `current_user()`, `is_admin()`, `require_login()`, `require_admin()`), avatar lokal bebas CDN (`user_avatar_url()`, `render_avatar()`), mesin poin & badge (`add_points()`, `check_and_award_badges()`), notifikasi (`add_notification()`, `get_unread_notifications_count()`), dan format tanggal `format_tanggal_id()`. |
| `includes/auth.php` | Global | Menangani auto-login dari cookie `tukarskill_remember` dengan mencocokkan hash SHA-256 token terhadap kolom `users.remember_token` dan memvalidasi `is_active = 1`. |
| `includes/icons.php` | Global | Pustaka vektor SVG in-house (`icon()` & `brand_logo_svg()`) dengan 35+ ikon standar industri bebas CDN. |
| `includes/header.php` | Guest / Member / Admin | Render `<head>`, progress bar scroll (`#scroll-progress`), banner status database, flash toast, dan navbar dinamis sesuai status login & role pengguna. |
| `includes/footer.php` | Guest / Member / Admin | Render showcase komitmen SDG 4/10/8 (grid responsif), tautan cepat, kredit Kelompok 3, tombol floating `#back-to-top`, dan pemanggilan `assets/js/script.js` dengan cache-busting. |
| `index.php` | Guest & Semua | Landing page utama: Hero interaktif dengan chip pasangan barter animasi, bar pencarian skill, kategori populer, 6 penawar skill teratas dari DB, cara kerja, FAQ accordion, dan CTA. |
| `register.php` | Guest | Pendaftaran mahasiswa baru dengan validasi server-side lengkap (Nama ≥ 3 karakter, NIM 10 digit unik, Email valid & unik, Jurusan, Password ≥ 8 karakter + konfirmasi + meter kekuatan password live, persetujuan etika), bcrypt hashing, serta pemberian **+20 Poin** selamat datang & badge **Bibit**. |
| `login.php` | Guest | Autentikasi masuk via **Email atau NIM**, verifikasi `password_verify()`, `session_regenerate_id(true)`, cookie *Ingat Saya* (30 hari), redirect sesuai role, tombol show/hide password, dan tombol *Quick-Fill* akun demo. |
| `logout.php` | Member / Admin | Menghapus `remember_token` di DB, membersihkan cookie `tukarskill_remember`, menghancurkan session dengan aman, dan mengembalikan user ke `index.php`. |
| `dashboard.php` | Member / Admin | Beranda personal mahasiswa: ringkasan poin, tier badge saat ini & progres menuju badge berikutnya, statistik sesi selesai & rating, jadwal sesi `accepted` terdekat, notifikasi request masuk, dan top 3 rekomendasi partner. |
| `discover.php` | Guest & Semua | Pencarian & eksplorasi partner skill menggunakan query `$_GET` dengan filter kata kunci (`q`), kategori (`category`), level (`level`), dan hari tersedia (`day`), plus shortcut keyboard `/` untuk fokus pencarian. |
| `user.php` | Guest & Semua | Profil publik mahasiswa: info jurusan, angkatan, bio, daftar skill `offer` & `want`, jadwal ketersediaan mingguan, rata-rata rating, ulasan komunitas yang tidak disembunyikan, dan tombol ajak barter. |
| `my-skills.php` | Member / Admin | Manajemen CRUD `user_skills` (`offer` & `want` + level + deskripsi) dan CRUD jadwal luang mingguan `availabilities` (hari, jam mulai, jam selesai), sekaligus trigger bonus **+10 Poin Profil Lengkap**. |
| `profile.php` | Member / Admin | Pengaturan profil akun: edit nama, jurusan, angkatan, bio, nomor WhatsApp, upload foto profil (JPG/PNG/WEBP maks. 2 MB) atau pilih avatar SVG lokal, dan ganti password. |
| `skillmatch.php` | Member / Admin | Mesin pencocokan cerdas **SkillMatch™** yang menghitung skor kecocokan 0–100% terhadap seluruh kandidat aktif berdasarkan irisan skill timbal balik, irisan jadwal, dan reputasi rating. |
| `request.php` | Member / Admin | Formulir pengajuan pertukaran (**Swap** skill ↔ skill atau **Poin** 15 poin), validasi saldo & anti-duplikasi request aktif, penahanan 15 poin otomatis, dan kirim notifikasi in-app. |
| `exchanges.php` | Member / Admin | Pusat kelola seluruh transaksi pertukaran dengan tab *Masuk*, *Terkirim*, *Aktif*, dan *Riwayat*; mendukung aksi *Terima*, *Tolak*, dan *Batalkan* (beserta refund otomatis 15 poin jika tipe `points`). |
| `exchange-detail.php` | Member / Admin | Detail lengkap satu sesi pertukaran: stepper status, akses nomor WhatsApp partner (hanya terbuka saat status `accepted`/`completed`), tombol **Konfirmasi Selesai Dua Arah**, link ke AI Planner & Sertifikat SDG 4, serta form ulasan. |
| `review.php` | Member / Admin | Handler `POST` untuk menyimpan rating 1–5 bintang & ulasan setelah sesi `completed`, memperbarui rata-rata rating user, memberi **+5 Poin** untuk pengulas, dan **+10 Poin** tambahan jika penerima mendapat bintang 5. |
| `points.php` | Member / Admin | Dompet Skill Points: menampilkan saldo aktif (`points`), total akumulasi (`total_points`), koleksi badge yang sudah terbuka/terkunci, dan riwayat log `point_transactions`. |
| `leaderboard.php` | Guest & Semua | Peringkat kampus (Podium Top 3 + Top 50 mahasiswa aktif) berdasarkan total poin atau rating tertinggi. |
| `notifications.php` | Member / Admin | Pusat notifikasi in-app untuk request baru, perubahan status barter, perolehan badge, dan ulasan masuk, dengan aksi tandai dibaca. |
| `ai-planner.php` | Member / Admin | **AI Study & Exchange Planner**: menghasilkan silabus menit-per-menit (1, 2, atau 4 sesi @ 90 menit), ide mini-project portofolio, rubrik evaluasi peer-to-peer, dan pemetaan target SDG 4.4. |
| `certificate.php` | Member / Admin | Generator **Sertifikat Resmi SDG 4** siap cetak (`window.print()`) khusus pertukaran berstatus `completed`, dilengkapi nomor sertifikat `TS-SDG4-YYYY-XXXXX` dan kode verifikasi hash SHA-256. |
| `admin/header.php` & `admin/footer.php` | Admin | Template layout khusus administrator dengan proteksi `require_admin()` di baris pertama, navigasi panel admin, SVG icons, dan flash toast. |
| `admin/index.php` | Admin | Dashboard eksekutif admin: KPI total mahasiswa, total admin, total peredaran poin, pertukaran selesai, estimasi jam dampak SDG 4, serta daftar pengguna & transaksi terbaru. |
| `admin/users.php` | Admin | Manajemen pengguna: pencarian, filter role/status, aktivasi/nonaktivasi akun (`is_active`), ubah role (`student`/`admin` dengan proteksi tidak bisa menurunkan diri sendiri), dan penyesuaian poin manual. |
| `admin/categories.php` | Admin | CRUD master kategori keahlian dengan validasi keamanan agar kategori yang masih dipakai oleh skill tidak terhapus sembarangan. |
| `admin/skills.php` | Admin | CRUD master katalog skill lintas kategori lengkap dengan proteksi integritas terhadap data `exchanges`. |
| `admin/reviews.php` | Admin | Moderasi ulasan komunitas: menyembunyikan/menampilkan ulang ulasan (`is_hidden`) atau menghapus ulasan yang melanggar etika, sekaligus menghitung ulang rating partner. |
| `assets/css/style.css` | Publik | Design system lengkap: variabel warna, tipografi, pill navbar glassmorphism, hero konsentris, card skill & bento grid, responsive breakpoints, scroll progress, password strength meter, & scroll-reveal. |
| `assets/js/script.js` | Publik | Interaktivitas Vanilla JS: menu hamburger mobile, accordion FAQ, animasi chip hero, auto-dismiss toast, filter kartu kategori beranda, progress scroll, back-to-top, IntersectionObserver reveal, toggle password, live strength meter, demo quick-fill, dan shortcut `/`. |
| `tests/smoke_test.php` | CLI / QA | Suite pengujian otomatis (26 assertions) untuk memverifikasi aset, koneksi DB, seeder, helper functions, siklus lengkap barter hingga review, dan AI Planner. |

---

## 4. Alur Kerja Sistem & Arsitektur Database (11 Tabel)

### A. Flowchart Siklus Hidup Barter Skill (*End-to-End Flow*)

```mermaid
flowchart TD
    A["Pengunjung (Guest)"] --> B["Beranda / Cari Skill / Profil Publik"]
    A --> C["Register (+20 Poin & Badge Bibit) / Login"]
    C --> D["Dashboard Mahasiswa"]
    D --> E["Lengkapi Bio, Skill Offer/Want & Jadwal (+10 Poin)"]
    E --> F{"Cari Partner"}
    F -->|Filter Manual| G["Discover (GET Filter)"]
    F -->|Rekomendasi Otomatis| H["SkillMatch™ (Skor 0-100%)"]
    G --> I["Kirim Request (Swap Gratis / Poin -15 Ditahan)"]
    H --> I
    I --> J{"Keputusan Partner"}
    J -->|Tolak / Dibatalkan| K["Status Rejected/Cancelled (Refund +15 Poin jika Tipe Poin)"]
    J -->|Terima| L["Status Accepted (WhatsApp Partner Terbuka)"]
    L --> M["Susun Silabus di AI Study Planner & Jalankan Sesi"]
    M --> N["Konfirmasi Selesai oleh Kedua Pihak (Mutual Confirmation)"]
    N --> O["Status Completed (+20 Poin Mengajar & +15 Poin Jika Tipe Poin)"]
    O --> P["Beri Rating & Review (+5 Poin, +10 Poin Jika Bintang 5)"]
    O --> Q["Cetak Sertifikat Resmi SDG 4"]
```

### B. Skema Entity-Relationship (11 Tabel MySQLi InnoDB)

Basis data `tukarskill` ([docs.sql](file:///C:/Users/LENOVO/Downloads/PFB/pfbFinalLec/docs.sql)) terdiri atas 11 tabel relasional dengan *Foreign Key Constraints* dan *Cascading Rules*:

1. **`users`**: Menyimpan akun pengguna (`id`, `name`, `nim` unik, `email` unik, `password` bcrypt, `major`, `batch_year`, `bio`, `photo`, `whatsapp`, `role` enum `'user'|'student'|'admin'`, `points`, `total_points`, `rating`, `profile_bonus_given`, `remember_token`, `is_active`).
2. **`categories`**: Master kategori skill (`id`, `name`, `slug`, `icon`).
3. **`skills`**: Master katalog keahlian yang dikelola admin (`id`, `category_id`, `name`).
4. **`user_skills`**: Relasi keahlian per mahasiswa (`user_id`, `skill_id`, `type` `'offer'|'want'`, `level` `'pemula'|'menengah'|'mahir'`, `description`).
5. **`availabilities`**: Jadwal luang mingguan mahasiswa (`user_id`, `day` `'senin'..'minggu'`, `start_time`, `end_time`).
6. **`exchanges`**: Transaksi barter antar dua mahasiswa (`requester_id`, `receiver_id`, `type` `'swap'|'points'`, `requested_skill_id`, `offered_skill_id`, `points_cost`, `message`, `scheduled_at`, `mode` `'online'|'offline'`, `location`, `status` `'pending'|'accepted'|'rejected'|'cancelled'|'completed'`, `requester_confirmed`, `receiver_confirmed`, `completed_at`).
7. **`reviews`**: Ulasan & rating 1–5 setelah pertukaran selesai (`exchange_id`, `reviewer_id`, `reviewee_id`, `rating`, `comment`, `is_hidden`).
8. **`point_transactions`**: Buku besar riwayat seluruh perubahan poin (`user_id`, `exchange_id`, `amount`, `type`, `description`).
9. **`badges`**: Master tier lencana pertumbuhan (**Bibit** 0, **Tunas** 50, **Pohon** 150, **Mentor** 300).
10. **`user_badges`**: Catatan badge yang telah dibuka oleh setiap mahasiswa.
11. **`notifications`**: Notifikasi in-app (`user_id`, `message`, `link`, `is_read`).

---

## 5. Dokumentasi Mendalam Seluruh Fitur & Logika Bisnis

### F1 — Manajemen Profil Skill & Jadwal Ketersediaan
- Mahasiswa dapat menambah/menghapus skill yang bisa diajarkan (`offer`) maupun ingin dipelajari (`want`) beserta tingkat kemahiran (`pemula`, `menengah`, `mahir`) di `my-skills.php`.
- Mahasiswa menentukan hari dan rentang jam luang (`end_time > start_time`) di luar jam kuliah.
- **Bonus Profil Lengkap**: Begitu mahasiswa mengisi bio, memiliki minimal 1 skill `offer`, dan minimal 1 skill `want`, sistem otomatis memberikan **+10 Poin** (satu kali per akun, dikontrol flag `profile_bonus_given`).

### F2 — Discover & Pencarian Cerdas (`GET`)
- Pengunjung maupun member dapat menyaring penawar skill berdasarkan **kata kunci** (mencocokkan nama skill, nama mahasiswa, atau bio), **kategori**, **level keahlian**, dan **hari tersedia**.
- Dilengkapi UX tambahan: tekan tombol `/` di keyboard untuk langsung mengarahkan kursor ke kotak pencarian.

### F3 — Algoritma Rekomendasi **SkillMatch™** (Skor 0–100%)
Diimplementasikan di `skillmatch.php` untuk memberi peringkat partner paling cocok secara otomatis:

$$\text{Skor Kecocokan} = \min\big(100,\; S_{\text{dapat}} + S_{\text{beri}} + S_{\text{jadwal}} + S_{\text{reputasi}}\big)$$

Rincian bobot perhitungan di kode:
- **+40 Poin (`$intersection_get`)**: Kandidat menawarkan skill yang sedang dicari user (`want`).
- **+30 Poin (`$intersection_give`)**: Kandidat membutuhkan skill yang dikuasai user (`offer`) — menandakan *Perfect Mutual Swap*!
- **+15 Poin (`$has_schedule_overlap`)**: Terdapat irisan hari dan jam luang (`cand.start_time < my.end_time && cand.end_time > my.start_time`).
- **0–15 Poin (`$reputation_pts`)**: Proporsional terhadap rating ulasan kandidat (`round(15 * (avg_rating / 5.0))`).

### F4 — Sistem Pengajuan Barter & Konfirmasi Dua Arah
Terdapat 2 metode transaksi pada `request.php`:
1. **Barter Murni (`swap`)**: 100% gratis, saling mengajarkan 1 keahlian timbal balik.
2. **Skill Points (`points`)**: Belajar satu arah dengan biaya **15 Poin**. Saat request dikirim, 15 poin langsung ditahan (`add_points(..., -15, 'points_spent', ...)`). Jika receiver menolak atau request dibatalkan sebelum selesai, **15 poin otomatis dikembalikan** (`refund`).

Aturan integritas pertukaran:
- Tidak bisa mengajukan request ke diri sendiri dan tidak boleh ada duplikasi request aktif (`pending`/`accepted`) untuk kombinasi partner & skill yang sama.
- Nomor WhatsApp partner dirahasiakan dan **baru ditampilkan** setelah status menjadi `accepted` (`exchange-detail.php`).
- Sesi hanya berpindah ke status `completed` apabila **keduanya** (`requester_confirmed = 1` dan `receiver_confirmed = 1`) menekan tombol konfirmasi selesai.

### F5 & F6 — Ekonomi Poin, Reputasi, Badge & Leaderboard

| Kejadian / Aktivitas | Perubahan Poin | Dampak pada `total_points` |
|---|---|---|
| Registrasi akun baru (`register.php`) | **+20 Poin** | Bertambah (+20) |
| Profil lengkap pertama kali (`my-skills.php`) | **+10 Poin** | Bertambah (+10) |
| Menyelesaikan sesi mengajar (`exchange-detail.php`) | **+20 Poin** | Bertambah (+20) |
| Menerima pembayaran sesi tipe Poin (`exchange-detail.php`) | **+15 Poin** | Bertambah (+15) |
| Menulis ulasan untuk partner (`review.php`) | **+5 Poin** | Bertambah (+5) |
| Menerima ulasan **5 bintang** (`review.php`) | **+10 Poin** | Bertambah (+10) |
| Mengirim request tipe Poin / Refund batal (`request.php`, `exchanges.php`) | **−15 / +15 Poin** | `total_points` tidak turun saat belanja poin |

**Sistem Tier Badge (Ditentukan dari `total_points` sehingga badge tidak pernah hilang saat saldo dibelanjakan):**
- 🌱 **Bibit** (`0` poin) · 🌿 **Tunas** (`50` poin) · 🌳 **Pohon** (`150` poin) · 🏆 **Mentor** (`300` poin)

### F7 & Fitur Inovatif — Panel Admin, AI Study Planner & Sertifikat SDG 4
- **Panel Admin (`admin/`)**: KPI SDG 4 real-time, kontrol aktivasi/role user, master kategori & katalog skill, serta moderasi ulasan.
- **AI Study & Exchange Planner (`ai-planner.php`)**: Menyusun silabus sesi 90 menit hingga 4 sesi intensif, rekomendasi studi kasus portofolio sesuai level, dan rubrik penilaian antar mahasiswa.
- **Sertifikat Bukti Barter SDG 4 (`certificate.php`)**: Dokumen siap cetak dengan nomor seri resmi `TS-SDG4-YYYY-XXXXX`, tanda tangan digital pengelola, dan kode verifikasi SHA-256.

---

## 6. Keamanan Aplikasi & Standar Kode Bersih

1. **Pencegahan SQL Injection**: Seluruh input pengguna pada query autentikasi, registrasi, pencarian, request, review, dan CRUD admin menggunakan *MySQLi Prepared Statements* (`$conn->prepare()` + `bind_param()`).
2. **Pencegahan Cross-Site Scripting (XSS)**: Seluruh output dinamis yang berasal dari user atau database di-escape menggunakan fungsi `e()` (`htmlspecialchars((string)($string ?? ''), ENT_QUOTES, 'UTF-8')`).
3. **Proteksi CSRF**: Setiap form `POST` menyisipkan `csrf_field()` dan divalidasi di server via `verify_csrf()` menggunakan `hash_equals()`.
4. **Keamanan Kredensial & Sesi**:
   - Password di-hash dengan `password_hash(..., PASSWORD_BCRYPT)` dan diverifikasi dengan `password_verify()`.
   - `session_regenerate_id(true)` dipanggil saat login berhasil untuk mencegah *session fixation*.
   - Cookie *Ingat Saya* menyimpan token acak 32-byte (`bin2hex(random_bytes(32))`) dengan flag `HttpOnly` dan disimpan sebagai hash SHA-256 di database.
5. **Kontrol Akses Berbasis Role**: `require_login()` membatasi halaman member dari Guest, dan `require_admin()` membatasi seluruh modul `/admin/` hanya untuk role `admin`.

---

## 7. Panduan Instalasi, Menjalankan Lokal & Akun Demo

### Langkah Instalasi di XAMPP
1. Pastikan folder proyek berada di direktori kerja (misal `C:\xampp\htdocs\pfbFinalLec` atau folder proyek saat ini).
2. Jalankan **Apache** dan **MySQL** melalui **XAMPP Control Panel**.
3. Buka `http://localhost/phpmyadmin`, buat database bernama **`tukarskill`**, lalu impor file [docs.sql](file:///C:/Users/LENOVO/Downloads/PFB/pfbFinalLec/docs.sql).
4. Pastikan konfigurasi di [config/db.php](file:///C:/Users/LENOVO/Downloads/PFB/pfbFinalLec/config/db.php) sesuai (`host: 127.0.0.1`, `user: root`, `pass: ''`, `db: tukarskill`, `port: 3306`).
5. Akses melalui Apache (`http://localhost/pfbFinalLec`) atau jalankan server PHP bawaan:
   ```powershell
   php -S 127.0.0.1:8080 -t "c:\Users\LENOVO\Downloads\PFB\pfbFinalLec"
   ```

### Daftar Akun Uji Coba Demo (Seeder)
*Di halaman `login.php`, tersedia tombol **Isi Akun Mahasiswa** dan **Isi Akun Admin** untuk pengisian otomatis saat presentasi.*

| Role | Email Login | NIM | Password | Keahlian Utama |
|---|---|---|---|---|
| **Mahasiswa** | `rangga.alrasya@binus.ac.id` | `2902691122` | `password123` | Web Development (PHP & MySQL) |
| **Mahasiswa** | `jennifer.lovinda@binus.ac.id` | `2902662860` | `password123` | UI/UX Design (Figma) |
| **Mahasiswa** | `liftya.muthi@binus.ac.id` | `2902666165` | `password123` | Ilustrasi & Desain Grafis |
| **Mahasiswa** | `lucky.fadlan@binus.ac.id` | `2902656750` | `password123` | Python & Analisis Data |
| **Mahasiswa** | `revano.hartojo@binus.ac.id` | `2902703734` | `password123` | Akuntansi & Bisnis UMKM |
| **Administrator** | `admin@tukarskill.id` | — | `admin123` | Akses penuh `/admin/` |

### Menjalankan Pengujian Otomatis (*Smoke Test*)
```powershell
php tests/smoke_test.php
```
Memverifikasi struktur file & aset lokal, koneksi DB, data seeder, helper functions, simulasi siklus penuh barter hingga ulasan (beserta pembersihan data uji), dan engine AI Planner.

---

## 8. Pemetaan Rubrik Penilaian (100 Poin) & Kesesuaian Soal

Mengacu pada [Final Project Presentation.pptx](file:///C:/Users/LENOVO/Downloads/PFB/Final%20Project%20Presentation.pptx) (Slide 7–15) dan [COSC6050 - Material and Criteria PRY.pdf](file:///C:/Users/LENOVO/Downloads/PFB/COSC6050%20-%20Material%20and%20Criteria%20PRY.pdf):

| Aspek Evaluasi | Bobot | Bukti Pemenuhan di TukarSkill |
|---|---:|---|
| **Functional Requirements Met** | 25 pts | Registrasi + validasi server-side, Login + session & cookie, Dashboard Mahasiswa & Admin, 7+ fitur inti CRUD lengkap (`my-skills.php`, `discover.php`, `skillmatch.php`, `request.php`, `exchanges.php`, `review.php`, `admin/*`). |
| **Technical Implementation (PHP/MySQLi)** | 20 pts | 100% Native PHP 8.2 + MySQLi prepared statements, relasi 11 tabel InnoDB, transaksi poin atomik, dan proteksi CSRF/XSS/bcrypt. |
| **UI/UX Design** | 10 pts | Custom design system responsif, navbar pill glassmorphism, progress scroll, tombol back-to-top, show/hide password, live strength meter, dan zero external CDN. |
| **SDG Relevance & Impact** | 10 pts | Fokus SDG 4 (Target 4.4 & 4.7), SDG 10, & SDG 8 lengkap dengan metrik jam dampak di Admin Dashboard dan Sertifikat SDG 4 siap cetak. |
| **Code Quality & Structure** | 10 pts | Pemisahan modular `/config`, `/includes`, `/admin`, `/assets`, `/docs`, `/tests`, kode bersih bebas error (`php -l` 0 error), dan dokumentasi terpusat. |
| **Innovation / Creativity** | 10 pts | Mesin pencocokan **SkillMatch™** (0–100%), sistem ekonomi poin & tier badge, **AI Study Planner**, dan **Sertifikat SDG 4** dengan hash verifikasi. |
| **Final Report & System Design** | 10 pts | Proposal (`docs/project-proposal.md`), System Design (`docs/system-design.md`), Diagram (`docs/diagrams.html`), SQL dump (`docs.sql`), & `DOKUMENTASI_LENGKAP.md`. |
| **Presentation & Demo** | 5 pts | Akun seeder siap pakai + tombol *Quick-Fill* di `login.php` dan `tests/smoke_test.php` (26/26 pass). |

---

## 9. Tantangan, Pembelajaran & Rencana Pengembangan

### Tantangan Teknis & Solusi yang Diterapkan
1. **Keandalan Demonstrasi Offline**: Pada pengujian kelas/kampus, koneksi internet sering tidak stabil. *Solusi:* Menghilangkan ketergantungan CDN eksternal (termasuk ikon dan avatar) dengan membangun pustaka SVG lokal (`includes/icons.php`) serta fallback avatar inisial CSS.
2. **Integritas Ekonomi Poin & Penipuan Sesi**: Mencegah saldo poin minus atau klaim selesai sepihak. *Solusi:* Sistem menahan 15 poin saat pengajuan, melakukan *refund* otomatis jika ditolak/dibatalkan, memisahkan `points` (saldo belanja) dari `total_points` (penentu badge), dan menerapkan *mutual confirmation* sebelum poin mengajar dicairkan.
3. **Kompatibilitas Role Legacy & Baru**: Menyelaraskan query antara role `'user'` dan `'student'` di seluruh modul leaderboard, SkillMatch, dan filter pengguna admin (`role IN ('user', 'student')`).

### Pembelajaran Tim (*Key Learnings*)
- Merancang relasi tabel ternormalisasi di MySQLi dan menjaga konsistensi antar status transaksi (`pending` → `accepted` → `completed`).
- Pentingnya *input validation* ganda (atribut HTML + validasi PHP server-side) serta perlindungan keamanan dasar web (*Prepared Statements*, CSRF, XSS escaping, Bcrypt).
- Membangun antarmuka modern yang tetap ringan dan responsif murni dengan CSS3 dan Vanilla JavaScript.

### Rencana Pengembangan Lanjutan (*Future Roadmap*)
- Integrasi real-time chat internal sebagai pelengkap koordinasi WhatsApp.
- Integrasi LLM API opsional pada `ai-planner.php` untuk kustomisasi silabus dinamis berbasis riwayat belajar user.
- Export transkrip aktivitas *peer-teaching* dalam format PDF kolektif per semester.
