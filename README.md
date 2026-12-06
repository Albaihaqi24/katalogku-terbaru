# KatalogKu

Aplikasi Flutter untuk menjelajahi produk dari REST API DummyJSON, menyimpan favorit, mengelola keranjang, dan melakukan checkout lokal.

## Fitur

- Layar pembuka dengan gradasi oranye, animasi, dan tombol **Mulai jelajah**. Katalog terbuka setelah tombol ditekan.
- Katalog produk dengan gambar, harga rupiah, kategori, penilaian, merek, dan stok.
- Pencarian, filter kategori, dan pengurutan berdasarkan harga atau penilaian.
- Halaman kategori dengan jumlah produk dan total stok dari data katalog yang sudah dimuat.
- Detail produk, daftar favorit, serta keranjang dengan pengaturan jumlah sesuai stok.
- Tombol **Checkout** mengosongkan keranjang dan menampilkan **Berhasil di-checkout**. Favorit tetap tersimpan dan badge jumlah barang diperbarui.
- Penanganan loading, data kosong, kegagalan API, dan muat ulang.
- Bahasa Indonesia serta tata letak yang menyesuaikan lebar layar.

## Menjalankan

Gunakan Flutter 3.38.0 atau lebih baru dengan Dart 3.10.0 atau lebih baru.

```sh
git clone https://github.com/Albaihaqi24/katalogku-terbaru.git
cd katalogku-terbaru
flutter pub get
flutter run -d chrome
```

Untuk server web lokal:

```sh
flutter run -d web-server --web-hostname 127.0.0.1 --web-port 5173
```

Buka http://127.0.0.1:5173. Untuk Android, hubungkan perangkat atau jalankan emulator, lalu gunakan `flutter run`.

## Pengujian

```sh
flutter test
dart analyze --fatal-infos
```

Pengujian mencakup layanan API, model, pencarian/filter/pengurutan, kategori, favorit, keranjang, layar pembuka, checkout, dan tata letak layar kecil. Pengujian jaringan memakai `MockClient`.

## Struktur

- `lib/main.dart`: tema dan navigasi utama.
- `lib/screens/`: pembuka, katalog, kategori, detail, dan koleksi.
- `lib/controllers/`: status favorit dan keranjang bersama.
- `lib/services/`: pengambilan dan validasi data API.
- `lib/models/`, `lib/utils/`, `lib/localization/`, `lib/widgets/`: model dan komponen pendukung.
- `test/`: pengujian unit dan widget.

## Data dan batasan

Sumber produk: https://dummyjson.com/products?limit=0.

Harga tampilan adalah harga demonstrasi dari harga API dikalikan 16.000 dan 0,1. Favorit serta keranjang disimpan di memori dan hilang ketika aplikasi dimulai ulang. Checkout merupakan aksi lokal tanpa transaksi pembayaran, pembuatan pesanan, atau reservasi stok pada server. Data produk dan gambar memerlukan internet.

Endpoint dapat diganti dengan `--dart-define=API_URL=https://alamat-api/products` jika skema respons tetap sesuai model proyek.

Laporan dan berkas pengumpulan disimpan terpisah dari kode sumber.

## Pengembang

Ahmad Harits Albaihaqi — NIM 240605110177

Program Studi Teknik Informatika, Fakultas Sains dan Teknologi, Universitas Islam Negeri Maulana Malik Ibrahim Malang.
