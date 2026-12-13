# Project Proposal — TukarSkill

> **Platform Pertukaran Kemampuan Antar Mahasiswa (*Peer-to-Peer Skill Barter*)**  
> Mata Kuliah: **COSC6050 — Programming for Business**  
> Kelompok: **Kelompok 3** · Jurusan Computer Science, Universitas Bina Nusantara

---

## 1. Informasi Tim (Kelompok 3)

| No | Nama Lengkap | NIM | Peran |
|---|---|---|---|
| 1 | **Rangga Alrasya Nazriel Alamsyah** | `2902691122` | Full-Stack Architect & Backend Engine |
| 2 | **Jennifer Lovinda Tampinongkol** | `2902662860` | UI/UX Designer & Frontend System |
| 3 | **Liftya Muthi Pradipta** | `2902666165` | Creative Asset & Graphic Illustrator |
| 4 | **Lucky Fadlan Kusuma Anggoro** | `2902656750` | Database & Recommendation Algorithm Engineer |
| 5 | **Revano Hartojo** | `2902703734` | Business Logic, QA & SDG Alignment |

---

## 2. Executive Summary

**TukarSkill** (*"Tukar Skill. Dapat Skill."*) adalah aplikasi web dinamis berbasis PHP & MySQLi yang mempertemukan mahasiswa lintas jurusan untuk saling bertukar keahlian secara gratis (*peer-to-peer*). Alih-alih membayar biaya kursus atau les privat yang mahal, mahasiswa dapat mengajarkan kemampuan yang sudah dikuasai (misalnya Pemrograman Web, Desain UI/UX, Bahasa Asing, atau Akuntansi) untuk mempelajari kemampuan baru dari sesama rekan kampus.

---

## 3. Problem Statement & Solusi

### Latar Belakang Masalah
1. **Hambatan Biaya Belajar**: Banyak mahasiswa ingin mempelajari *skill* praktis di luar kurikulum prodi masing-masing (seperti *coding*, desain grafis, atau persiapan TOEFL), namun terkendala biaya kursus berbayar.
2. **Kurangnya Ekosistem Kolaborasi Lintas Jurusan**: Mahasiswa memiliki keahlian beragam sesuai jurusannya, tetapi belum memiliki platform terstruktur untuk menemukan partner belajar yang saling melengkapi dan memiliki jadwal luang yang cocok.
3. **Kurangnya Bukti Pembelajaran Non-Formal**: Aktivitas *peer mentoring* di kampus jarang terdokumentasi sebagai portofolio yang terverifikasi.

### Solusi TukarSkill
- Menyediakan sistem **Barter Murni (Swap Skill ↔ Skill)** dan **Skill Points (15 Poin)** bagi sesi belajar satu arah.
- Menghadirkan algoritma pencocokan otomatis **SkillMatch™** (skor 0–100%) berdasarkan kecocokan keahlian timbal balik, irisan jadwal mingguan, dan reputasi komunitas.
- Menghasilkan **Sertifikat Bukti Barter SDG 4** siap cetak setelah kedua pihak mengonfirmasi penyelesaian sesi.

---

## 4. Keselarasan Sustainable Development Goals (SDG Alignment)

| SDG | Target | Kontribusi Nyata TukarSkill |
|---|---|---|
| **SDG 4 — Quality Education** *(Utama)* | **Target 4.4 & 4.7** | Meningkatkan penguasaan keterampilan teknis dan kejuruan mahasiswa melalui pembelajaran kolaboratif *peer-to-peer* tanpa hambatan biaya, lengkap dengan AI Study Planner dan Sertifikat SDG 4 (`certificate.php`). |
| **SDG 10 — Reduced Inequalities** *(Pendukung)* | **Target 10.2 & 10.3** | Memberikan akses pendidikan tambahan yang setara bagi seluruh mahasiswa tanpa memandang latar belakang ekonomi melalui ekonomi poin dan barter 100% gratis. |
| **SDG 8 — Decent Work & Economic Growth** *(Pendukung)* | **Target 8.6** | Membantu mahasiswa membangun kompetensi kerja lintas disiplin (desain, pemrograman, analisis data, bisnis) dan portofolio siap kerja sebelum lulus kuliah. |

---

## 5. Daftar Fitur Utama (Core Features)

TukarSkill memenuhi dan melampaui syarat minimum 5 fitur inti:

1. **Autentikasi, Validasi & Session/Cookie (`register.php`, `login.php`, `logout.php`, `includes/auth.php`)**
   - Registrasi dengan validasi server-side (NIM 10 digit unik, email unik, password min. 8 karakter + konfirmasi, hashing `bcrypt`, bonus +20 poin).
   - Login dengan Email/NIM, CSRF protection, `session_regenerate_id(true)`, dan fitur *"Ingat Saya"* berbasis cookie token ter-hash SHA-256 selama 30 hari.
2. **Skill Profile & Jadwal Ketersediaan (`my-skills.php`, `profile.php`, `user.php`)**
   - CRUD keahlian yang ditawarkan (`offer`) dan ingin dipelajari (`want`) beserta level (`pemula`, `menengah`, `mahir`) dan jadwal mingguan (`availabilities`).
   - Pengaturan profil, bio, avatar lokal SVG / upload foto, dan privasi nomor WhatsApp (baru terbuka saat status pertukaran `accepted`).
3. **Discover & Pencarian Lintas Jurusan (`discover.php`)**
   - Pencarian mahasiswa dan keahlian dengan filter `$_GET` berdasarkan kata kunci, kategori, level, dan hari tersedia.
4. **Algoritma Rekomendasi SkillMatch™ (`skillmatch.php`)**
   - Menghitung skor kecocokan 0–100% dari irisan skill timbal balik (*mutual swap*), kesamaan hari & jam luang, serta rating ulasan.
5. **Manajemen Pertukaran & Verifikasi Dua Arah (`request.php`, `exchanges.php`, `exchange-detail.php`)**
   - Pengajuan proposal barter (*Swap* atau *Poin*), mekanisme penahanan/refund 15 poin, terima/tolak/batalkan, dan konfirmasi selesai dua arah (*mutual confirmation*).
6. **Sistem Reputasi, Poin, Badge & Leaderboard (`review.php`, `points.php`, `leaderboard.php`)**
   - Ulasan 1–5 bintang (CRUD review), log `point_transactions`, pembukaan badge otomatis (**Bibit → Tunas → Pohon → Mentor**), dan peringkat kampus.
7. **AI Study & Exchange Planner + Sertifikat SDG 4 (`ai-planner.php`, `certificate.php`)**
   - Generator silabus belajar terstruktur menit-per-menit, rekomendasi mini-project, rubrik evaluasi peer-to-peer, serta sertifikat PDF/cetak bertanda tangan digital.
8. **Panel Administrator (`admin/`)**
   - Dashboard KPI SDG 4 (`admin/index.php`), manajemen status & role pengguna (`admin/users.php`), CRUD kategori (`admin/categories.php`) dan katalog skill (`admin/skills.php`), serta moderasi ulasan (`admin/reviews.php`).

---

## 6. Arsitektur Teknis & Keamanan

- **Frontend**: HTML5, CSS3 (Custom Design System tanpa framework eksternal), Vanilla JavaScript (`assets/js/script.js`).
- **Backend**: Native PHP 8.2 prosedural-modular (tanpa framework).
- **Database**: MySQL / MariaDB menggunakan ekstensi **MySQLi** (`config/db.php`) dengan relasi *Foreign Key* pada skema `docs.sql` / `docs/tukarskill.sql`.
- **Struktur Direktori**: Terorganisir rapi (`/admin`, `/assets`, `/config`, `/docs`, `/includes`, `/tests`, `/uploads`).
- **Reusable Includes**: `includes/header.php`, `includes/footer.php`, `includes/auth.php`, `includes/functions.php`, `includes/icons.php`, `config/db.php`, `admin/header.php`, `admin/footer.php`.
- **Secure Coding Practices**:
  - Pencegahan SQL Injection dengan *Prepared Statements* (`$conn->prepare` + `bind_param`).
  - Pencegahan XSS dengan helper `e()` (`htmlspecialchars(..., ENT_QUOTES, 'UTF-8')`).
  - Proteksi CSRF token pada seluruh form `POST` (`csrf_field()` / `verify_csrf()`).
  - Password hashing menggunakan `password_hash(..., PASSWORD_BCRYPT)` dan `password_verify()`.
  - **100% Zero External CDN Dependencies**: Seluruh ikon SVG (`includes/icons.php`), ilustrasi, dan avatar tersimpan lokal agar andal saat pengujian offline.

---

## 7. Pemetaan terhadap Kriteria Penilaian (Total 100 Poin)

| Aspek Penilaian | Bobot | Implementasi di TukarSkill |
|---|---|---|
| **Functional Requirements Met** | 25 pts | Register + validasi, Login + session/cookie, Dashboard Mahasiswa & Admin, 7+ fitur inti CRUD lengkap |
| **Technical Implementation (PHP/MySQLi)** | 20 pts | Native PHP 8.2 + MySQLi prepared statements, relasi 11 tabel, transaksi poin & konfirmasi dua arah |
| **UI/UX Design** | 10 pts | Custom responsive design system, dark/light contrast, progress scroll, password strength meter, toast & drawer |
| **SDG Relevance & Impact** | 10 pts | Fokus SDG 4 (Target 4.4 & 4.7), SDG 10, SDG 8, lengkap dengan Sertifikat SDG 4 & KPI jam dampak |
| **Code Quality & Structure** | 10 pts | Struktur folder modular (`/includes`, `/config`, `/admin`, `/assets`, `/docs`, `/tests`), helper terpusat |
| **Innovation / Creativity** | 10 pts | Algoritma SkillMatch™ (0–100%), Ekonomi Poin & Badge, AI Study Planner, Sertifikat SDG 4 siap cetak |
| **Final Report & System Design** | 10 pts | `docs/project-proposal.md`, `docs/system-design.md`, `docs/diagrams.html`, `docs.sql`, `README.md` |
| **Presentation & Demo** | 5 pts | Akun demo ter-seed (`login.php` quick-fill), `tests/smoke_test.php`, dan panduan instalasi XAMPP |
