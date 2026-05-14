# Cafeture

Cafeture adalah aplikasi Point of Sale untuk cafe berbasis Ruby on Rails 8. Aplikasi ini menyediakan dashboard operasional, manajemen produk, transaksi kasir, riwayat order, laporan sederhana, dan pengelolaan stok.

## Fitur Utama

- Authentication dengan role Admin dan Cashier
- Dashboard transaksi, pendapatan, jumlah produk, dan stok rendah
- Manajemen produk dan stok
- POS checkout dengan perhitungan subtotal dan total otomatis
- Metode pembayaran cash dan QRIS
- Riwayat transaksi dengan detail struk
- Filter transaksi berdasarkan tanggal
- Laporan sederhana untuk admin
- Pengurangan stok otomatis setelah checkout
- Tampilan responsif untuk desktop dan mobile

## Hak Akses

Admin:

- Mengakses dashboard
- Menggunakan POS
- Mengelola produk dan stok
- Melihat riwayat transaksi
- Melihat laporan

Cashier:

- Mengakses dashboard
- Menggunakan POS
- Melihat daftar produk
- Melihat riwayat transaksi

## Akun Default

Gunakan akun berikut setelah database di-seed:

```text
Admin
Email: admin@cafeture.test
Password: password

Cashier
Email: cashier@cafeture.test
Password: password
```

## Menjalankan Project Dengan Docker

Cara ini direkomendasikan karena tidak perlu install Ruby dan PostgreSQL secara manual.

### 1. Buka Docker Desktop

Pastikan Docker Desktop sudah running.

### 2. Masuk ke folder project

Jika folder project berada di Documents:

```powershell
cd "C:\Users\majan\Documents\Cafeture"
```

### 3. Jalankan container

```powershell
docker compose up --build
```

Biarkan terminal ini tetap terbuka selama aplikasi digunakan.

### 4. Isi data awal

Buka terminal baru, masuk ke folder project yang sama, lalu jalankan:

```powershell
docker compose run --rm web ruby bin/rails db:seed
```

### 5. Buka aplikasi

Buka browser:

```text
http://localhost:3000
```

## Menjalankan Project Setelah Setup Pertama

Untuk menjalankan aplikasi lagi di hari berikutnya:

```powershell
cd "C:\Users\majan\Documents\Cafeture"
docker compose up
```

## Menghentikan Aplikasi

Tekan `Ctrl + C` pada terminal yang menjalankan `docker compose up`.

Jika ingin menghentikan semua container:

```powershell
docker compose down
```

## Memindahkan Folder Project

Sebelum memindahkan folder project ke lokasi lain, hentikan container terlebih dahulu:

```powershell
docker compose down
```

Setelah itu pindahkan folder `Cafeture` melalui File Explorer, lalu masuk ke lokasi baru lewat terminal.

Contoh jika dipindahkan ke `D:\Projects\Cafeture`:

```powershell
cd "D:\Projects\Cafeture"
docker compose up
```

Jika lokasi folder berubah, pastikan setiap command dijalankan dari folder `Cafeture` yang baru.

## Reset Database

Gunakan perintah ini jika ingin menghapus data transaksi dan mengisi ulang data awal:

```powershell
docker compose run --rm web ruby bin/rails db:drop db:create db:migrate db:seed
```

## Struktur Teknologi

- Ruby on Rails 8
- PostgreSQL
- Devise
- Hotwire
- TailwindCSS
- Docker

## Struktur Folder Utama

```text
app/controllers   Controller untuk dashboard, produk, transaksi, dan laporan
app/models        Model database dan validasi data
app/services      Business logic checkout transaksi
app/views         Tampilan halaman aplikasi
app/javascript    JavaScript untuk interaksi POS
app/assets        File CSS dan hasil build Tailwind
config            Konfigurasi Rails, routes, database, dan security
db                Migration, schema, dan seed data
public            File publik seperti icon, manifest, dan gambar produk
```
