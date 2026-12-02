# Resize Foto

Aplikasi web untuk memperkecil banyak foto sekaligus di iPhone. Ukuran bisa diatur dalam piksel (lebar × tinggi), persen, atau sisi terpanjang. Semua foto diproses di perangkat dan tidak diunggah ke server.

## Cara pakai di iPhone

1. Buka link GitHub Pages proyek ini di **Safari**.
2. Ketuk tombol Bagikan → **Tambah ke Layar Utama**.
3. Buka dari ikon di Layar Utama, pilih foto, atur ukuran, lalu ketuk **Resize**.
4. Ketuk **Simpan semua ke Foto** untuk menyimpan hasil langsung ke galeri.

## Struktur

- `resize-foto.html`: sumber halaman.
- `build.sh`: membuat `docs/index.html` (versi mandiri dengan ikon dan pengaturan Layar Utama).
- `docs/`: folder yang diterbitkan GitHub Pages.

Setelah mengubah `resize-foto.html`, jalankan `./build.sh`, lalu commit dan push.
