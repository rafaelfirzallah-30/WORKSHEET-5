# Laporan Praktikum — Worksheet 5
**RESPONSIVE LAYOUT, NAVIGATION & USER INTERACTION**

| Field | Isi |
| --- | --- |
| Nama | Moch Rafael Firzallah |
| NIM | 2415051083 |
| Kelas | *(silakan isi kelas Anda)* |
| Tanggal | 28 Desember 2026 |
| Dosen | Dr. Ir. I Ketut Resika Arthana, S.T., M.Kom |
| Teaching Assistant | Made Yuda Sadewa, S.Pd. |
| Repository GitHub | https://github.com/rafaelfirzallah-30/WORKSHEET-5 |

> **Catatan Lingkungan & Pengambilan Screenshot:**  
> Pada mesin ini tersedia Flutter 3.47.9, Google Chrome, dan Microsoft Edge (Android SDK/emulator dan Visual Studio C++ belum terpasang). Oleh karena itu, screenshot aplikasi diambil langsung dari engine rendering Flutter (`flutter test` dengan font asli SDK `Roboto` dan `MaterialIcons`), sedangkan screenshot editor/terminal diambil dari file kode asli dan output terminal asli melalui headless Chrome.

---

## Tahap 0 — Review Project dan Environment
- **Bukti Kode/Terminal:** ![Tahap 0 Terminal 1](screenshots/tahap_00_editor.png)
- **Bukti Device & Git Status:** ![Tahap 0 Terminal 2](screenshots/tahap_00_app.png)
- **Catatan/Temuan:** Project Flutter baru dibuat (`course_explorer`) dengan assets & identitas dari Worksheet 4 (`2415051083 - Moch Rafael Firzallah`). Tersedia 3 device (`windows`, `chrome`, `edge`), working tree bersih dan remote GitHub terhubung.

## Tahap 1 — Mengamati Masalah Layout yang Tidak Responsif
- **Bukti Kode:** ![Tahap 1 Kode](screenshots/tahap_01_editor.png)
- **Bukti Aplikasi:** ![Tahap 1 App](screenshots/tahap_01_app.png)
- **Catatan/Temuan:** Pada lebar layar 390 px, `Container(width: 500)` di dalam `Row` menimbulkan `RenderFlex overflow` (garis kuning-hitam). Saat diganti menjadi `double.infinity` atau `Expanded`, widget mengikuti lebar constraints parent tanpa overflow.
- **Jawaban Pertanyaan:** Ukuran hard-coded dapat menjadi masalah karena ukuran layar perangkat sangat beragam (smartphone kecil, tablet, desktop). Komponen dengan ukuran tetap bisa menyebabkan overflow pada layar sempit atau menyisakan ruang kosong berlebihan pada layar lebar.

## Tahap 2 — MediaQuery: Membaca Karakteristik Layar
- **Bukti Kode:** ![Tahap 2 Kode](screenshots/tahap_02_editor.png)
- **Bukti Aplikasi:** ![Tahap 2 App](screenshots/tahap_02_app.png)
- **Catatan/Temuan:** Saat portrait (`390 x 700`), label menampilkan **Compact** dan `PORTRAIT`. Saat landscape (`700 x 390`), `width` dan `height` bertukar nilai dan label otomatis berubah menjadi **Wide** (`LANDSCAPE`).

## Tahap 3 — LayoutBuilder dan Breakpoint
- **Bukti Kode:** ![Tahap 3 Kode](screenshots/tahap_03_editor.png)
- **Bukti Aplikasi:** ![Tahap 3 App](screenshots/tahap_03_app.png)
- **Catatan/Temuan:** `LayoutBuilder` membaca `constraints.maxWidth` parent lalu memilih `CompactLayout` (< 600 px, 1 kolom vertikal), `MediumLayout` (600–839 px, 2 kolom), dan `ExpandedLayout` (>= 840 px, 3 kolom).

## Tahap 4 — Expanded, Flexible, dan Wrap
- **Bukti Kode:** ![Tahap 4 Kode](screenshots/tahap_04_editor.png)
- **Bukti Aplikasi:** ![Tahap 4 App](screenshots/tahap_04_app.png)
- **Catatan/Temuan:** `Expanded(flex: 2)` mendapat porsi ruang dua kali lipat dibanding `Expanded(flex: 1)`. `Flexible` hanya mengambil ukuran sesuai konten, sedangkan `Wrap` memindahkan `Chip` skill ke baris baru otomatis—berbeda dengan `Row` biasa yang overflow pada layar sempit.

## Tahap 5 — GridView Responsif
- **Bukti Kode:** ![Tahap 5 Kode](screenshots/tahap_05_editor.png)
- **Bukti Aplikasi:** ![Tahap 5 App](screenshots/tahap_05_app.png)
- **Catatan/Temuan:** Fungsi `columnsFor(constraints.maxWidth)` menampilkan 1 kolom pada compact, 2 kolom pada medium, dan 3 kolom pada expanded sambil menjaga header `2415051083 - Moch Rafael Firzallah` tetap terlihat.

## Tahap 6 — Scrollable Content dan Keyboard
- **Bukti Kode:** ![Tahap 6 Kode](screenshots/tahap_06_editor.png)
- **Bukti Aplikasi:** ![Tahap 6 App](screenshots/tahap_06_app.png)
- **Catatan/Temuan:** Dengan `SingleChildScrollView`, form profil tetap dapat di-scroll saat `viewInsets` (keyboard) muncul sehingga field bawah tidak tertutup.
- **Kapan `ListView` lebih tepat daripada `SingleChildScrollView`?** Ketika jumlah item banyak atau dinamis, karena `ListView.builder` melakukan *lazy rendering* (hanya membangun item yang terlihat di viewport) sehingga jauh lebih hemat memori.

## Tahap 7 — Navigator.push() dan Navigator.pop()
- **Bukti Kode:** ![Tahap 7 Kode](screenshots/tahap_07_editor.png)
- **Bukti Aplikasi:** ![Tahap 7 App](screenshots/tahap_07_app.png)
- **Catatan/Temuan:** Menekan `Buka Detail` mendorong `DetailPage` ke atas stack navigasi dan menampilkan tombol back bawaan `AppBar`. Menekan tombol kembali menjalankan `Navigator.pop(context)`.

## Tahap 8 — Passing Data dari List ke Detail Page
- **Bukti Kode:** ![Tahap 8 Kode](screenshots/tahap_08_editor.png)
- **Bukti Aplikasi:** ![Tahap 8 App](screenshots/tahap_08_app.png)
- **Catatan/Temuan:** Setiap item course mengirim `Map<String, dynamic> course` melalui constructor ke `CourseDetailPage`, menampilkan `title`, `code`, `credits`, `status`, deskripsi, serta Nama & NIM mahasiswa.

## Tahap 9 — Returning Data dari Screen
- **Bukti Kode:** ![Tahap 9 Kode](screenshots/tahap_09_editor.png)
- **Bukti Aplikasi:** ![Tahap 9 App](screenshots/tahap_09_app.png)
- **Catatan/Temuan:** Tombol `Pilih / Favorite` memanggil `Navigator.pop(context, true)`. Halaman awal me-`await` hasil tersebut lalu menampilkan `SnackBar` jika bernilai `true`.
- **Contoh lain penggunaan data hasil dari screen:** Halaman *Filter / Sort* mengembalikan objek konfigurasi filter, atau halaman *Edit Profil* mengembalikan data profil terbaru ke halaman utama.

## Tahap 10 — NavigationBar / BottomNavigationBar
- **Bukti Kode:** ![Tahap 10 Kode](screenshots/tahap_10_editor.png)
- **Bukti Aplikasi:** ![Tahap 10 App](screenshots/tahap_10_app.png)
- **Catatan/Temuan:** `StatefulWidget` menyimpan `selectedIndex` untuk berpindah antar-destinasi `Home`, `Courses`, dan `Profile` tanpa melakukan `push` berulang ke stack.

## Tahap 11 — Adaptive Navigation: NavigationBar vs NavigationRail
- **Bukti Kode:** ![Tahap 11 Kode](screenshots/tahap_11_editor.png)
- **Bukti Aplikasi:** ![Tahap 11 App](screenshots/tahap_11_app.png)
- **Catatan/Temuan:** Shell menggunakan `LayoutBuilder` untuk menampilkan `NavigationBar` saat lebar `< 840 px` dan `NavigationRail` saat `>= 840 px`, dengan `selectedIndex` aktif tetap terjaga.

## Tahap 12 — Button, InkWell, dan GestureDetector
- **Bukti Kode:** ![Tahap 12 Kode](screenshots/tahap_12_editor.png)
- **Bukti Aplikasi:** ![Tahap 12 App](screenshots/tahap_12_app.png)
- **Catatan/Temuan:** `InkWell` memberi efek ripple saat `CourseCard` ditekan untuk toggle state favorite, sedangkan `GestureDetector(onLongPress: ...)` menampilkan informasi course melalui `SnackBar`.

## Tahap 13 — Form Input dan Validasi
- **Bukti Kode:** ![Tahap 13 Kode](screenshots/tahap_13_editor.png)
- **Bukti Aplikasi:** ![Tahap 13 App](screenshots/tahap_13_app.png)
- **Catatan/Temuan:** Menggunakan `Form` + `GlobalKey<FormState>` + `TextFormField`. Nama & NIM terisi default dari konstanta identitas, dan komentar kurang dari 5 karakter menampilkan pesan error validasi.

## Tahap 14 — SnackBar, Dialog, dan Loading Feedback
- **Bukti Kode:** ![Tahap 14 Kode](screenshots/tahap_14_editor.png)
- **Bukti Aplikasi:** ![Tahap 14 App](screenshots/tahap_14_app.png)
- **Catatan/Temuan:** `AlertDialog` meminta konfirmasi sebelum mengirim, `CircularProgressIndicator` menampilkan proses loading singkat, dan `SnackBar` muncul setelah data tersimpan.
- **Kapan `SnackBar` lebih sesuai daripada `Dialog`?** `SnackBar` cocok untuk informasi singkat yang tidak membutuhkan keputusan pengguna (non-blocking), sedangkan `AlertDialog` untuk aksi penting/destruktif yang harus dikonfirmasi sebelum dilanjutkan.

## Tahap 15 — Mini Project Integrasi: Responsive Course Explorer
- **Bukti Kode (`responsive_shell.dart`):** ![Tahap 15 Kode](screenshots/tahap_15_editor.png)
- **Bukti Compact (412×860):** ![Tahap 15 Compact](screenshots/tahap_15_compact.png)
- **Bukti Expanded (1200×740):** ![Tahap 15 Expanded](screenshots/tahap_15_expanded.png)
- **Bukti Profile & Form:** ![Tahap 15 Profile](screenshots/tahap_15_profile.png)
- **Catatan/Temuan:** Seluruh fitur terintegrasi: pencarian course, 1 kolom `ListView` di compact, 2–3 kolom `GridView` di medium/expanded, `NavigationBar` ↔ `NavigationRail`, passing & returning data ke `CourseDetailPage`, reusable widget (`StudentIdentityBanner`, `CourseCard`), favorite toggle, `AlertDialog`, `SnackBar`, dan form feedback tervalidasi.

## Tahap 16 — Debugging Challenge
- **Bukti Kode:** ![Tahap 16 Kode](screenshots/tahap_16_editor.png)
- **Bukti Aplikasi:** ![Tahap 16 App](screenshots/tahap_16_app.png)
- **Solusi Tiap Kasus:**
  - **Kasus A (RenderFlex overflow):** Bungkus `Text` di dalam `Row` dengan `Expanded` agar teks membungkus baris baru sesuai sisa lebar parent.
  - **Kasus B (Unbounded height ListView):** Bungkus `ListView` di dalam `Column` menggunakan `Expanded` atau `SizedBox` dengan tinggi terbatas.
  - **Kasus C (Keyboard overflow):** Bungkus form dengan `SingleChildScrollView` agar konten tetap bisa di-scroll ketika keyboard tampil.
  - **Kasus D (Navigasi ganda):** Gunakan flag guard `_isNavigating` (atau disable tombol saat route sedang dibuka) dan reset di `finally` / setelah `await Navigator.push`.

## Tahap 17 — Checkpoint Git dan Pengumpulan
- **Bukti Status & Test:** ![Tahap 17 Status](screenshots/tahap_17_editor.png)
- **Bukti Git Log:** ![Tahap 17 Log](screenshots/tahap_17_app.png)

---

## F. Lembar Pemeriksaan Akhir
- [x] Project dapat dijalankan tanpa compile error.
- [x] Nama dan NIM tampil pada aplikasi final.
- [x] `MediaQuery` dan/atau `LayoutBuilder` digunakan.
- [x] Terdapat breakpoint compact, medium, dan expanded.
- [x] Grid/list beradaptasi terhadap lebar layar.
- [x] Terdapat `Navigator.push()` dan `Navigator.pop()`.
- [x] Data dikirim ke halaman detail.
- [x] Terdapat `NavigationBar`.
- [x] Terdapat `NavigationRail` pada layar lebar (`>= 840 px`).
- [x] Terdapat interaksi yang mengubah state (favorite, search, tab, form).
- [x] Terdapat `Form`/`TextFormField` dengan validasi.
- [x] Terdapat `SnackBar` dan `AlertDialog`.
- [x] Tidak ada `RenderFlex overflow` atau unbounded `ListView` pada tampilan final.
- [x] Repository memiliki commit bertahap (satu per tahap) dan sudah di-push.
- [x] Semua screenshot bukti telah tersimpan dan ditautkan.

---

## G. Pertanyaan Refleksi
1. **Perbedaan `MediaQuery` dan `LayoutBuilder`:** `MediaQuery` membaca karakteristik lingkungan layar secara global (ukuran window, orientation, viewInsets), sedangkan `LayoutBuilder` membaca constraints ruang lokal yang diberikan oleh widget parent kepada child-nya.
2. **Mengapa hard-coded width/height perlu dibatasi:** Karena ukuran layar perangkat berbeda-beda; ukuran absolut rentan menyebabkan overflow di layar kecil dan ruang kosong tidak proporsional di layar besar.
3. **Hubungan constraints dengan `RenderFlex overflow`:** Parent memberi batas constraints, lalu child memilih ukuran. Jika total ukuran child di dalam `Row`/`Column` melampaui batas maksimum constraints parent tanpa `Expanded`/`Flexible`/`Wrap`/scroll, Flutter memunculkan `RenderFlex overflow`.
4. **Kapan `Expanded` lebih tepat daripada `Flexible`:** `Expanded` digunakan saat child wajib mengisi seluruh sisa ruang (tight fit, seperti `flex: 2:1`), sedangkan `Flexible` digunakan saat child cukup berukuran sebesar kebutuhannya namun tetap dibatasi ruang sisa (loose fit).
5. **Mental model navigation stack pada `Navigator`:** Bekerja seperti tumpukan LIFO (*Last In, First Out*): `push` menumpuk route baru di atas, `pop` mengangkat route teratas sehingga pengguna kembali ke screen sebelumnya.
6. **Mengapa data sebaiknya dikirim via constructor:** Agar widget detail lebih eksplisit, type-safe, mudah diuji, dan reusable untuk berbagai item data tanpa bergantung pada variabel global.
7. **Perbedaan `NavigationBar` dan `NavigationRail`:** `NavigationBar` diletakkan di bawah layar untuk layar sempit/compact-medium agar mudah dijangkau ibu jari, sedangkan `NavigationRail` diletakkan vertikal di samping kiri pada layar lebar/expanded untuk memanfaatkan lebar layar secara efisien.
8. **Kapan `InkWell` lebih sesuai daripada `GestureDetector`:** Saat komponen berada dalam widget `Material` dan membutuhkan visual feedback ripple standar Material Design untuk aksi tap sederhana.
9. **Mengapa validasi input penting:** Mencegah data kosong, format salah, atau data berbahaya masuk ke proses bisnis/server serta memberi umpan balik jelas kepada pengguna sebelum data dikirim.
10. **Satu error yang ditemui dan solusinya:** Pada Tahap 3, `CompactLayout` sempat mengalami `RenderFlex overflow` vertikal 42–52 px ketika tinggi container uji 310 px. Penyebab ditemukan dari stack trace `flutter test`, lalu diperbaiki dengan membungkus isi layout menggunakan `SingleChildScrollView` dan merapikan padding.

---

## J. Bukti Pengumpulan
- **URL Repository:** https://github.com/rafaelfirzallah-30/WORKSHEET-5
- **Commit Tahap 0–16:** lihat `screenshots/tahap_17_app.png` dan `git log --oneline`
- **Screenshot compact:** `screenshots/tahap_15_compact.png`
- **Screenshot expanded:** `screenshots/tahap_15_expanded.png`
- **Catatan kendala utama:** Android SDK/emulator dan Visual Studio C++ belum terpasang pada mesin ini, sehingga verifikasi dilakukan menggunakan `flutter analyze`, `flutter test`, dan renderer Flutter/headless Chrome.
