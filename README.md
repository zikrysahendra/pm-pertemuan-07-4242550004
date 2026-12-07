# TaskMate — Aplikasi Pencatat Tugas Kuliah

TaskMate merupakan aplikasi Flutter untuk membantu mahasiswa mencatat, mengelola, dan memantau penyelesaian tugas perkuliahan. Aplikasi ini menggunakan Provider untuk pengelolaan shared state dan setState untuk local state.

## 1. Identitas

- **Nama:** M. Zikry Sahendra Chan
- **NIM:** 4242550004
- **Kelas:** PSIK - 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 7

## 2. Fitur Aplikasi

- Menambahkan tugas berdasarkan judul, mata kuliah, dan tenggat.
- Menampilkan daftar tugas kuliah.
- Memfilter tugas berdasarkan kategori Semua, Aktif, dan Selesai.
- Menandai tugas sebagai selesai atau aktif kembali.
- Menghapus tugas yang tidak diperlukan.
- Menampilkan statistik total tugas, jumlah selesai, jumlah aktif, dan persentase penyelesaian.
- Menampilkan badge jumlah tugas aktif pada navigasi.

## 3. Struktur Proyek

```text
tugas_rutin_7_pencatat_tugas/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── tugas_kuliah.dart
│   ├── providers/
│   │   └── tugas_provider.dart
│   ├── router/
│   │   └── app_router.dart
│   ├── screens/
│   │   ├── kerangka_aplikasi.dart
│   │   ├── halaman_daftar_tugas.dart
│   │   ├── halaman_form_tugas.dart
│   │   └── halaman_statistik.dart
│   └── widgets/
│       └── kartu_tugas.dart
├── test/
│   ├── tugas_provider_test.dart
│   └── widget_test.dart
├── screenshots/
├── pubspec.yaml
└── README.md
```

## 4. Screenshot Aplikasi

### Halaman Daftar Tugas

![Halaman Daftar Tugas](screenshots/daftar-tugas.png)

### Halaman Form Tambah Tugas

![Halaman Form Tambah Tugas](screenshots/form-tambah-tugas.png)

### Halaman Statistik

![Halaman Statistik](screenshots/halaman-statistik.png)

## 5. Diagram Pembagian State

Diagram berikut menggambarkan pembagian shared state dan local state pada aplikasi TaskMate.

```mermaid
flowchart TD
    A["TaskMateApp"] --> B["ChangeNotifierProvider"]
    B --> C["TugasProvider<br/>SHARED STATE"]

    C --> D["HalamanDaftarTugas"]
    C --> E["HalamanFormTugas"]
    C --> F["HalamanStatistik"]
    C --> G["KerangkaAplikasi"]

    D --> H["Daftar tugas<br/>context.watch"]
    D --> I["Filter kategori<br/>LOCAL STATE - setState"]

    E --> J["Judul dan mata kuliah<br/>TextEditingController"]
    E --> K["Pilihan tenggat<br/>LOCAL STATE - setState"]
    J --> L["initState() dan dispose()"]

    F --> M["Total, selesai,<br/>dan persentase"]

    G --> N["Badge tugas aktif<br/>Selector"]

    classDef shared fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef local fill:#dcfce7,stroke:#16a34a,color:#14532d

    class C shared
    class I,K local
```

**Keterangan:**

- **Shared state:** daftar tugas dan statistik dikelola oleh `TugasProvider` menggunakan `ChangeNotifier`.
- **Local state:** pilihan filter pada halaman daftar dan pilihan tanggal pada form dikelola menggunakan `setState()`.
- **TextEditingController:** dikelola secara lokal oleh halaman form melalui lifecycle widget.
- **Selector:** digunakan untuk memantau jumlah tugas aktif pada badge navigasi.

## 6. Penjelasan Lifecycle dan Pemilihan Provider

Pada aplikasi TaskMate, `initState()` digunakan pada halaman `HalamanFormTugas` untuk membuat dua `TextEditingController`, yaitu `_judulController` dan `_mataKuliahController`. Lifecycle ini dipilih karena controller hanya perlu dibuat satu kali ketika objek State pertama kali dibuat, sehingga tidak dibuat ulang setiap kali widget mengalami rebuild. Ketika pengguna meninggalkan halaman form, method `dispose()` dipanggil untuk melepaskan sumber daya kedua controller agar tidak menimbulkan kebocoran sumber daya.

Pengelolaan data tugas menggunakan Provider dengan `ChangeNotifier` karena daftar tugas dibutuhkan oleh beberapa halaman sekaligus, yaitu halaman daftar, form, dan statistik. `TugasProvider` mengelola operasi penambahan, perubahan status, penghapusan, serta perhitungan statistik. Setiap perubahan data diikuti `notifyListeners()` agar widget yang menggunakan data tersebut dapat diperbarui. Sementara itu, filter Semua, Aktif, dan Selesai menggunakan `setState()` karena pilihan filter hanya diperlukan pada halaman daftar. `Selector` digunakan pada badge navigasi dan komponen statistik agar hanya bagian yang membutuhkan perubahan nilai yang dibangun ulang. Provider dipilih karena implementasinya sederhana dan sesuai dengan kebutuhan shared state aplikasi ini.

## 7. Pengujian Aplikasi

Pemeriksaan kode dilakukan menggunakan:

```bash
flutter analyze
```

Hasil:

```text
No issues found!
```

Pengujian dilakukan menggunakan:

```bash
flutter test
```

Hasil:

```text
All tests passed!
```

Pengujian unit mencakup:
1. Menambahkan tugas baru.
2. Menandai tugas sebagai selesai.
3. Menghapus tugas dan memeriksa perubahan statistik.

Pengujian widget juga dilakukan untuk memastikan halaman utama TaskMate dapat ditampilkan.

## 8. Cara Menjalankan Aplikasi

Pastikan Flutter SDK telah terpasang. Jalankan perintah berikut pada direktori proyek:

```bash
flutter pub get
flutter run
```

Untuk pemeriksaan dan pengujian:

```bash
flutter analyze
flutter test
```

## 9. Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu untuk memahami konsep pengelolaan state Flutter, menyusun struktur aplikasi, membantu implementasi kode, dan menyusun dokumentasi. Penyesuaian kode, pengujian, serta verifikasi hasil aplikasi dilakukan secara langsung oleh mahasiswa.