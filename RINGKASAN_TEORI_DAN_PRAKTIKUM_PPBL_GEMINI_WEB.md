# DOKUMEN KONTEKS & RINGKASAN MENDALAM: TEORI & PRAKTIKUM PPBL (GIK3EAB4)

> **Catatan Penggunaan untuk Gemini Web:**
> Dokumen ini adalah **Referensi Utama (*Master Knowledge Base*)** yang merangkum landasan **Teori, Arsitektur Kode, serta Implementasi Praktikum Nyata** mata kuliah **Pemrograman Perangkat Bergerak Lanjut / PPBL (GIK3EAB4)** dari **Pekan 01 hingga Pekan 11 (Modul 1–11/12 + Asesmen 1)**.
>
> **Konteks Akademik:**
> - **Institusi:** Prodi S1 Terapan Sistem Informasi Kota Cerdas (SIKC), Fakultas Ilmu Terapan, Telkom University (2026)
> - **Identitas Mahasiswa:** Muhammad Anantha Mahardika Ridwan (`707012400122` — Kelas `BD4SC-48-REG-01`)
> - **Cakupan Materi:** Dart & Flutter Dasar → Navigasi Multihalaman & Adaptif → State Management (`setState`, `Provider`, `Cubit`, `BLoC`) → Form & Pustaka Eksternal (`fl_chart`, Chat, Google Maps) → Material 3 Theming & Custom Widget → Penyimpanan Lokal (`SQLite`, `Hive`, `SharedPreferences`) → Backend REST API (`Laravel 13` + `Sanctum` + `MySQL`) → Konsumsi REST API di Flutter (`http`, `MultipartRequest`, `SharedPreferences`).
> - **Instruksi untuk Gemini Web:** Gunakan dokumen ini sebagai pegangan saat menjelaskan konsep teori, menjawab soal ujian/presentasi/kuis, merancang arsitektur Flutter–Laravel, maupun melakukan *debugging* kode sesuai konvensi perkuliahan ini.

---

## 1. Peta Evolusi Kurikulum PPBL (Pekan 01–11 + Asesmen 1)

| Pekan | Modul | Fokus Teori Inti | Paket / Teknologi Utama | Proyek Praktikum di `PratikumPPBL` |
| :---: | :---: | :--- | :--- | :--- |
| **01** | Modul 1 | Dart (JIT vs AOT), mode Debug/Profile/Release, `StatelessWidget` vs `StatefulWidget`, Widget dasar & layout anti-*overflow* | Flutter SDK, Dart SDK, Git | `modul1_flutter`, `nusantara_cerdas_707012400122` |
| **02** | Modul 2 | Route Stack (`push`/`pop` + nilai balik), *Named Routes* terpusat (`AppRoutes`), `NavigationBar` + `IndexedStack`, `NavigationDrawer`, `TabBar`, `NavigationRail` adaptif (`>= 600 px`) | `MaterialApp.routes`, `onGenerateRoute`, `onUnknownRoute`, `MediaQuery`/`LayoutBuilder` | `navigasi_flutter_707012400122`, `nusantara_cerdas_nav_707012400122`, `pratikum_widget`, `tubes_kutkatha_707012400122` |
| **03** | Modul 3 | *Ephemeral State* (`setState`) vs *App State* (`Provider`), Observer Pattern (`ChangeNotifier`, `notifyListeners`), `watch` vs `read` vs `select` vs `Consumer` | `provider` | `state_interaksi_707012400122`, `nusantara_cerdas_nav_707012400122` |
| **04** | Modul 4 | Siklus Form Input, `TextEditingController` + `dispose()`, `Checkbox`, `RadioListTile`, `DropdownButtonFormField`, `GestureDetector`, Chat UI, Google Maps, Chart | `google_maps_flutter`, `fl_chart`, `provider` | `form_pendaftaran_707012400122`, `nusantara_cerdas_mobile_707012400122`, `tubes_kutkatha_707012400122` |
| **05** | Modul 5 | Arsitektur State Terstruktur & *Immutability*: **Cubit** (`emit`) vs **BLoC** (`Event` → `State`), `BlocProvider`, `BlocBuilder`, `BlocListener`, `BlocConsumer`, `BlocSelector` | `flutter_bloc` | `kantin_kampus_cubit`, `kantin_kampus_bloc`, `nusantara_cerdas_nav_707012400122`, `tubes_kutkatha_707012400122` |
| **06** | Modul 6 | *Centralized Theming* (`ThemeData`, `ColorScheme.fromSeed`, Material 3), Light/Dark Mode (`ThemeCubit`, `Theme.of(context)`), *Custom Reusable Widgets* | `flutter_bloc` | `kantin_kampus_tema`, `nusantara_cerdas_tema_707012400122` |
| **—** | **Asesmen 1** | Sintesis Modul 1–6 (Arsitektur 4 folder, `PrediksiBloc` +30 poin, validasi form, `Random` + `List.generate`, `fl_chart BarChart`, Mode Gelap) | `flutter_bloc`, `fl_chart` | `agriclima_ltsm_707012400122` (AgriClima LSTM — Kode B) & `Simulasi_Asesmen1/nusantara_asesmen_707012400122` |
| **08** | Modul 8 | Penyimpanan Lokal Relasional Persisten: SQLite, pola **Singleton `DatabaseHelper`**, `toMap`/`fromMap`, *Parameterized Query*, `FutureBuilder`, `Dismissible` | `sqflite`, `path`, `flutter_bloc` | `kantin_kampus_sqlite` (`kantin_kampus.db`), `aiot_peringatan_dini_sqlite` (`peringatan_dini_aiot.db`) |
| **09** | Modul 9 | Penyimpanan Lokal Hybrid: NoSQL Biner **Hive** (`HiveObject`, `TypeAdapter`, `build_runner`, `ValueListenableBuilder`), **`SharedPreferences`** + `ValueNotifier` | `hive`, `hive_flutter`, `shared_preferences`, `hive_generator`, `build_runner` | `kantin_kampus_sqlite` (Hybrid SQLite+Hive+Prefs), `aiot_peringatan_dini_hive` |
| **10** | Modul 10 | Backend REST API **Laravel 13** + **MySQL**, Migration & Eloquent (`hasMany`/`belongsTo`), Form Request Validation (`422`), Auth **Sanctum** (`401` vs `403`), Upload File Privat, CORS, Postman | PHP 8.5, Laravel 13, Sanctum, MySQL/XAMPP | `praktikum_laravel_707012400122` (`blog_laravel`), `sipustaka_api_707012400122` (`db_sipustaka`) |
| **11** | Modul 11/12 | Konsumsi REST API di Flutter (`Pages → Cubit → ApiService → Laravel`), `Future`/`async`/`await`, IP Jaringan Lokal vs `localhost`, `MultipartRequest` & `_method=PATCH` | `http`, `flutter_bloc`, `shared_preferences`, `file_picker`, `url_launcher` | `mobile11` (Blog Post Flutter), `sipustaka_mobile_707012400122` (SiPustaka Flutter) |

---

## 2. Modul 1 (Pekan 01) — Fundamental Dart, Flutter SDK, & Widget Dasar

### 2.1 Teori Inti Dart & Ekosistem Flutter
1. **Mengapa Dart?**
   - Bahasa pemrograman berorientasi objek (OOP) dan bertipe kuat (*strongly typed*) yang dirancang Google khusus untuk membangun UI responsif.
   - Mendukung **kompilasi ganda**:
     - **JIT (*Just-in-Time*):** Dipakai saat pengembangan (*development*) sehingga memungkinkan fitur **Hot Reload** (perubahan kode langsung terlihat dalam hitungan milidetik tanpa kehilangan state).
     - **AOT (*Ahead-of-Time*):** Dipakai saat rilis (*production*) untuk mengompilasi kode Dart langsung menjadi kode mesin *native* berkinerja tinggi.
2. **Tiga Mode Kompilasi / Eksekusi Flutter:**
   - **Debug:** Mengaktifkan *Hot Reload*, *assertions*, dan alat *debugging* (ukurannya besar, bukan untuk ukur performa akhir).
   - **Profile:** Mengaktifkan *profiling* performa & DevTools dengan tetap memakai kompilasi mendekati rilis (khusus menguji kelancaran frame/FPS pada perangkat fisik).
   - **Release:** Dikompilasi AOT penuh, ukuran paling kecil, optimasi maksimal, tanpa simbol debug — siap distribusi APK/AAB/Web/Desktop.
3. **Widget Tree, `StatelessWidget` vs `StatefulWidget`:**
   - Di Flutter, seluruh elemen UI adalah *Widget* (bersifat deskriptif/immutable).
   - **`StatelessWidget`:** Tidak memiliki *state* internal yang berubah setelah dibangun; method `build(BuildContext context)` dipanggil ulang hanya jika parameter input dari induknya berubah atau tema/media di atasnya berubah. Cocok untuk tampilan statis atau komponen presentasional.
   - **`StatefulWidget`:** Memiliki objek pendamping **`State<T>`** yang hidup terpisah dari konfigurasi widget agar data tetap bertahan saat widget induk dibangun ulang. Siklus pentingnya: `createState()` → `initState()` (inisialisasi sekali di awal) → `build()` → `setState(() { ... })` (menandai widget *dirty* agar `build()` dijalankan ulang dengan data baru) → `dispose()` (membersihkan resource seperti controller saat widget dibuang permanen).
4. **Struktur Proyek & Pencegahan *Overflow*:**
   - Berkas kunci: `pubspec.yaml` (identitas proyek, versi SDK, pendaftaran *dependencies* & aset), `lib/` (kode sumber Dart), `test/` (unit/widget test).
   - Widget tata letak dasar: `Scaffold` (kerangka halaman Material), `AppBar`, `Column`, `Row`, `Card`, `Padding`, `ListView`.
   - **Anti-Overflow (`RenderFlex overflowed`):** Gunakan `Expanded` (mengambil seluruh sisa ruang), `Flexible` (mengizinkan menyusut sesuai konten), atau `SingleChildScrollView` / `ListView` agar konten tidak terpotong di layar kecil.

---

## 3. Modul 2 (Pekan 02) — Navigasi Multihalaman, Pengiriman Data, & Navigasi Adaptif

### 3.1 Teori Mekanisme Navigasi (*Route Stack* vs *Destination Switching*)
1. **Navigasi Tumpukan (*Stack-Based Navigation*):**
   - `Navigator` mengelola rute seperti struktur tumpukan **LIFO (*Last-In, First-Out*)**.
   - `Navigator.push` / `Navigator.pushNamed`: menumpuk halaman baru di atas halaman saat ini (muncul tombol *back*).
   - `Navigator.pop(context, nilaiBalik)`: menutup halaman paling atas dan **opsional mengembalikan data (`nilaiBalik`)** ke halaman pemanggil yang menunggunya dengan `await Navigator.pushNamed(...)`.
2. **Named Routes Terpusat (`lib/navigation/app_routes.dart`):**
   - Menyimpan seluruh nama rute sebagai konstanta di satu kelas (`AppRoutes`) alih-alih menulis string berulang di banyak halaman (mencegah *typo*).
   - Tiga mekanisme pada `MaterialApp`:
     - `routes` (`daftarRoute()`): peta rute statis tanpa argumen khusus.
     - `onGenerateRoute` (`bentukRoute()`): menangani rute yang membutuhkan pengiriman **`arguments`** dinamis (contoh: mengirim objek layanan ke halaman rincian layanan).
     - `onUnknownRoute` (`routeTidakDikenal()`): jaring pengaman (*fallback page*) agar aplikasi **tidak crash / berhenti paksa** bila terpanggil nama route yang tidak terdaftar.
3. **Perbedaan *Destination Switching* (`NavigationBar` + `IndexedStack`) vs *Push Page*:**
   - Berpindah antar tujuan utama (*Beranda, Layanan, Warga*) **tidak boleh** memakai `Navigator.push` karena akan menumpuk halaman terus-menerus dan tombol *back* tidak intuitif.
   - Menggunakan **`IndexedStack(index: _indeks, children: _halaman)`**: seluruh halaman tab tetap dipertahankan di memori pohon widget sehingga **posisi scroll, isian, dan state lokal tiap tab tidak hilang/reset** saat user berpindah tab.
4. **Komponen Navigasi Pelengkap & Adaptif:**
   - **`NavigationDrawer`:** Panel samping untuk menu pendukung yang jarang diakses (*Pengaturan Kota, Tentang Aplikasi*). **Aturan wajib:** tutup drawer terlebih dahulu (`Navigator.pop(context)`) sebelum menjalankan `Navigator.pushNamed(...)`.
   - **Tab Horizontal dalam Halaman:** `DefaultTabController` + `TabBar` + `TabBarView` (contoh: bidang *Perizinan, Kesehatan, Transportasi*).
   - **`BottomAppBar` + `FloatingActionButton`:** Aksi cepat pada halaman penuh (misal *Riwayat Laporan*).
   - **Navigasi Adaptif (`MediaQuery` / `LayoutBuilder`):** Menggunakan ambang batas **`600` piksel logis** — jika lebar `< 600` tampilkan `NavigationBar` di bawah (layar HP/sempit), sedangkan jika lebar `>= 600` tampilkan **`NavigationRail`** di sisi kiri dan sembunyikan bilah bawah (tablet/web desktop).

---

## 4. Modul 3 (Pekan 03) — *State Management* Dasar: Lokal (`setState`) vs Global (`Provider`)

### 4.1 Klasifikasi State: *Ephemeral* vs *App State*
- **State Lokal (*Ephemeral State*):** Data yang hanya relevan bagi **satu halaman atau satu widget saja**, misalnya status loading sementara tombol (`_sedangMengirim`), indeks tab aktif pada kerangka navigasi, atau status buka/tutup panel. **Cukup dikelola dengan `setState()`**.
- **State Global (*App State*):** Data yang **harus dipakai dan disinkronkan oleh dua halaman atau lebih**, misalnya daftar layanan favorit (ditandai di tab *Layanan*, dibaca di tab *Warga*), keranjang pengajuan (ditambah di *Rincian*, dihitung pada *Badge* di `NavigationBar`/`NavigationRail`, dikirim di *Warga*).

### 4.2 Pola `Provider` & `ChangeNotifier`
- Model data (misalnya `FavoritModel`, `PengajuanModel`) meng-`extend ChangeNotifier`. Setiap metode pengubah data memodifikasi koleksi internal lalu memanggil **`notifyListeners()`** untuk memberi tahu seluruh pendengar (*Observer Pattern*).
- **Penempatan Provider (Mencegah `ProviderNotFoundException`):** `ChangeNotifierProvider` atau `MultiProvider` **WAJIB dipasang di akar aplikasi di atas `MaterialApp`**, bukan di dalam satu halaman saja! Jika diletakkan di bawah `MaterialApp` (hanya di satu rute), halaman baru yang dibuka via `Navigator.pushNamed` berada di cabang pohon terpisah di bawah `Overlay`/`Navigator` dan akan gagal mencari Provider tersebut.
- **Empat Cara Mengakses Provider & Pilihan Penggunaannya:**
  1. `context.watch<T>()`: Mendengarkan perubahan seluruh objek model; seluruh metode `build()` widget pemanggil akan dijalankan ulang setiap `notifyListeners()` dipanggil.
  2. `context.read<T>()`: Hanya mengambil referensi model **tanpa berlangganan rebuild** — wajib dipakai di dalam *callback* aksi seperti `onPressed` (`context.read<FavoritModel>().tandai(...)`).
  3. `Consumer<T>`: Membungkus hanya sebagian kecil widget tree agar hanya bagian tersebut yang dibangun ulang saat model berubah.
  4. `context.select<T, R>((model) => model.properti)`: Bentuk paling efisien; hanya membangun ulang jika **satu nilai spesifik `R`** berubah (contoh: `Badge` jumlah pengajuan di ikon Warga agar seluruh `NavigationBar` tidak ikut dibangun ulang).

---

## 5. Modul 4 (Pekan 04) — Form Input, Interaksi Gestur, & Integrasi Pustaka

### 5.1 Alur Pembaruan Form & Manajemen Memori
- **Siklus Input Flutter:** Pengguna mengetik/memilih pada widget input → callback (`onChanged` / `onPressed`) dipanggil → nilai baru disimpan ke state (`setState` atau model global) → `build()` dijalankan ulang → tampilan memperbarui nilai terbaru. Widget input sebaiknya tidak menjadi sumber kebenaran tunggal, melainkan melaporkan perubahan ke luar.
- **`TextEditingController` & Kewajiban `dispose()`:** Controller memegang listener native dan buffer teks di memori. Apabila controller tidak dibuang di metode `@override void dispose()`, memori akan terus tertahan setelah halaman ditutup (**memory leak**).
- **Widget Formulir & Validasi:**
  - `TextField`: menerima `controller`, `keyboardType` (`TextInputType.number`, `emailAddress`), dan `InputDecoration(labelText, border, errorText)`. Validasi dapat memeriksa teks kosong (`trim().isEmpty`), format email (`contains('@')`), atau validasi numerik (`int.tryParse` / `double.tryParse`).
  - `Checkbox` / `CheckboxListTile`: input biner `bool` (`value` dan `onChanged`).
  - `Radio` / `RadioListTile`: pilihan **saling eksklusif** (*pilih satu dari beberapa opsi*). Semua opsi dalam satu grup wajib berbagi **`groupValue`** yang sama agar hanya satu opsi aktif.
  - `DropdownButtonFormField`: memilih satu opsi dari daftar dropdown ringkas.
  - **Kontrol Tombol Aktif/Nonaktif:** Pada `ElevatedButton`, jika properti `onPressed` diberi nilai `null`, tombol otomatis berubah menjadi **nonaktif** (abu-abu, tidak bisa diklik) tanpa logika styling manual.
  - **Umpan Balik UI:** `SnackBar` (`ScaffoldMessenger.of(context).showSnackBar(...)`) untuk pesan singkat di bawah layar, `AlertDialog` (`showDialog(...)`) untuk kotak konfirmasi kritis, dan `FloatingActionButton` pada `Scaffold` untuk aksi utama mengambang.
- **`GestureDetector` vs Tombol Bawaan:** Membungkus widget biasa (`Card`, `Container`, `Image`) agar merespons gestur kustom: `onTap` (1 sentuhan), `onDoubleTap` (2 sentuhan cepat), `onLongPress` (sentuhan ditahan lama, misal menandai selesai atau info kilat), dan `onPanUpdate` (geser).

### 5.2 Integrasi Tiga Pustaka Utama
1. **Antarmuka Chat (`ListView.builder(reverse: true)`):**
   - Terdiri dari daftar riwayat pesan terbalik (`reverse: true` agar pesan terbaru muncul di bawah), gelembung pesan dengan posisi berbeda (`Align` kanan untuk pengirim, kiri untuk lawan bicara), serta baris `TextField` + tombol kirim.
2. **Google Maps (`google_maps_flutter`):**
   - Komponen inti: widget `GoogleMap`, `CameraPosition` (titik koordinat `LatLng` & zoom), `Set<Marker>` dengan `InfoWindow`, serta `GoogleMapController` (`animateCamera`).
   - Wajib mendaftarkan **API Key** pada `android/app/src/main/AndroidManifest.xml` (`com.google.android.geo.API_KEY`) dan `ios/Runner/AppDelegate.swift` (`GMSServices.provideAPIKey(...)`).
   - *Jebakan umum:* `MissingPluginException` muncul jika hanya melakukan *hot reload* setelah menambah plugin native — harus dilakukan *full stop & rebuild/run*!
3. **Visualisasi Grafik (`fl_chart`):**
   - Menyediakan `BarChart` (membandingkan jumlah antar kategori — paling sering di asesmen), `LineChart` (melihat tren waktu), dan `PieChart` (proporsi/persentase).
   - Data kategori umumnya diagregasi terlebih dahulu menggunakan struktur **`Map<String, int>`** dari daftar data di state manajemen, lalu dikonversi menjadi list `BarChartGroupData` agar grafik ikut berubah secara reaktif saat data bertambah/berkurang.

---

## 6. Modul 5 (Pekan 05) — *State Management* Terstruktur: `Cubit` & `BLoC` (`flutter_bloc`)

### 6.1 Konsep Inti & *Immutability*
- Berbeda dengan `ChangeNotifier` yang sering memodifikasi *list* di tempat lalu memanggil `notifyListeners()`, pada **`flutter_bloc`** (`Cubit` & `BLoC`) **state bersifat *immutable***: setiap perubahan wajib memancarkan (**`emit()`**) **objek atau salinan koleksi baru** (misal `List<Item>.from(state)..add(baru)` atau `state.copyWith(...)` / `Set.from(state)`). Jika kita memutasi list lama dan memanggil `emit(state)` dengan referensi objek yang sama, `BlocBuilder` akan menganggap state tidak berubah dan **tidak menggambar ulang layar**!

### 6.2 Perbandingan `Provider` vs `Cubit` vs `BLoC`

| Aspek | **Provider (`ChangeNotifier`)** | **Cubit (`flutter_bloc`)** | **BLoC (`flutter_bloc` — Pengayaan +30 Poin)** |
| :--- | :--- | :--- | :--- |
| **Cara Mengubah State** | Mutasi properti internal + `notifyListeners()` | Panggil *method* langsung di kelas → `emit(stateBaru)` | Kirim objek **`Event`** via `.add(Event())` → diproses `on<Event>(...)` → `emit(stateBaru)` |
| **Kompleksitas & Kode** | Sederhana (*mutable*) | Ringkas, mudah diuji, cocok untuk mayoritas fitur | Lebih terstruktur (*Event* terpisah dari *State*), ideal untuk alur kompleks, *logging/audit*, & `Stream` |
| **Pemicu dari UI** | `context.read<Model>().aksi()` | `context.read<DataCubit>().aksi()` | `context.read<DataBloc>().add(AksiEvent())` |
| **Pendengar UI** | `context.watch()`, `Consumer`, `context.select()` | `BlocBuilder`, `BlocListener`, `BlocConsumer`, `BlocSelector`, `context.select()` | Sama persis dengan Cubit (`BlocBuilder`, `BlocListener`, `BlocConsumer`, `BlocSelector`) |

### 6.3 Peran Kritis Widget-Widget `flutter_bloc`
- **`BlocProvider` / `MultiBlocProvider`:** Menyediakan Cubit/BLoC di akar aplikasi (di atas `MaterialApp`) agar tersedia di seluruh rute.
- **`BlocBuilder<B, S>`:** Khusus membangun UI setiap kali state berubah. **Aturan keras:** **DILARANG** meletakkan aksi satu kali seperti `ScaffoldMessenger.showSnackBar()`, `showDialog()`, atau `Navigator.push()` di dalam `builder` karena `builder` bisa dipanggil berulang kali saat rebuild!
- **`BlocListener<B, S>`:** Khusus menjalankan *side-effect* satu kali saat state berubah (seperti menampilkan `SnackBar` sukses/error atau navigasi setelah login berhasil) tanpa menggambar ulang widget.
- **`BlocConsumer<B, S>`:** Gabungan `listener` + `builder` ketika sebuah layar butuh menampilkan UI sekaligus memicu efek samping dari Cubit/BLoC yang sama.
- **`BlocSelector<B, S, T>`:** Padanan `context.select` yang hanya membangun ulang child ketika potongan nilai spesifik `T` berubah (sangat ideal untuk **Badge jumlah item pada ikon navigasi** dan **ikon bintang favorit per kartu**).

---

## 7. Modul 6 (Pekan 06) — Tema Terpusat Material 3 & *Custom Reusable Widgets*

### 7.1 Kelemahan Gaya *Hardcode* & Konsep `ThemeData` / `ColorScheme`
Menulis warna dan ukuran teks secara langsung (`Colors.green`, `Colors.black87`, `TextStyle(fontSize: 16)`) di tiap halaman mengakibatkan 4 masalah: (1) mengubah warna merek harus mengedit puluhan file; (2) tampilan antarpages tidak seragam; (3) **Mode Gelap (*Dark Mode*) rusak** karena teks hitam statis tidak terbaca di atas latar gelap; (4) kode panjang dan berulang.

**Solusi Material Design 3 (`useMaterial3: true`):**
1. Buat kelas terpusat **`AppTheme`** (`lib/theme/app_theme.dart`) menggunakan satu **`seedColor`** yang diberikan ke `ColorScheme.fromSeed(seedColor: ..., brightness: Brightness.light / dark)`.
2. Material 3 Engine menurunkan seluruh peran warna harmonis beserta pasangan kontras `"on"`-nya secara otomatis:
   - `primary` / `onPrimary` (warna utama identitas & teks/ikon di atasnya)
   - `secondary` / `onSecondary` (aksen pelengkap, misal badge)
   - `surface` / `onSurface` (permukaan Card/Scaffold & teks di atasnya — menjamin keterbacaan di Light & Dark mode!)
   - `error` / `onError` (indikator validasi/peringatan)
3. Daftarkan `theme`, `darkTheme`, dan `themeMode` pada `MaterialApp` yang dibungkus `BlocBuilder<ThemeCubit, ThemeMode>` (atau `ThemeBloc`), serta ambil gaya di seluruh widget melalui **`Theme.of(context).colorScheme`** dan **`Theme.of(context).textTheme`**.

### 7.2 Prinsip *Custom Reusable Widget* & Parameterisasi
- Membungkus potongan UI berulang (`ProductCard`, `PrimaryButton`, `CartSummaryBar`, `KartuLayanan`, `ThemeToggleButton`, `StatCard`) ke dalam `lib/widgets/`.
- **Prinsip Desain Bersih:**
  1. Widget custom menerima data dan aksi (`VoidCallback`) **melalui parameter konstruktor**, bukan memanggil Cubit/BLoC bisnis secara langsung di dalam kartu (agar *reusable* dan *decoupled*).
  2. Gaya warna dan tipografi diambil langsung dari `Theme.of(context)` di dalam widget custom (bukan dilempar sebagai parameter warna dari luar), sehingga otomatis adaptif terhadap Light/Dark Mode.

### 7.3 Sintesis Asesmen 1 (Pekan 01–06) — Contoh Nyata `agriclima_ltsm_707012400122`
Proyek Asesmen 1 Kode B (**AgriClima LSTM**) memadukan seluruh materi Modul 1–6 dalam arsitektur 4 folder (`models/`, `pages/`, `state/`, `widgets/`):
- **Navigasi & Tema:** `MaterialApp` dengan `routes` (`/` Beranda, `/tentang` Tentang, `/input-prediksi` Form), `AppTheme` light/dark, `NavigationBar` + `IndexedStack`, `SwitchListTile` Mode Gelap.
- **Model & Logika:** `HasilPrediksi` dengan `Map<String, String> catatanPerawatanTanaman` (Padi, Jagung, Cabai) serta logika klasifikasi status (*Kering, Optimal, Terlalu Lembap*).
- **State BLoC (+30 Poin):** `PrediksiBloc extends Bloc<PrediksiEvent, PrediksiState>` dilengkapi `buatDataSimulasi()` menggunakan **`Random`** (`dart:math`) & **`List.generate(10, ...)`**.
- **Form, Validasi, Custom Widget, & Chart:** `RadioListTile` (Petak 1/2), `DropdownButtonFormField` (Tanaman), `TextField` + validasi numerik/rentang 0–100 + `dispose()`, `CheckboxListTile` pengaktif tombol Simpan, `AlertDialog` konfirmasi sebelum simpan, `SegmentedButton` filter, `StatCard` & `PrediksiCard` (`LinearProgressIndicator`), `Badge` item perlu tindakan, dan `BarChart` dari **`fl_chart`**.

---

## 8. Modul 8 (Pekan 08) — Penyimpanan Lokal Relasional: SQLite (`sqflite`)

### 8.1 Konsep *Volatile State* vs *Persistent Storage*
- Data di `Cubit`/`BLoC` hanya hidup di RAM (*volatile*) dan hilang saat aplikasi ditutup paksa atau perangkat di-*restart*.
- **SQLite** (via paket `sqflite` + `path`) menyediakan basis data relasional lokal dalam berkas `.db` di memori perangkat yang bersifat persisten dan terstruktur.

### 8.2 Arsitektur Teknis Implementasi SQLite di Flutter
1. **Pemetaan Model Relasional (`toMap()` & `fromMap()`):**
   - Mengubah objek Dart (`Pesanan`, `PembacaanSensor`) menjadi `Map<String, dynamic>` agar cocok dengan kolom tabel SQLite, dan sebaliknya melalui `factory Model.fromMap(Map<String, dynamic> map)`.
2. **Pola *Singleton* `DatabaseHelper` (`lib/db/database_helper.dart`):**
   - Menggunakan konstruktor privat `DatabaseHelper._internal()` dan properti statis `instance` agar aplikasi hanya membuka **satu koneksi database aktif** di seluruh siklus hidupnya (mencegah *database lock* dan kebocoran koneksi).
   - Menentukan lokasi file aman lintas OS via `join(await getDatabasesPath(), 'nama.db')`, dan membuat skema tabel sekali saat pertama kali dibuka melalui callback `onCreate`: `CREATE TABLE ... (id INTEGER PRIMARY KEY AUTOINCREMENT, ...)`.
3. **Keamanan Query Terparameter (*Parameterized Queries*):**
   - Selalu gunakan `where: 'id = ?', whereArgs: [id]` saat melakukan `update` dan `delete` — **jangan** menyambungkan variabel ke dalam string SQL secara langsung untuk mencegah kesalahan sintaks dan *SQL injection*.
4. **Sinkronisasi UI & Fitur Riwayat:**
   - Memuat data asinkron menggunakan `FutureBuilder<List<...>>` (memicu `setState` untuk memuat ulang *Future* setelah update/delete), serta widget **`Dismissible`** untuk fitur hapus geser (*swipe-to-delete*).
- **Studi Kasus Proyek Pekan 08:**
  - `kantin_kampus_sqlite` (`kantin_kampus.db`): `KeranjangCubit` menangani keranjang sementara di RAM → tombol *Checkout* menyimpan ringkasan ke SQLite tabel `pesanan` → `HalamanRiwayat` membaca via `FutureBuilder`.
  - `aiot_peringatan_dini_sqlite` (`peringatan_dini_aiot.db`): menyimpan log sensor *ketinggian air, pergeseran tanah, curah hujan* ke tabel `pembacaan_sensor`, lalu `HalamanRiwayat` mengevaluasi pembacaan terbaru untuk menampilkan status **Aman (hijau), Waspada (jingga), atau Siaga (merah)**.

---

## 9. Modul 9 (Pekan 09) — Penyimpanan NoSQL (`Hive`), `SharedPreferences`, & Hybrid Storage

### 9.1 Matriks Pemilihan Media Penyimpanan Lokal

| Media Penyimpanan | Jenis Data Ideal | Kelebihan Utama | Kekurangan / Batasan |
| :--- | :--- | :--- | :--- |
| **`SharedPreferences`** | Pengaturan kecil primitif (`bool`, `int`, `double`, `String`), tema gelap, nama pengguna, **token autentikasi**, angka *threshold* | Sangat ringan, setup minimal, langsung siap pakai key-value | Tidak cocok untuk daftar objek kompleks/data besar; standar tidak reaktif tanpa pembungkus seperti `ValueNotifier` |
| **`Hive` (`hive` + `hive_flutter`)** | Daftar favorit, riwayat pembacaan sensor, cache objek biner cepat | Sangat cepat (berbasis Dart murni), **tanpa SQL / `toMap`/`fromMap`**, punya `box.listenable()` untuk **reaktivitas real-time** | Tidak mendukung query SQL relasional kompleks (*JOIN*, agregasi SQL) |
| **`SQLite` (`sqflite`)** | Data transaksi relasional terstruktur, arsip jangka panjang dengan filter/relasi | Standar SQL penuh, kuat untuk struktur tabel & transaksi besar | Butuh skema tabel, `toMap`/`fromMap`, dan `FutureBuilder`/muat ulang manual |

### 9.2 Mekanisme Kerja `Hive`, `TypeAdapter`, & Reaktivitas Ganda
1. **Model `HiveObject` & Pembangkitan Kode (`build_runner`):**
   - Kelas model mewarisi `HiveObject` (sehingga objek punya method `.save()` dan `.delete()` langsung!), diberi anotasi `@HiveType(typeId: 0)` dan `@HiveField(0..n)` pada setiap properti, serta deklarasi `part 'nama_file.g.dart';`.
   - Perintah `dart run build_runner build` menggunakan `hive_generator` untuk membangkitkan kelas `TypeAdapter` biner secara otomatis.
2. **Inisialisasi di `main() async`:**
   - Wajib memanggil `WidgetsFlutterBinding.ensureInitialized()` terlebih dahulu, lalu `await Hive.initFlutter()`, `Hive.registerAdapter(...)` (cek `!Hive.isAdapterRegistered(0)`), `await Hive.openBox<T>(...)`, dan memuat nilai awal `SharedPreferences` sebelum `runApp()`.
3. **Reaktivitas Tanpa Query Ulang (`ValueListenableBuilder`):**
   - Pada Modul 8 (SQLite), `HalamanRiwayat` memakai `FutureBuilder` sehingga setiap ubah/hapus butuh memanggil ulang fungsi muat via `setState`.
   - Pada Modul 9 (Hive), `ValueListenableBuilder<Box<T>>(valueListenable: HiveHelper.box.listenable(), ...)` mendengarkan perubahan box secara otomatis dan langsung menggambar ulang UI seketika.
4. **Menjembatani `SharedPreferences` agar Reaktif (`ValueNotifier`):**
   - `SharedPreferences` pada dasarnya pasif (dibaca sekali asinkron). Dengan membungkus nilai ambang batas (`AmbangBatas`) ke dalam `static final ValueNotifier<AmbangBatas> ambangNotifier`, perubahan nilai di `HalamanPengaturan` seketika memicu pembaruan status siaga di `HalamanRiwayat` melalui **nested `ValueListenableBuilder`** (`ambangNotifier` + `box.listenable()`).
- **Studi Kasus Proyek Pekan 09:**
  - `kantin_kampus_sqlite` (**Hybrid Storage**): SQLite untuk riwayat pesanan + Hive (`ProdukFavorit`) untuk favorit + `SharedPreferences` untuk tema & nama pelanggan.
  - `aiot_peringatan_dini_hive` (**Full Hive + Prefs**): Migrasi total dari folder `db/` SQLite ke `helpers/hive_helper.dart` (`pembacaanSensorBox`) + `pengaturan_helper.dart` (6 batas Waspada & Siaga).

---

## 10. Modul 10 (Pekan 10) — Backend REST API dengan Laravel 13, MySQL, & Sanctum

### 10.1 Arsitektur Backend RESTful & Database
- **Teknologi:** PHP `8.5.11`, **Laravel `13.11.0`**, **Laravel Sanctum** (`php artisan install:api`), MySQL/MariaDB (XAMPP port 3306), diuji via **Postman**.
- **Struktur Berlapis Backend:**
  1. **Migration:** Mendefinisikan skema tabel (`users`, `posts`, `books`, `loans`) beserta relasi *Foreign Key* (`user_id`, `book_id`) dan kolom lampiran/sampul.
  2. **Model Eloquent:** Mengatur relasi (`Book hasMany Loan`, `Loan belongsTo Book & User`), trait `HasApiTokens` pada `User`, penyembunyian path disk internal lewat `$hidden` (`file_path`, `cover`), serta penyediaan atribut URL publik via accessor/`$appends` (`file_url`, `cover_url`).
  3. **Form Request Validation:** Memisahkan logika validasi dari Controller ke kelas khusus (`StorePostRequest`, `UpdateBookRequest`, `StoreLoanRequest`, dll.) agar controller bersih dan setiap input tidak valid otomatis mengembalikan respons JSON terstruktur dengan kode **HTTP 422**.
  4. **Routing (`routes/api.php`) & Middleware `auth:sanctum`:** Membedakan rute **publik** (`POST /auth/register`, `POST /auth/login`, `GET /posts`, `GET /books`, `GET /books/{id}/cover`) dan rute **terproteksi token** (`middleware('auth:sanctum')` untuk `logout`, CRUD `posts`/`books`, dan transaksi `loans`).
  5. **Manajemen File Privat & CORS:** File diunggah ke storage privat (batas 5 MB lampiran post; batas 2 MB format `jpg/jpeg/png` untuk sampul buku), disajikan lewat endpoint khusus (`/posts/{id}/file`, `/books/{id}/cover`), dan **file lama otomatis dihapus** (`deleteCover` / unlink) saat file diperbarui atau data dihapus agar penyimpanan tidak membengkak. Mengaktifkan konfigurasi **CORS** (`php artisan config:publish cors`) agar klien diizinkan mengakses API.

### 10.2 Perbedaan Kritis Status HTTP Autentikasi vs Otorisasi di Laravel
- **401 Unauthorized:** Pengguna belum login, token tidak dikirim, token sudah kedaluwarsa/dicabut (*logout*), atau password login salah (*masalah Autentikasi / Identitas*).
- **403 Forbidden:** Pengguna **sudah login dan membawa token Sanctum yang sah**, tetapi mencoba mengedit atau menghapus data milik pengguna lain (*masalah Otorisasi / Kepemilikan Data*).
- **409 Conflict:** Konflik sumber daya, misalnya email sudah terdaftar saat register atau stok buku tidak mencukupi saat peminjaman.
- **422 Unprocessable Entity:** Data masukan gagal melewati validasi *Form Request* (misalnya stok diisi huruf atau gambar $> 2\text{ MB}$).

### 10.3 Proyek Backend Pekan 10
- **`praktikum_laravel_707012400122` (`blog_laravel`):** 10 endpoint REST API untuk autentikasi + CRUD Postingan + upload lampiran.
- **`sipustaka_api_707012400122` (`db_sipustaka`):** 15 endpoint REST API perpustakaan untuk autentikasi, manajemen katalog buku + sampul (`store`, `update`, `destroy`, `cover`), serta peminjaman & pengembalian buku (`/loans`).

---

## 11. Modul 11 / 12 (Pekan 11) — Konsumsi REST API Laravel pada Flutter

### 11.1 Arsitektur Client-Server Berlapis
Pada aplikasi `mobile11` (Blog Post) dan `sipustaka_mobile_707012400122` (SiPustaka), alur data dipisah tegas ke dalam lapisan:
$$\text{Pages (UI)} \longrightarrow \text{Cubit (State Management)} \longrightarrow \text{ApiService (HTTP \& Token)} \longrightarrow \text{REST API Laravel} \longrightarrow \text{MySQL}$$
- **Prinsip Ketat:** Layar di `lib/pages/` **tidak pernah** memanggil paket `http` secara langsung! Halaman hanya memicu metode di Cubit (`context.read<BookCubit>().loadBooks()`), lalu Cubit mengelola siklus state asinkron (`loading` → `loaded` / `error`) dengan memanggil `ApiService`.

### 11.2 Pemrograman Asinkron, JSON, Koneksi Jaringan, & Android Manifest
1. **`Future`, `async`, `await`, & JSON Parsing:**
   - Permintaan jaringan memerlukan waktu sehingga tidak boleh memblokir *UI Thread* (akan membuat layar *freeze/hang*). `async`/`await` menunggu `Future<http.Response>` secara non-blokir.
   - `jsonDecode(response.body)` mengubah teks JSON Laravel menjadi `Map`/`List`, lalu dipetakan oleh `factory Model.fromJson(Map<String, dynamic> json)` menjadi objek Dart *type-safe*. `ApiService` membungkus permintaan dengan batas waktu (*timeout* 10 detik).
2. **Mengapa `http://localhost:8000` GAGAL di HP / Android Emulator?**
   - Karena pada perangkat Android fisik maupun emulator, `localhost` (`127.0.0.1`) menunjuk ke **perangkat Android itu sendiri**, bukan ke laptop tempat server Laravel berjalan!
   - **Solusi:**
     - Jalankan Laravel dengan `php artisan serve --host=0.0.0.0 --port=8000` agar menerima koneksi dari jaringan luar laptop.
     - Gunakan alamat khusus **`10.0.2.2:8000`** pada Android Emulator, atau **IP lokal laptop** (misal `192.168.137.1:8000` lewat Mobile Hotspot / `192.168.x.x` lewat Wi-Fi yang sama) pada HP fisik.
3. **Izin Jaringan Android (`AndroidManifest.xml`):**
   - Wajib menambahkan `<uses-permission android:name="android.permission.INTERNET" />` serta `android:usesCleartextTraffic="true"` pada tag `<application>` agar protokol `http://` (non-HTTPS) di jaringan lokal tidak diblokir oleh Android.
4. **Persistensi Token & Header Wajib:**
   - Token Sanctum disimpan ke perangkat menggunakan `SharedPreferences` (misal kunci `'sipustaka_token'`). Saat aplikasi dibuka, `AuthCubit..checkLogin()` langsung memeriksa token tersimpan.
   - Setiap request terproteksi mengirim header: `Accept: application/json` (agar Laravel membalas JSON, bukan redirect HTML halaman login!) dan `Authorization: Bearer <token>`.

### 11.3 Upload File (`MultipartRequest`), *Method Spoofing*, & *Cache Busting*
- **Mengapa File Memakai `http.MultipartRequest`?** Karena payload biner file (dipilih via `file_picker` dan dipratinjau dengan `Image.memory()`) tidak bisa dikirim di dalam body JSON teks biasa. Data teks dimasukkan ke `request.fields`, sedangkan byte file dikirim lewat `http.MultipartFile.fromBytes('cover', ...)`.
- **Jebakan Kritis PHP & Laravel — Mengapa Update File Memakai `POST` + `_method=PATCH`?**
  - PHP secara bawaan **tidak mem-parsing payload `multipart/form-data` pada request HTTP `PATCH` atau `PUT` murni** (`$request->file()` dan `$request->all()` akan kosong!).
  - **Solusi (*Method Spoofing*):** Kirim `http.MultipartRequest('POST', url)` dan tambahkan field `'_method': 'PATCH'` pada `request.fields`! Laravel mengenali field ini dan merutekannya ke controller `PATCH` secara normal.
- **Hapus File Lama & Anti-Cache Gambar:**
  - Mengirim field `'remove_cover': '1'` / `'remove_file': '1'` ketika pengguna menghapus lampiran tanpa mengunggah file baru.
  - Menambahkan parameter *query string* penanda waktu/versi pada URL gambar (`coverImageUrl`) agar widget `Image.network()` tidak menampilkan gambar sampul lama yang tertahan di cache memori Flutter.

### 11.4 Penanganan HTTP Status Code Terpusat (`ApiException`)
Metode sentral `_send()` di `ApiService` mengonversi seluruh status di luar `200–299` menjadi `ApiException(message, statusCode)` agar UI (via `BlocListener`/`BlocBuilder`) menanggapi secara seragam:
- `200 / 201`: Sukses → perbarui data & tampilkan `SnackBar` hijau.
- `401`: Token tidak valid/kedaluwarsa → bersihkan sesi & arahkan login ulang.
- `403`: Bukan pemilik resource → `SnackBar` merah pesan otorisasi Laravel.
- `404`: Data tidak ditemukan.
- `409`: Konflik (email sudah terdaftar / stok buku habis).
- `422`: Error validasi Laravel → ekstrak pesan pertama dari map `'errors'` di respons JSON.
- `0` (Timeout/Offline): Server tidak terjangkau → tampilkan layar `InfoView` dengan tombol **Coba Lagi**.

---

## 12. Bank Tanya-Jawab Konsep Kritis PPBL (Persiapan Ujian, Kuis, & Presentasi)

1. **Apa perbedaan JIT dan AOT pada Dart, dan hubungannya dengan Hot Reload?**
   - JIT mengompilasi kode secara dinamis saat runtime di mode Debug sehingga perubahan UI bisa disuntikkan langsung (*Hot Reload*); AOT mengompilasi seluruh kode menjadi bahasa mesin native sebelum aplikasi dipasang pada mode Release demi startup cepat dan FPS stabil.
2. **Mengapa `IndexedStack` lebih dipilih dibanding `halaman[_indeks]` biasa pada `NavigationBar`?**
   - Mengganti widget secara langsung (`halaman[_indeks]`) menghancurkan widget tab sebelumnya dari tree sehingga posisi scroll dan state lokalnya hilang; `IndexedStack` mempertahankan semua tab di memori dan hanya menampilkan tab sesuai indeks aktif.
3. **Kapan memakai `setState()`, kapan `Provider`/`Cubit`, dan kapan `BLoC`?**
   - `setState()` untuk state lokal satu layar/widget (*loading tombol*, tab lokal); `Provider`/`Cubit` untuk state bersama lintas layar dengan mutasi langsung; `BLoC` saat dibutuhkan arsitektur berbasis *Event* yang eksplisit, mudah diaudit/dilacak, dan mendukung transformasi aliran event (+30 poin pada asesmen).
4. **Mengapa `Provider` / `BlocProvider` harus diletakkan di atas `MaterialApp`?**
   - Rute baru hasil `Navigator.pushNamed` dibangun di dalam `Overlay`/`Navigator` milik `MaterialApp`. Jika Provider hanya dipasang di dalam salah satu halaman, halaman tujuan push tidak berada di bawah Provider tersebut dan memicu `ProviderNotFoundException`.
5. **Mengapa `TextEditingController` wajib dipanggil `.dispose()`?**
   - Agar *listener* dan buffer teks di memori dibersihkan saat halaman ditutup sehingga terhindar dari *memory leak*.
6. **Mengapa tidak boleh menampilkan `SnackBar` atau memanggil `Navigator` di dalam `builder` milik `BlocBuilder`?**
   - Fungsi `builder` dapat dieksekusi berkali-kali saat widget induk rebuild, sehingga `SnackBar` akan muncul berulang kali atau memicu error *setState during build*. Aksi satu kali wajib ditaruh di `BlocListener` atau `BlocConsumer` (`listener`).
7. **Mengapa pada Cubit/BLoC selalu membuat salinan list baru (`List.from(state)`) sebelum `emit()`?**
   - Karena `flutter_bloc` membandingkan state lama dan baru (`==`). Jika kita memutasi list yang sama lalu memanggil `emit(state)`, referensinya tetap identik sehingga state dianggap tidak berubah dan UI tidak diperbarui.
8. **Apa bahaya menulis warna secara *hardcode* (misal `Colors.black`) dibanding `Theme.of(context).colorScheme`?**
   - Perubahan warna merek harus mengedit banyak berkas, tampilan berisiko tidak seragam, dan teks hitam statis akan hilang/tidak terbaca saat pengguna mengaktifkan Mode Gelap. `ColorScheme.fromSeed()` otomatis menyediakan pasangan kontras `"on"` (`onSurface`, `onPrimary`) untuk terang maupun gelap.
9. **Kapan memilih `SharedPreferences`, `Hive`, dan `SQLite`?**
   - `SharedPreferences` untuk konfigurasi ringan key-value primitif (tema, token, threshold); `Hive` untuk penyimpanan objek biner super cepat dengan pembaruan UI real-time (`ValueListenableBuilder`) tanpa query SQL; `SQLite` untuk data relasional terstruktur jangka panjang dengan kebutuhan query SQL (`WHERE`, relasi, agregasi).
10. **Mengapa `DatabaseHelper` SQLite memakai pola *Singleton* dan *Parameterized Query* (`whereArgs`)?**
    - Singleton menjamin hanya satu koneksi database terbuka sepanjang aplikasi berjalan (mencegah bentrok/lock); `whereArgs` melindungi perintah SQL dari error tanda kutip string serta *SQL Injection*.
11. **Apa keunggulan `ValueListenableBuilder` (Hive) dibanding `FutureBuilder` (SQLite)?**
    - `FutureBuilder` hanya mengambil data satu kali per `Future` sehingga butuh pemicuan ulang manual lewat `setState` setiap kali database berubah; `ValueListenableBuilder` pada `box.listenable()` otomatis me-rebuild UI seketika saat ada penambahan, pengubahan, atau penghapusan isi Box.
12. **Apa perbedaan HTTP `401`, `403`, dan `422` pada REST API Laravel?**
    - `401` = autentikasi gagal (belum login / token salah atau habis); `403` = sudah login sah, tetapi tidak berhak mengakses/mengubah data milik user lain; `422` = gagal validasi input *Form Request*.
13. **Mengapa Flutter di HP/Emulator tidak bisa memanggil `http://localhost:8000` untuk terhubung ke Laravel di laptop?**
    - `localhost` pada HP/Emulator merujuk ke diri perangkat Android itu sendiri. Server Laravel harus dijalankan dengan `--host=0.0.0.0`, lalu diakses lewat `10.0.2.2:8000` (Emulator) atau IP LAN/Hotspot laptop (HP fisik) serta mengizinkan `INTERNET` + `usesCleartextTraffic="true"` di `AndroidManifest.xml`.
14. **Mengapa pembaruan data yang menyertakan unggah file di Laravel menggunakan method `POST` dengan field `_method = PATCH`?**
    - Karena PHP secara default tidak mem-parsing `multipart/form-data` pada request HTTP `PATCH` murni; *method spoofing* via `POST` + `_method=PATCH` memungkinkan Laravel menerima file lampiran sekaligus memproses route `PATCH`.
15. **Mengapa pada proyek Flutter, UI di `pages/` dilarang memanggil `http.get`/`http.post` secara langsung?**
    - Untuk menjaga pemisahan tanggung jawab (*Separation of Concerns*): `ApiService` menangani protokol HTTP, header token, timeout, dan konversi status error (`ApiException`); `Cubit` mengelola state loading/sukses/error; dan `Pages` fokus merender tampilan secara deklaratif.
