# Panduan Mahasiswa: Menjalankan Aplikasi Farm Weather + Firebase

Panduan langkah demi langkah untuk pemula. Tidak perlu pengalaman coding.
*English version: [GUIDE.md](GUIDE.md).*

**Yang akan kamu lakukan:**

| Langkah | Isi | Perkiraan waktu |
|---|---|---|
| 1 | Install Git, VS Code, Chrome dan Flutter | 30–60 menit (sekali saja) |
| 2 | Ambil kode aplikasi dari GitHub | 5 menit |
| 3 | Jalankan aplikasi di Chrome (mode cuaca saja) | 10 menit |
| 4 | Siapkan Firebase gratis (paket Spark) | 15 menit |
| 5 | Coba catatan lapangan, laporan hama dan notifikasi | 10 menit |
| 6 | [Kalau ada error](#6-kalau-ada-error) | — |
| 7 | [Jalankan di Android dan iPhone](#7-jalankan-di-android-dan-iphone) | opsional |
| 8 | [Langkah selanjutnya](#8-langkah-selanjutnya) | — |

> **Tips:** Langkah 1 butuh internet yang cukup (sekitar 2–3 GB unduhan).
> Kerjakan di rumah atau di Wi-Fi yang stabil sebelum kelas. Kalau Wi-Fi
> kampus lambat atau memblokir unduhan, coba hotspot HP.

Aplikasi ini **tetap jalan tanpa Firebase**: cuaca dan saran pertanian
langsung muncul. Firebase hanya dibutuhkan untuk login, catatan lapangan,
laporan hama dan notifikasi.

---

## 1. Install alat-alatnya

Kamu butuh empat hal: **Git**, **VS Code**, **Google Chrome** dan
**Flutter 3.44 atau lebih baru**.

### 1a. Git

- **Windows:** unduh dari <https://git-scm.com/download/win>, install, klik
  *Next* terus (pilihan bawaan sudah benar).
- **macOS:** buka aplikasi **Terminal**, ketik `git --version`, tekan Enter.
  Kalau muncul jendela "install command line developer tools", klik
  **Install** dan tunggu sampai selesai.

### 1b. Google Chrome

Unduh dari <https://www.google.com/chrome/> kalau belum punya.
(Di Windows, Microsoft Edge juga bisa dipakai, lihat bagian 3.)

### 1c. VS Code dan ekstensi Flutter

1. Unduh dan install VS Code dari <https://code.visualstudio.com/>.
2. Buka VS Code. Klik ikon **Extensions** di kiri (empat kotak), atau tekan
   `Ctrl+Shift+X` (Mac: `Cmd+Shift+X`).
3. Cari **Flutter**, pilih yang dari *Dart Code*, klik **Install**.
   Ekstensi Dart ikut terpasang otomatis.

### 1d. Flutter SDK (lewat VS Code, cara paling mudah)

1. Di VS Code tekan `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) untuk membuka
   *Command Palette*.
2. Ketik `Flutter: New Project` lalu Enter.
3. VS Code bilang Flutter SDK belum ada. Klik **Download SDK**.
4. Pilih folder tempat menyimpan Flutter:
   - **Windows:** buat folder `C:\src` lalu pilih folder itu.
     **Jangan** di `C:\Program Files` atau folder yang namanya ada spasi.
   - **macOS:** buat folder `development` di folder Home kamu lalu pilih.
5. Tunggu unduhan selesai (bisa 5–15 menit). Kalau muncul pertanyaan
   **"Add SDK to PATH"**, klik **Add SDK to PATH**.
6. Setelah selesai, kamu boleh tutup proyek contoh yang dibuat VS Code.
   **Tutup VS Code sepenuhnya lalu buka lagi**, supaya PATH yang baru terbaca.

Kalau cara di atas gagal, ikuti panduan resmi:
<https://docs.flutter.dev/get-started/install>.

### 1e. Cek semuanya

Di VS Code buka **Terminal → New Terminal**, lalu ketik:

```
flutter --version
flutter doctor
```

- `flutter --version` harus menunjukkan **3.44 atau lebih baru**.
  Kalau lebih lama, jalankan `flutter upgrade`.
- Di `flutter doctor`, yang penting hanya **Flutter** dan **Chrome**
  bercentang hijau ✓.
- Tanda ✗ atau ! untuk **Android toolchain**, **Android Studio**,
  **Xcode** atau **Visual Studio** boleh **diabaikan**: itu hanya untuk
  membuat aplikasi Android/iOS/desktop. Kita pakai Chrome.

---

## 2. Ambil kode aplikasinya

Kode ada di GitHub: **<https://github.com/harrisfz/agri-weather-flutter>**

**Cara A: unduh ZIP (paling mudah)**

1. Buka link di atas, klik tombol hijau **Code → Download ZIP**.
2. **Ekstrak** file ZIP-nya:
   - Windows: klik kanan file ZIP → **Extract All…** → Extract.
     Jangan membuka file langsung dari dalam ZIP.
   - macOS: klik dua kali file ZIP.
3. Pindahkan folder hasil ekstrak (`agri-weather-flutter-main`) ke tempat
   yang pendek dan tanpa spasi, misalnya `C:\Proyek\` (Windows) atau
   folder `Documents` (Mac). Di Windows, hindari folder OneDrive.

**Cara B: pakai Git** (kalau sudah terbiasa)

```
git clone https://github.com/harrisfz/agri-weather-flutter.git
```

### Buka di VS Code

1. VS Code → **File → Open Folder…** → pilih folder proyek
   (folder yang berisi `pubspec.yaml`, bukan folder di atasnya).
2. Kalau ditanya *"Do you trust the authors…?"*, klik **Yes, I trust**.
3. Buka **Terminal → New Terminal**. Terminal ini otomatis sudah berada
   **di dalam folder proyek**.

---

## 3. Jalankan aplikasi di Chrome

Ketik perintah ini di terminal VS Code, **satu baris per satu baris**,
tekan Enter setelah tiap baris, dan tunggu sampai selesai.

**Windows:**

```
flutter create .
copy lib\firebase_options.example.dart lib\firebase_options.dart
flutter pub get
flutter run -d chrome
```

**macOS / Linux:**

```
flutter create .
cp lib/firebase_options.example.dart lib/firebase_options.dart
flutter pub get
flutter run -d chrome
```

Penjelasan singkat:

| Perintah | Fungsinya |
|---|---|
| `flutter create .` | Menambahkan folder Android / iOS / web. Tidak menimpa file di `lib/`. Perhatikan titik (`.`) di akhir. |
| `copy …` / `cp …` | Membuat file pengaturan Firebase kamu sendiri dari template. Selama belum diisi, aplikasi berjalan dalam mode "cuaca saja". |
| `flutter pub get` | Mengunduh paket yang dibutuhkan (`http` dan paket Firebase). |
| `flutter run -d chrome` | Membuka aplikasi di Chrome. Pertama kali bisa 1–3 menit. |

> **Penting:** kalau `flutter create .` membuat file `test/widget_test.dart`,
> **hapus file itu** (klik kanan → Delete di panel kiri VS Code). File itu
> milik aplikasi contoh bawaan Flutter dan akan memunculkan error.

**Hasil yang benar:** Chrome terbuka dan menampilkan **Farm Weather** dengan
cuaca, saran hari ini dan prakiraan beberapa hari. Ada kartu
*"Field notes and alerts are switched off"*. Itu normal, karena Firebase
belum diisi.

Coba ganti lokasi di bagian **Farm location**.

**Perintah saat aplikasi berjalan** (ketik di terminal):

- `r` = *hot reload*: simpan file, tekan `r`, aplikasi berubah dalam sedetik.
- `R` = restart penuh.
- `q` = berhenti.

**Tidak punya Chrome (Windows)?** Pakai Edge: `flutter run -d edge`.

---

## 4. Siapkan Firebase (gratis)

Firebase adalah *backend* siap pakai dari Google. Kita memakai tiga
fiturnya, semuanya gratis di **paket Spark** (tanpa kartu kredit):

- **Authentication**: login dengan email + password
- **Cloud Firestore**: database online
- **Cloud Messaging (FCM)**: notifikasi, dikirim manual dari console

### 4.0 Pilih: project sendiri atau project kelas?

- **Project kelas:** dosen sudah membuat satu project untuk semua. Dosen
  akan membagikan nilai pengaturannya (langkah 4.5) secara langsung atau
  lewat kanal kelas yang tertutup. Lewati 4.1–4.4, langsung ke **4.6**.
  Keuntungannya: laporan hama kamu terlihat oleh seluruh kelas.
- **Project sendiri** (disarankan untuk latihan di rumah): ikuti 4.1–4.7
  dengan akun Google kamu sendiri. Laporan hama hanya dibagi ke akun-akun
  yang masuk ke project kamu.

> ⚠️ **Jangan pernah klik *Upgrade* / *Blaze*.** Tetap di paket Spark yang
> gratis. Semua yang ada di panduan ini cukup dengan Spark.

> Tampilan Firebase console kadang berubah. Kalau nama menu sedikit
> berbeda, pakai **kotak pencarian** di bagian atas console, misalnya
> ketik "Authentication" atau "Firestore".

### 4.1 Buat project Firebase

1. Buka <https://console.firebase.google.com> dan login dengan akun Google.
2. Klik **Create a project** (atau *Get started with a Firebase project*).
3. Beri nama, misalnya `farm-weather-namakamu`. Centang persetujuan,
   lalu **Continue**.
4. Google Analytics tidak dibutuhkan aplikasi ini. Boleh dimatikan supaya
   lebih cepat. Tawaran fitur AI (Gemini) juga boleh dilewati.
5. Klik **Create project**, tunggu, lalu **Continue**.

### 4.2 Aktifkan login email/password

1. Di menu kiri: **Build → Authentication → Get started**.
2. Tab **Sign-in method** → klik **Email/Password**.
3. Aktifkan sakelar **Email/Password** yang pertama (bukan *Email link*),
   lalu **Save**.

### 4.3 Buat database Firestore

1. Menu kiri: **Build → Firestore Database → Create database**.
2. Kalau ditanya *edition*, pilih **Standard edition**.
   Biarkan Database ID tetap **(default)**.
3. **Location:** pilih **asia-southeast2 (Jakarta)**.
   Lokasi tidak bisa diubah setelah ini.
4. Pilih **Start in production mode**, lalu **Create**.

### 4.4 Pasang aturan keamanan (security rules)

1. Di halaman Firestore, buka tab **Rules**.
2. Hapus semua isi kotak editor.
3. Buka file [`firestore.rules`](firestore.rules) di proyek (di VS Code
   atau di GitHub), salin **seluruh** isinya, tempel di editor.
4. Klik **Publish**.

Aturan ini memberi setiap pengguna folder pribadi (`users/<id kamu>/...`)
untuk catatan lapangan, dan satu koleksi bersama `pest_reports` yang bisa
dibaca semua pengguna yang login, tetapi hanya bisa diubah atau dihapus
oleh pembuatnya.

### 4.5 Daftarkan aplikasi web dan ambil pengaturannya

1. Klik ikon **⚙️ (gear) → Project settings** di kiri atas.
2. Di tab **General**, bagian **Your apps**, klik ikon **Web `</>`**.
3. Beri nama, misalnya `farm-weather-web`. **Jangan** centang
   *Firebase Hosting*. Klik **Register app**.
4. Firebase menampilkan kode berisi `const firebaseConfig = { ... }`.
   Biarkan halaman ini terbuka. Kamu tidak perlu menjalankan `npm install`
   yang disarankan di halaman itu.

Kalau nanti butuh lagi: **Project settings → General → Your apps →
(aplikasi web kamu) → SDK setup and configuration → Config**.

### 4.6 Isi file `lib/firebase_options.dart`

1. Di VS Code buka `lib/firebase_options.dart` (file yang kamu salin di
   langkah 3, **bukan** yang `.example`).
2. Cari blok `static const FirebaseOptions web = FirebaseOptions(`.
3. Ganti setiap `YOUR_...` dengan nilai dari `firebaseConfig`:

| Di `firebaseConfig` (console) | Di `firebase_options.dart` (blok **web**) |
|---|---|
| `apiKey: "AIza..."` | `apiKey: 'AIza...'` |
| `appId: "1:123...:web:abc..."` | `appId: '1:123...:web:abc...'` |
| `messagingSenderId: "123..."` | `messagingSenderId: '123...'` |
| `projectId: "farm-weather-..."` | `projectId: 'farm-weather-...'` |
| `authDomain: "....firebaseapp.com"` | `authDomain: '....firebaseapp.com'` |
| `storageBucket: "...."` | `storageBucket: '....'` |
| `measurementId` (kalau ada) | tidak dipakai, abaikan |

Hasilnya kira-kira seperti ini (nilai di bawah hanya contoh):

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSyA-contoh-saja-jangan-disalin',
  appId: '1:123456789012:web:abc123def456',
  messagingSenderId: '123456789012',
  projectId: 'farm-weather-budi',
  authDomain: 'farm-weather-budi.firebaseapp.com',
  storageBucket: 'farm-weather-budi.firebasestorage.app',
);
```

Perhatikan: tanda kutip tunggal `'...'`, dan koma di akhir tiap baris.
Blok **android** boleh dibiarkan, karena kita memakai Chrome.

4. Simpan file (`Ctrl+S` / `Cmd+S`).
5. Di terminal tempat aplikasi berjalan, tekan **R** (restart penuh).
   Kalau masih muncul mode cuaca saja, tekan **q**, lalu jalankan lagi
   `flutter run -d chrome`.

**Hasil yang benar:** muncul layar **Sign in**.

> 🔒 File `lib/firebase_options.dart` sudah masuk `.gitignore`, jadi tidak
> ikut ter-upload ke GitHub. **Jangan** tempel nilai-nilai ini di slide,
> screenshot, grup chat atau kode publik. Siapa pun yang punya nilai ini
> bisa memakai kuota gratis project kamu. Data kamu tetap dijaga oleh
> security rules.

### 4.7 (Opsional) Notifikasi di Chrome

Hanya perlu kalau mau mencoba **Farm alerts** (notifikasi push).

1. Salin template *service worker*:
   - Windows: `copy web\firebase-messaging-sw.example.js web\firebase-messaging-sw.js`
   - macOS/Linux: `cp web/firebase-messaging-sw.example.js web/firebase-messaging-sw.js`
2. Buka `web/firebase-messaging-sw.js`, ganti keempat nilai `YOUR_...`
   dengan nilai **yang sama** seperti di `firebase_options.dart`
   (`apiKey`, `appId`, `messagingSenderId`, `projectId`). Simpan.
3. Di console: **Project settings → Cloud Messaging → Web Push
   certificates → Generate key pair**. Salin kunci panjangnya dan tempel di
   antara tanda kutip `webPushKey` di `lib/services/push_service.dart`
   (kunci ini publik, aman di kode). Simpan.
4. Hentikan aplikasi (**q**) dan jalankan lagi `flutter run -d chrome`.
   (File di folder `web` tidak ikut *hot reload*.)
5. **Penting:** jendela Chrome yang dibuka `flutter run -d chrome` mematikan
   notifikasi. Untuk notifikasi, jalankan:

   ```
   flutter run -d web-server --web-port 8080
   ```

   lalu buka <http://localhost:8080> di Chrome **biasa**. Login, catatan dan
   laporan hama tetap jalan seperti biasa.

---

## 5. Coba fiturnya

### 5a. Buat akun dan tulis catatan lapangan

1. Di layar Sign in, klik **New here? Create an account**.
2. Isi nama depan (opsional), email dan password (minimal 6 karakter).
   Email apa saja boleh untuk latihan, Firebase tidak mengirim email.
3. Klik **Create account**.
4. Gulir ke bawah ke **My field notes**, klik **Write a note**, tulis
   sesuatu (misalnya "Daun padi menguning di petak 3"), klik **Save**.
5. Di Firebase console buka **Firestore Database → Data → users →
   (id kamu) → field_notes**. Catatanmu ada di sana, lengkap dengan cuaca
   saat itu.

### 5b. Laporan hama bersama

1. Butuh **dua akun**. Pilih salah satu:
   - dua laptop (atau teman sekelas di project yang sama), atau
   - di laptop yang sama: salin alamat aplikasi di Chrome
     (misalnya `http://localhost:54321`), buka **jendela Incognito**
     (`Ctrl+Shift+N` / `Cmd+Shift+N`), tempel alamat itu, lalu buat akun
     kedua.
2. Pastikan kedua akun memilih **lokasi yang sama** di Farm location.
3. Di akun pertama klik **Report a pest**, pilih hama (misalnya
   *Brown planthopper (wereng coklat)*), tanaman dan catatan, lalu **Send**.
4. Di akun kedua, laporan muncul sendiri di **Pest reports near ...**,
   dengan pop-up merah di bawah layar.
5. Hanya pembuat laporan yang melihat tombol hapus (ikon 🗑️ tempat sampah).
   Buka `firestore.rules` dan cari tahu kenapa akun lain tidak bisa
   menghapusnya.

### 5c. Notifikasi (kalau sudah mengerjakan 4.7)

1. Buka aplikasi di <http://localhost:8080> di Chrome biasa (langkah 4.7
   poin 5), klik **Turn on farm alerts**, lalu **Allow**.
2. Klik **Copy token**.
3. Di Firebase console buka **Run → Messaging → Create your first campaign
   → Firebase Notification messages**.
4. Isi judul dan teks, misalnya *"Hujan lebat besok"* /
   *"Tunda penyemprotan dan pemupukan."*
5. Klik **Send test message**, tempel token, klik **Test**.

Kalau tab aplikasi terbuka, pesan muncul di bawah layar. Kalau tab
tersembunyi (Chrome tetap jalan), muncul notifikasi biasa di komputer.

Latihan selanjutnya ada di [README](README.md#workshop-exercises).

---

## 6. Kalau ada error

Baca pesan error-nya pelan-pelan, biasanya ada petunjuk. Cari di tabel
ini. Masih buntu? Salin pesan error ke asisten AI dan tanya
*"Apa arti error ini dan bagaimana memperbaikinya? Saya pemula."*

### Instalasi dan terminal

| Gejala | Penyebab dan solusi |
|---|---|
| `'flutter' is not recognized…` (Windows) atau `flutter: command not found` (Mac) | Flutter belum masuk PATH. Tutup **semua** jendela VS Code dan terminal, buka lagi. Masih gagal? Windows: cari "Edit environment variables for your account" → **Path** → **New** → `C:\src\flutter\bin`. Mac: jalankan `echo 'export PATH="$HOME/development/flutter/bin:$PATH"' >> ~/.zprofile`, lalu buka terminal baru. |
| `flutter doctor` menunjukkan ✗ untuk Android, Xcode atau Visual Studio | Abaikan. Untuk Chrome hanya **Flutter** dan **Chrome** yang perlu ✓. |
| `Cannot find Chrome` / tidak ada perangkat Chrome | Install Chrome. Di Windows bisa pakai `flutter run -d edge`. Kalau Chrome di lokasi tidak biasa, set `CHROME_EXECUTABLE` ke path `chrome.exe`. |
| `'cp' is not recognized` atau `copy: command not found` | Perintahnya tertukar. Windows pakai `copy` dengan `\`, Mac pakai `cp` dengan `/`. |
| Mac: muncul jendela "install command line developer tools" | Klik **Install**, tunggu selesai, lalu ulangi perintahnya. |
| Windows: `Building with plugins requires symlink support` | Aktifkan **Developer Mode**: jalankan `start ms-settings:developers`, nyalakan Developer Mode, lalu ulangi `flutter pub get`. |
| Windows: proses sangat lambat atau macet di folder OneDrive | Pindahkan proyek ke `C:\Proyek\`. Antivirus juga bisa membuat build pertama lambat, tunggu saja. |

### Saat `flutter pub get` atau `flutter run`

| Gejala | Penyebab dan solusi |
|---|---|
| `The current Dart SDK version is ... because farm_weather requires SDK version ^3.12.0` / `version solving failed` | Flutter kamu terlalu lama. Jalankan `flutter upgrade`, lalu `flutter pub get` lagi. |
| `pub get` timeout / gagal mengunduh | Masalah internet. Coba hotspot HP, lalu ulangi. |
| `Target of URI doesn't exist: 'firebase_options.dart'` atau `Error: Error when reading 'lib/firebase_options.dart'` | Langkah salin (`copy` / `cp`) terlewat. Jalankan lagi baris kedua di langkah 3. |
| Error di `test/widget_test.dart` (`MyApp` tidak ditemukan) | Hapus file `test/widget_test.dart`. |
| `No pubspec.yaml file found` | Terminal tidak berada di folder proyek. Buka folder yang benar lewat **File → Open Folder**. |
| Chrome terbuka tapi layar putih lama | Kompilasi pertama memang lama (1–3 menit). Tunggu, atau tekan **R**. |
| `Could not load the weather` | Cek internet, lalu klik **Try again**. |

### Firebase

| Gejala | Penyebab dan solusi |
|---|---|
| Setelah mengisi pengaturan, tetap muncul *"Field notes and alerts are switched off"* | Masih ada `YOUR_...` di blok **web**, ada salah ketik, atau aplikasi belum di-restart. Periksa file, simpan, tekan **q** lalu `flutter run -d chrome`. Pesan detail ada di terminal (`Firebase is not available: ...`). |
| `api-key-not-valid` | `apiKey` salah salin. Salin ulang dari console, termasuk semua karakternya. |
| `operation-not-allowed` saat membuat akun | Email/Password belum diaktifkan (langkah 4.2). |
| `email-already-in-use` | Email itu sudah terdaftar. Klik **I already have an account** dan login. |
| `invalid-credential` / `wrong-password` (aplikasi menulis *"Email atau kata sandi salah"*) | Email atau kata sandi salah, **atau akunnya belum dibuat**. Untuk email baru, tekan **New here? Create an account** dulu. |
| `weak-password` | Password minimal 6 karakter. |
| `permission-denied` / `Missing or insufficient permissions` | Security rules belum di-*Publish* atau masih aturan lama. Ulangi langkah 4.4 dengan isi `firestore.rules` terbaru. |
| `The database (default) does not exist` / `NOT_FOUND` | Firestore belum dibuat, atau dibuat dengan Database ID selain `(default)`. Ulangi langkah 4.3. |
| Laporan hama teman tidak muncul | Pastikan kalian di **project Firebase yang sama** dan memilih **lokasi yang sama**. |

### Notifikasi

| Gejala | Penyebab dan solusi |
|---|---|
| `Notifications are blocked…` | Klik ikon gembok/pengaturan di kiri alamat Chrome → **Notifications → Allow**, lalu muat ulang. |
| Izin sudah *Allow* tapi notifikasi tidak muncul di layar komputer | **Mac:** System Settings → Notifications → Google Chrome → izinkan. **Windows:** Settings → System → Notifications → nyalakan untuk Chrome, dan matikan *Do not disturb / Focus*. |
| `This Chrome window was opened by "flutter run -d chrome"...` atau `Cannot read properties of undefined (reading 'requestPermission')` | Jendela Chrome dari Flutter mematikan notifikasi. Jalankan `flutter run -d web-server --web-port 8080` lalu buka <http://localhost:8080> di Chrome biasa. |
| `Could not turn on alerts` dengan `failed-service-worker-registration` | `web/firebase-messaging-sw.js` belum dibuat atau belum diisi. Ulangi langkah 4.7, lalu **q** dan jalankan lagi. |
| `Could not turn on alerts: ... Add your Web Push key` | Lakukan langkah 4.7 poin 3: tempel kunci Web Push ke `webPushKey` di `lib/services/push_service.dart`, lalu **q** dan jalankan lagi. |
| `Could not turn on alerts` dengan error token lain | Pastikan `webPushKey` adalah kunci dari project **ini**, tanpa spasi, dan `web/firebase-messaging-sw.js` memakai project yang sama. Restart. |
| Kampanye "ke semua" tidak sampai | Kampanye bisa butuh beberapa menit. Untuk tes cepat pakai **Send test message** dengan token. |

---

## 7. Jalankan di Android dan iPhone

Chrome cukup untuk kelas. Kalau mau mencoba aplikasinya di HP, ini yang
dibutuhkan. Kode aplikasinya sama, tidak perlu diubah.

### 7a. Android (Windows atau Mac)

**Yang dibutuhkan:**

- **Android Studio** dari <https://developer.android.com/studio>.
  Saat install, biarkan *Android SDK* dan *Android Virtual Device* tercentang.
  Butuh sekitar 10 GB ruang disk.
- Setelah Android Studio terpasang, jalankan sekali di terminal:
  `flutter doctor --android-licenses` lalu jawab `y` untuk semua.
  Sekarang **Android toolchain** di `flutter doctor` harus ✓.
- Salah satu dari:
  - **HP Android sendiri** (paling ringan untuk laptop):
    **Settings → About phone →** ketuk **Build number** 7 kali sampai muncul
    "You are now a developer". Lalu buka **Developer options** dan nyalakan
    **USB debugging**. Sambungkan HP dengan kabel USB data, lalu pilih
    **Allow** di HP. Di HP Xiaomi/Redmi/POCO, nyalakan juga
    **Install via USB**.
  - **Emulator**: Android Studio → **Device Manager → Create device**.
    Butuh RAM minimal 8 GB. Kalau laptop berat, pakai HP saja.

**Jalankan:**

```
flutter devices
flutter run
```

`flutter devices` harus menampilkan HP atau emulator kamu. Kalau ada lebih
dari satu perangkat, pilih nomornya saat `flutter run` bertanya.

**Firebase di Android:** blok **android** di `firebase_options.dart` perlu
diisi. Cara paling mudah, pakai FlutterFire CLI (butuh Node.js dari
<https://nodejs.org>):

```
npm install -g firebase-tools
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Pilih project kamu, centang **web** dan **android**. Perintah ini menulis
ulang `lib/firebase_options.dart` (web dan android sekaligus) dan membuat
`android/app/google-services.json`. Keduanya ada di `.gitignore`.
Kalau `flutterfire` tidak dikenali, tambahkan folder Pub ke PATH:
Windows `%LOCALAPPDATA%\Pub\Cache\bin`, Mac `$HOME/.pub-cache/bin`.
Di Windows, kalau PowerShell menolak menjalankan `firebase`
("running scripts is disabled"), pakai **Command Prompt** atau jalankan
`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.

Notifikasi di Android 13 ke atas: aplikasi meminta izin saat kamu menekan
**Turn on farm alerts**. Tidak perlu `firebase-messaging-sw.js`
(itu khusus Chrome).

**Bagikan ke teman (file APK):**

```
flutter build apk
```

Hasilnya `build/app/outputs/flutter-apk/app-release.apk`. Kirim file itu,
lalu teman menginstalnya (HP akan meminta izin *Install unknown apps*).
APK ini ditandatangani dengan kunci debug: cukup untuk mencoba, belum untuk
Google Play.

### 7b. iPhone (hanya di Mac)

**Yang dibutuhkan:**

- Mac dengan **Xcode** dari App Store (sekitar 15 GB), lalu buka Xcode sekali
  untuk menyelesaikan instalasi dan pasang **iOS Simulator** jika ditawarkan.
- **CocoaPods**: `brew install cocoapods` (butuh Homebrew dari <https://brew.sh>).
- **Simulator** (gratis): `open -a Simulator`, lalu `flutter run`.
- **iPhone asli** (juga gratis): sambungkan iPhone, buka
  `ios/Runner.xcworkspace` di Xcode → **Runner → Signing & Capabilities**
  → **Team**: tambahkan Apple ID kamu (Personal Team). Di iPhone nyalakan
  **Settings → Privacy & Security → Developer Mode**. Lalu `flutter run`.
  Dengan Apple ID gratis, aplikasi berhenti jalan setelah 7 hari; jalankan
  `flutter run` lagi untuk memperbaruinya.

**Firebase di iPhone:** jalankan `flutterfire configure` lagi dan centang
juga **ios**. Tanpa itu, aplikasi di iPhone tetap jalan dalam mode cuaca saja.
Kalau `pod install` mengeluh soal *deployment target*, buka `ios/Podfile`,
ubah baris `platform :ios` menjadi `platform :ios, '15.0'`, lalu jalankan
lagi.

**Yang berbayar di iPhone:** notifikasi push di iPhone butuh kunci APNs dari
**Apple Developer Program** (USD 99 per tahun), yang juga dibutuhkan untuk
TestFlight dan App Store. Login, Firestore dan laporan hama tetap gratis.

---

## 8. Langkah selanjutnya

Setelah aplikasi jalan di Chrome, ini jalur belajar yang disarankan:

1. **Jalankan di Chrome** di kelas (langkah 1–5).
2. **Jalankan di HP Android kamu sendiri** (langkah 7a).
3. **Ubah kodenya untuk lahanmu:** tambahkan kota atau sentra pertanian di
   `lib/models/farm_location.dart`, dan sesuaikan aturan saran di
   `lib/logic/farm_advice.dart` untuk tanaman yang kamu kenal (lada, padi,
   cabai, sawit...).
4. **Kerjakan satu latihan** dari [README](README.md#workshop-exercises)
   atau dari bagian *Latihan lanjutan*, misalnya kalender tanam atau
   pembaca sensor tanah ESP32.
5. **Bagikan aplikasimu:** kirim file APK (langkah 7a), atau taruh versi
   web secara online gratis dengan **Firebase Hosting**:

   ```
   flutter build web
   firebase init hosting
   firebase deploy
   ```

   Saat `firebase init hosting`: pilih project kamu, isi *public directory*
   dengan `build/web`, jawab **Yes** untuk *single-page app*, **No** untuk GitHub,
   dan **No** kalau ditanya menimpa `build/web/index.html`. Hasilnya link `https://<project-kamu>.web.app` yang bisa
   dibuka siapa saja.

Belajar lebih lanjut: <https://docs.flutter.dev/get-started/codelab>
(codelab Flutter pertama) dan <https://firebase.google.com/codelabs>.

---

## Catatan

- Saran di aplikasi adalah **contoh untuk belajar**, bukan rekomendasi
  agronomi resmi.
- Data cuaca dari [Open-Meteo.com](https://open-meteo.com) (CC BY 4.0).
- Kode dirilis dengan [lisensi MIT](LICENSE): bebas dipakai, diubah dan
  dibagikan.
