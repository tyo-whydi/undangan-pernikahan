# Tiyo & Miftahul — Wedding Invitation

## Isi project
- `index.html` — undangan publik
- `admin.html` — dashboard admin
- `assets/config.js` — konfigurasi Supabase
- `supabase-setup.sql` — tabel, RLS, dan bucket storage

## 1. Siapkan Supabase
1. Buat project di https://supabase.com
2. Buka SQL Editor, jalankan seluruh isi `supabase-setup.sql`.
3. Buka Project Settings > API, salin Project URL dan anon/public key.
4. Isi `assets/config.js`:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
   Jangan gunakan `service_role` key di frontend.
5. Buka Authentication > Providers > Email. Aktifkan Email/Password.
6. Authentication > Users > Add user, buat email dan password admin.
7. Untuk produksi, nonaktifkan public signups (Authentication > Settings > User Signups).

## 2. Deploy ke GitHub Pages
1. Buat repository GitHub, misalnya `undangan-tiyo-miftahul`.
2. Upload seluruh isi folder project (index.html, admin.html, assets, SQL, README).
3. Repository > Settings > Pages.
4. Pilih Deploy from a branch, branch `main`, folder `/ (root)`, lalu Save.
5. Aktifkan HTTPS setelah URL Pages tersedia.

## 3. Akses
- Undangan: `https://USERNAME.github.io/REPOSITORY/`
- Admin: `https://USERNAME.github.io/REPOSITORY/admin.html`

## 4. Catatan penting dan batasan versi awal
- Login admin, pengaturan konten, upload foto/musik, tamu, RSVP, dan moderasi guestbook tersambung ke Supabase.
- Link tamu memakai parameter `?to=Nama%20Tamu`.
- Jangan publikasikan `service_role` key.
- Dashboard belum menyediakan penghapusan/replace otomatis file media lama; file lama di Storage dapat dibersihkan manual.
- Form guestbook publik belum ditambahkan ke halaman undangan ini; tabel dan moderasi admin sudah disiapkan. RSVP dan ucapan perlu rate limiting/CAPTCHA sebelum dibuka ke publik luas.
- Pengaturan tanggal/jam, alamat dan tema sudah disimpan; sebagian tampilan undangan saat ini masih menggunakan teks statis. Lakukan penyesuaian lanjutan pada binding bagian terkait bila ingin semua elemen visual ikut berubah langsung.
- Supabase free tier memiliki kuota dan batas ukuran file. Periksa batas terbaru pada dashboard Supabase.
