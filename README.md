[![CI](https://github.com/rafatacherie/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/rafatacherie/myportofolio_mobile/actions/workflows/main.yaml)

### Tugas 7

1. Widget Tree dan Hubungan Parent-Child

    *Widget tree* adalah struktur pohon tempat seluruh tampilan Flutter disusun. Setiap elemen UI merupakan widget, dan sebuah widget dapat berisi widget lain di dalamnya. Widget yang membungkus disebut *parent*, sedangkan widget yang dibungkus disebut *child*.

    Dalam proses layout, parent mengirimkan batasan ukuran (*constraints*) kepada child. Child kemudian menentukan ukurannya sendiri berdasarkan batasan tersebut dan melaporkannya kembali kepada parent. Selanjutnya, parent menentukan posisi child di dalam layout. Ketika parent di-*rebuild*, child juga dapat ikut dibangun ulang.

    Pada proyek ini, struktur widget tree secara garis besar adalah sebagai berikut:

    ```text
    MaterialApp
    └── Scaffold
        ├── AppBar
        └── Padding
            └── Column
                ├── Row
                │   ├── InfoCard
                │   ├── InfoCard
                │   └── InfoCard
                ├── SizedBox
                └── Center
                    └── Column
                        ├── Text
                        └── GridView
                            └── ItemCard
    ```

    Di dalam `ItemCard`, terdapat susunan widget sebagai berikut:

    ```text
    Material
    └── InkWell
        └── Container
            └── Center
                └── Column
                    ├── Icon
                    └── Text
    ```

    Struktur tersebut menunjukkan bahwa setiap widget memiliki peran dan hubungan hierarkis dalam membentuk tampilan aplikasi.

2. Widget yang Digunakan dan Fungsinya

    Berikut adalah widget yang digunakan dalam proyek beserta fungsinya masing-masing:

    | Widget | Fungsi |
    |---|---|
    | `MaterialApp` | Menjadi root aplikasi yang menyediakan konfigurasi tema, judul, navigasi, dan halaman awal (`home`). |
    | `Scaffold` | Menyediakan kerangka dasar halaman, seperti `AppBar` dan `body`, serta menjadi tempat munculnya `SnackBar`. |
    | `AppBar` | Menampilkan bilah judul di bagian atas halaman. |
    | `Text` | Menampilkan teks, seperti judul, identitas, nama tombol, dan pesan sambutan. |
    | `Padding` | Memberikan jarak di sekeliling child widget. |
    | `Column` | Menyusun child widget secara vertikal. |
    | `Row` | Menyusun child widget secara horizontal, seperti tiga `InfoCard` yang ditampilkan sejajar. |
    | `Center` | Menempatkan child widget di tengah area yang tersedia. |
    | `SizedBox` | Memberikan jarak kosong dengan ukuran tertentu. |
    | `GridView.count` | Menampilkan kumpulan kartu tombol dalam bentuk kisi (*grid*) dengan jumlah kolom tetap, yaitu tiga kolom. |
    | `Card` | Menampilkan kartu bergaya Material Design yang dapat memiliki bayangan. Digunakan pada `InfoCard`. |
    | `Container` | Menampung widget lain sekaligus mengatur ukuran, warna, dan padding. |
    | `Material` | Menyediakan permukaan bergaya Material yang dapat diatur warna dan sudut membulatnya. Digunakan sebagai dasar `ItemCard`. |
    | `InkWell` | Membuat area yang dapat ditekan, memberikan efek riak (*ripple*), dan menjalankan fungsi melalui `onTap`. |
    | `Icon` | Menampilkan ikon pada tombol. |
    | `SnackBar` | Menampilkan notifikasi singkat di bagian bawah layar ketika tombol ditekan melalui `ScaffoldMessenger`. |

    Selain widget bawaan Flutter tersebut, proyek ini juga menggunakan beberapa widget buatan sendiri, yaitu:

    - `MyApp`: Widget utama yang menjadi titik awal aplikasi.
    - `MyHomePage`: Widget yang membangun halaman utama aplikasi.
    - `InfoCard`: Widget untuk menampilkan informasi dalam bentuk kartu.
    - `ItemCard`: Widget untuk menampilkan tombol berbentuk kartu yang dilengkapi ikon dan teks.

3. Fungsi MaterialApp dan Alasan Digunakan sebagai Root Widget

    `MaterialApp` merupakan widget yang menyediakan fondasi Material Design untuk aplikasi Flutter. Widget ini mengatur berbagai konfigurasi utama aplikasi, seperti:

    1. **Tema aplikasi:** Mengatur tampilan melalui properti `theme`, seperti warna dan gaya komponen.
    2. **Judul aplikasi:** Menentukan judul aplikasi melalui properti `title`.
    3. **Halaman awal:** Menentukan halaman pertama yang ditampilkan menggunakan properti `home`.
    4. **Navigasi:** Menyediakan sistem navigasi dan pengaturan rute melalui `Navigator`.
    5. **Konfigurasi tampilan:** Menyediakan akses terhadap informasi dan konfigurasi yang dibutuhkan widget di bawahnya, seperti tema dan informasi perangkat.

    `MaterialApp` umumnya digunakan sebagai *root widget* karena menjadi pembungkus utama yang menyediakan konfigurasi dan layanan bagi widget-widget di bawahnya. Dengan demikian, widget lain dapat mengakses informasi tersebut melalui `BuildContext`, misalnya menggunakan `Theme.of(context)` untuk mengambil tema aplikasi.

4. Perbedaan StatelessWidget dan StatefulWidget

    `StatelessWidget` dan `StatefulWidget` merupakan dua jenis widget dalam Flutter yang memiliki perbedaan utama pada pengelolaan state.

    **A. StatelessWidget**

    `StatelessWidget` adalah widget yang tidak menyimpan state internal yang dapat berubah. Tampilan widget ditentukan berdasarkan konfigurasi atau parameter yang diterima melalui konstruktor. Widget ini cocok digunakan untuk tampilan yang relatif tetap.

    Contohnya adalah tampilan halaman menu portofolio yang tidak membutuhkan perubahan state internal.

    **B. StatefulWidget**

    `StatefulWidget` adalah widget yang memiliki objek `State` terpisah untuk menyimpan data yang dapat berubah selama widget digunakan. Perubahan state dapat dilakukan menggunakan `setState()`, yang memberi tahu Flutter untuk membangun ulang tampilan widget.

    Widget ini cocok digunakan untuk tampilan yang perlu berubah berdasarkan interaksi pengguna atau perubahan data, seperti penghitung angka, isian form, checkbox, toggle, animasi, atau data yang dimuat dari jaringan.

    Perbedaan keduanya dapat dilihat pada tabel berikut:

    | Aspek | StatelessWidget | StatefulWidget |
    |---|---|---|
    | State internal | Tidak memiliki state internal yang dapat berubah. | Memiliki objek `State` untuk menyimpan data yang dapat berubah. |
    | Perubahan tampilan | Berdasarkan konfigurasi atau data yang diterima. | Dapat berubah ketika state diperbarui. |
    | Penggunaan | Tampilan yang relatif tetap. | Tampilan yang interaktif atau dinamis. |
    | Pembaruan | Dibangun ulang ketika konfigurasi berubah. | Dapat dibangun ulang melalui `setState()`. |

    Dengan demikian, `StatelessWidget` sebaiknya digunakan ketika tampilan tidak membutuhkan perubahan state internal, sedangkan `StatefulWidget` digunakan ketika tampilan perlu merespons perubahan data atau interaksi pengguna.

5. BuildContext dan Penggunaannya

    `BuildContext` adalah objek yang merepresentasikan lokasi sebuah widget di dalam *widget tree*. Melalui `BuildContext`, sebuah widget dapat mencari dan mengakses informasi dari widget-widget leluhurnya (*ancestor*).

    Beberapa contoh penggunaannya adalah:

    1. `Theme.of(context)`: Mengambil informasi tema aplikasi, seperti warna dan gaya tampilan.
    2. `MediaQuery.of(context)`: Mengambil informasi perangkat, seperti ukuran layar dan orientasi.
    3. `ScaffoldMessenger.of(context)`: Mengakses `ScaffoldMessenger` untuk menampilkan `SnackBar`.

    Di dalam metode `build(BuildContext context)`, parameter `context` merepresentasikan lokasi widget tersebut di dalam widget tree. Ketika digunakan untuk mencari informasi dari ancestor, pencarian dimulai dari posisi widget tersebut ke arah atas pohon.

    Pada proyek ini, `BuildContext` digunakan untuk mengambil warna tema pada `AppBar`, memperoleh lebar layar pada `InfoCard`, serta menampilkan `SnackBar` pada `ItemCard`.

    Dengan demikian, `BuildContext` berperan sebagai penghubung antara sebuah widget dan lingkungan tempat widget tersebut berada dalam struktur widget tree.

6. Hot Reload, Hot Restart, dan Full Restart

    *Hot reload* dan *hot restart* merupakan fitur Flutter yang membantu developer melihat perubahan kode dengan lebih cepat tanpa harus selalu menjalankan ulang aplikasi secara penuh.

    **A. Hot Reload**

    *Hot reload* adalah fitur yang memungkinkan developer menerapkan perubahan kode ke aplikasi yang sedang berjalan tanpa menghilangkan state aplikasi yang sedang aktif. Flutter akan memperbarui kode dan membangun ulang bagian tampilan yang diperlukan.

    Contoh perubahan yang umumnya dapat menggunakan hot reload:

    - Mengubah warna tombol.
    - Mengubah ukuran atau jenis font.
    - Mengubah teks yang ditampilkan.
    - Mengatur ulang tata letak widget.

    **B. Hot Restart**

    *Hot restart* adalah fitur yang menjalankan ulang aplikasi dari fungsi `main()`. Berbeda dengan hot reload, state aplikasi yang sedang berjalan akan direset dan kembali ke kondisi awal.

    Hot restart diperlukan ketika perubahan kode membutuhkan proses inisialisasi ulang, misalnya:

    - Mengubah isi fungsi `main()` atau inisialisasi variabel global dan static.
    - Mengubah proses inisialisasi state yang dijalankan melalui `initState()`.
    - Mengubah tipe widget dari `StatelessWidget` menjadi `StatefulWidget` atau sebaliknya.
    - Ketika perubahan kode tidak dapat diterapkan dengan hot reload.

    **C. Full Restart**

    *Full restart* dilakukan dengan menghentikan aplikasi yang sedang berjalan, kemudian menjalankannya kembali. Proses ini diperlukan ketika perubahan melibatkan konfigurasi atau kode native pada platform Android/iOS yang tidak dapat diterapkan hanya dengan hot reload atau hot restart.

    Contohnya:

    - Mengubah konfigurasi Gradle atau `AndroidManifest.xml`.
    - Mengubah berkas konfigurasi pada platform iOS.
    - Menambahkan plugin yang memerlukan konfigurasi native.
    - Mengubah konfigurasi build aplikasi.

    Dengan demikian, hot reload cocok digunakan untuk mempercepat proses pengembangan ketika melakukan perubahan kecil. Hot restart digunakan ketika aplikasi perlu menginisialisasi ulang state, sedangkan full restart diperlukan ketika perubahan melibatkan konfigurasi atau kode native platform.

---

### Penggunaan AI Tugas 7

Dalam tugas ini, saya menggunakan Claude untuk membantu mengimplementasikan persyaratan Tugas 7 pada proyek Flutter, termasuk penyesuaian kode dan tampilan aplikasi agar sesuai dengan ketentuan tugas.

**Lampiran Prompting:**
- **Tampilan Menu**: Bagaimana cara menyesuaikan dan mengimplementasikan kode pada proyek Flutter ini agar memenuhi seluruh persyaratan yang telah ditentukan dalam Tugas 7?

**AI Disclosure & Analisis**
- **Tools yang Digunakan**: Claude
- **Analisis Keterbatasan AI**: Saat membantu mengimplementasikan persyaratan tugas, terdapat beberapa masalah pada tampilan aplikasi, seperti tombol yang mengalami *overflow* sehingga tata letak tidak sesuai dengan ukuran layar. Kode yang diberikan AI belum sepenuhnya menghasilkan tampilan yang diharapkan sehingga masih diperlukan penyesuaian.
- **Perbaikan Manual (oleh Saya)**: Untuk mengatasi masalah tersebut, saya memeriksa kembali kode dan menyesuaikan ukuran serta tata letak widget yang mengalami *overflow*. Perbaikan dilakukan agar seluruh elemen dapat ditampilkan dengan baik, tidak saling bertumpuk, dan tetap sesuai dengan ukuran layar.

---

### Tugas 8

1. Perbedaan `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`
    
    `Navigator.push()` menambahkan route baru di atas tumpukan (*stack*) route, sehingga halaman sebelumnya tetap ada di bawahnya dan pengguna bisa kembali dengan tombol Back. `Navigator.pushReplacement()` mengganti route yang sedang tampil dengan route baru, jadi route lama dibuang dari stack dan tidak bisa dikembalikan dengan tombol Back. `Navigator.pop()` menghapus route teratas dan menampilkan route di bawahnya; pada proyek ini `pop` dipakai untuk menutup `AlertDialog` lewat tombol OK. 
    
    Formulir pengalaman dari kartu aksi dibuka dengan `Navigator.push()` (di `onTap` milik `ItemCard`), sehingga pengguna dapat kembali dengan tombol Back. Opsi Home pada drawer memakai `Navigator.pushReplacement()` ke `MyHomePage()`: halaman formulir yang sedang tampil diganti dengan halaman utama, sehingga dari halaman formulir pengguna langsung sampai ke halaman utama tanpa menumpuk halaman formulir di belakangnya. Karena formulir dibuka dari halaman utama dengan `push`, di bawah stack masih ada instance halaman utama sebelumnya; `pushReplacement` hanya mengganti route yang paling atas.

2. Struktur `Scaffold`, `AppBar`, dan `Drawer` untuk menjaga konsistensi
    
    `Scaffold` menyediakan kerangka yang sama di setiap halaman (bar atas, drawer, isi halaman, dan tempat `SnackBar`), sehingga pengguna selalu menemukan elemen navigasi di posisi yang sama. `AppBar` memberi judul dan identitas visual halaman, sedangkan `Drawer` dibuat sekali sebagai widget `LeftDrawer` lalu dipakai di halaman utama, form proyek, dan form pengalaman, jadi menu navigasinya identik di semua halaman dan hanya perlu diubah di satu tempat.
    
    Contoh pemakaian warna tema: `Colors.indigo` dipakai pada `AppBar` halaman form proyek dan form pengalaman, pada `DrawerHeader`, dan pada tombol Simpan. Halaman utama memakai `colorScheme.primary` yang berasal dari seed `Colors.indigo` di `main.dart`, sehingga warna bar atas konsisten di semua halaman.

3. Pemilihan tata letak formulir
    
    Formulir disusun sebagai `Form` yang membungkus `SingleChildScrollView` berisi `Column` dengan `crossAxisAlignment.start`. `Column` dipilih karena field formulir disusun secara vertikal, satu per baris, sehingga mudah dibaca dan diisi berurutan. Setiap field dibungkus `Padding` agar ada jarak antar-field dan terhadap tepi layar, sehingga tampilan tidak terlalu rapat.
    
    `SingleChildScrollView` berperan penting saat ruang layar terbatas, misalnya di ponsel berlayar kecil atau saat papan ketik tampil menutupi sebagian layar. Tanpa itu, konten yang melebihi tinggi layar akan overflow dan tombol Save bisa tidak terjangkau. Pada kedua formulir, scroll memungkinkan semua field dan tombol Save tetap dijangkau dengan menggulir halaman.

4. Peran `GlobalKey<FormState>`, `validator`, dan `validate()`

    `GlobalKey<FormState>` adalah pegangan unik ke state `Form`, sehingga tombol Simpan (yang berada di luar field) dapat memanggil `validate()` dan `reset()` pada seluruh form. `validator` adalah fungsi pada tiap field yang mengembalikan teks pesan kesalahan bila isian tidak memenuhi aturan, atau `null` bila valid. `validate()` menjalankan semua `validator`, menampilkan pesan kesalahan di bawah field yang tidak valid, lalu mengembalikan `true` hanya jika semua field valid; hasilnya dipakai pada `if (_formKey.currentState!.validate())` sebelum `showDialog()` ditampilkan.
    
    Contoh nilai yang ditolak: nama pengalaman berisi hanya spasi (`"   "`) ditolak karena setelah `trim()` kosong; tanggal selesai yang lebih awal dari tanggal mulai ditolak; dan deskripsi lebih dari 1000 karakter ditolak. Memilih jenis input atau papan ketik saja belum cukup karena input hanya membatasi cara pengisian, bukan aturan maknanya. Teks bebas pada `TextFormField` tetap bisa dikosongkan, diisi spasi, atau melewati batas panjang, dan date picker memang mencegah salah format tanggal tetapi tidak menjamin tanggal selesai berada setelah tanggal mulai, sehingga validasi tetap diperlukan.

---

### Penggunaan AI Tugas 8

Dalam tugas ini, saya menggunakan Claude untuk membantu mengimplementasikan persyaratan Tugas 8 pada proyek Flutter, termasuk penyesuaian kode dan tampilan aplikasi agar sesuai dengan ketentuan tugas.

**Lampiran Prompting:**
- **Tampilan Fitur**: Bagaimana mengimplementasikan seluruh persyaratan yang telah ditentukan dalam Tugas 8 ke dalam proyek Flutter ini?

**AI Disclosure & Analisis**
- **Tools yang Digunakan**: Claude
- **Analisis Keterbatasan AI**: AI terkadang menentukan sendiri field yang perlu dimasukkan ke dalam form, sehingga terdapat perbedaan field dengan yang terdapat pada website.
- **Perbaikan Manual (oleh Saya)**: Saya meninjau kembali field pada form, kemudian menyesuaikannya dengan field yang diminta pada website agar form yang dibuat sesuai dengan website tersebut.

---

### Tugas 9

1. Mengapa menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` dibandingkan `Map<String, dynamic>` secara langsung dari widget?**

    `@JsonSerializable` digunakan agar proses konversi antara model Dart dan JSON lebih terstruktur tanpa perlu menuliskan prosesnya berulang kali di setiap widget. Dengan bantuan `build_runner`, method `fromJson()` dan `toJson()` dapat dibuat secara otomatis berdasarkan atribut yang sudah didefinisikan di dalam model. Cara ini juga membantu mengurangi kesalahan saat menuliskan nama atribut JSON secara manual.

    Anotasi `fieldRename: FieldRename.snake` berfungsi menyesuaikan penamaan atribut Dart yang menggunakan format *camelCase*, seperti `techStack`, menjadi *snake_case*, yaitu `tech_stack`, sesuai dengan format yang digunakan Django REST Framework (DRF). Selain itu, `@JsonKey(includeToJson: false)` pada atribut `id` memastikan bahwa ID tidak ikut dikirim dalam body `POST`, karena UUID untuk data baru akan dibuat oleh server.

    Salah satu contoh bug yang dapat ditangani adalah pada atribut `project_image_url` di model `Project`. Atribut ini bersifat opsional sehingga API bisa saja mengembalikan nilai `null`. Jika nilai tersebut langsung diperlakukan sebagai `String`, aplikasi dapat mengalami error `type 'Null' is not a subtype of type 'String'`. Untuk mengatasinya, digunakan `@JsonKey(defaultValue: '')` sehingga nilai yang tidak tersedia atau bernilai `null` akan diganti dengan string kosong. Setelah itu, aplikasi dapat memeriksa `isNotEmpty` sebelum menampilkan gambar.

2. Mengapa Future untuk FutureBuilder diinisialisasi di dalam initState(), dan mengapa ApiClient menggunakan ApiException daripada mengembalikan null pada respons HTTP non-2xx?**

    Pada Flutter, method `build()` dapat dijalankan berkali-kali ketika terjadi perubahan tampilan, misalnya setelah `setState()` dipanggil atau ketika pengguna membuka drawer. Jika pemanggilan `getProjects()` diletakkan langsung di dalam `build()`, aplikasi bisa membuat `Future` baru setiap kali halaman dibangun ulang. Akibatnya, permintaan HTTP dapat terkirim berulang kali dan halaman kembali menampilkan indikator loading meskipun data sebelumnya sudah berhasil dimuat.

    Untuk menghindari hal tersebut, `Future` disimpan ke dalam variabel `_projectsFuture` dan diinisialisasi melalui `initState()`. Method ini hanya dijalankan satu kali ketika objek `State` pertama kali dibuat. Jika data perlu dimuat ulang, misalnya ketika pengguna menekan tombol Retry atau melakukan *pull-to-refresh*, pemanggilan API dilakukan kembali melalui method `_reload()`.

    Penggunaan `ApiException` juga memungkinkan kesalahan dari server diketahui dan ditangani dengan lebih jelas. Informasi seperti `statusCode` dan pesan kesalahan dapat digunakan oleh UI untuk menentukan respons yang sesuai. Jika `ApiClient` hanya mengembalikan `null`, aplikasi akan kesulitan membedakan apakah permintaan gagal atau server memang mengembalikan data kosong. Sebagai contoh, ketika token tidak valid dan server memberikan HTTP 401, aplikasi dapat menangani masalah autentikasi tersebut, misalnya dengan mengarahkan pengguna untuk login kembali, alih-alih menampilkan pesan bahwa proyek tidak ditemukan.

3. Apa perbedaan SessionAuthentication milik Django dengan TokenAuthentication milik DRF, dan mengapa myportofolio_mobile menggunakan TokenAuthentication sementara SessionAuthentication tetap diaktifkan?**

    `SessionAuthentication` menggunakan sesi yang dikelola oleh server Django dan disimpan di browser melalui cookie `sessionid`. Cara ini umum digunakan pada aplikasi web karena browser dapat mengirimkan cookie secara otomatis ketika pengguna melakukan permintaan ke server. Untuk permintaan yang mengubah data, seperti `POST`, `PUT`, `PATCH`, dan `DELETE`, autentikasi ini juga memerlukan token CSRF sebagai perlindungan terhadap serangan *Cross-Site Request Forgery*.

    Berbeda dengan itu, `TokenAuthentication` menggunakan token yang diberikan oleh server setelah pengguna berhasil login melalui endpoint `POST /api/v1/auth/token/`. Pada proyek `myportofolio_mobile`, token tersebut disimpan di dalam `AuthState` dan dikirimkan melalui header `Authorization: Token <key>` setiap kali aplikasi melakukan permintaan yang membutuhkan autentikasi.

    `TokenAuthentication` digunakan pada aplikasi Flutter karena komunikasi dengan backend dilakukan melalui HTTP API dan tidak bergantung pada cookie yang biasanya digunakan oleh browser. Sementara itu, `SessionAuthentication` tetap diaktifkan agar backend Django masih dapat melayani aplikasi web yang menggunakan autentikasi berbasis sesi. Keduanya dapat digunakan secara bersamaan sesuai dengan kebutuhan masing-masing client, selama sudah dikonfigurasi dalam `DEFAULT_AUTHENTICATION_CLASSES` pada backend.

4. Apa peran job build dan build_apk dalam pipeline .github/workflows/main.yaml, serta mengapa file *.g.dart dimasukkan ke .gitignore?**

    Job `build` menggunakan workflow `VeryGoodOpenSource/very_good_workflows` melalui `flutter_package.yml@v2` untuk menjalankan pemeriksaan terhadap proyek Flutter. Di dalamnya terdapat beberapa tahapan, seperti menyiapkan lingkungan kerja, menginstal dependensi, memeriksa format kode, menjalankan *static analysis*, dan melakukan pengujian. Proses ini membantu memastikan bahwa kode yang dikirim ke repository tidak memiliki masalah yang dapat terdeteksi sebelum aplikasi dibangun.

    Setelah itu, job `build_apk` bertugas membangun aplikasi Flutter menjadi file APK dengan konfigurasi release. Job ini bergantung pada keberhasilan job `build`, sehingga proses pembuatan APK baru dilanjutkan setelah pemeriksaan sebelumnya berhasil. File APK yang dihasilkan kemudian diunggah sebagai artefak GitHub Actions dengan nama `app-release-apk`, sehingga dapat diunduh untuk diuji.

    File `*.g.dart` dimasukkan ke dalam `.gitignore` karena merupakan hasil generate dari `build_runner`, bukan kode sumber yang ditulis secara langsung. File ini dapat dibuat kembali berdasarkan anotasi dan model yang sudah ada di repository. Karena itu, menyimpannya di Git tidak terlalu diperlukan dan justru berpotensi menimbulkan duplikasi kode, konflik saat melakukan merge, atau perbedaan antara file generated dengan model terbaru.

    Walaupun tidak disimpan di repository, file `*.g.dart` tetap dapat digunakan oleh CI/CD karena workflow dapat menjalankan `build_runner` untuk membuatnya kembali sebelum proses analisis dan build dilakukan. Jadi, memasukkan file tersebut ke `.gitignore` tidak menghambat proses CI/CD selama tahap generate sudah dijalankan dengan benar.

---

### Penggunaan AI Tugas 9

Dalam pengerjaan Tugas 9, saya menggunakan Claude untuk membantu mengimplementasikan *model experience* pada proyek Flutter dengan mengikuti pola implementasi *model project* yang terdapat pada tutorial, serta menyesuaikannya dengan ketentuan tugas.

**Lampiran Prompting:**
- **Implementasi Tampilan Fitur:** Bagaimana cara mengimplementasikan *model experience* pada proyek Flutter dengan mengikuti pola implementasi *model project* yang terdapat pada tutorial?

**AI Disclosure & Analisis**
- **Tools yang Digunakan:** Claude
- **Analisis Keterbatasan AI:** AI terkadang melakukan perubahan pada *style* tampilan seiring dengan proses implementasi fitur, meskipun perubahan tersebut tidak diperlukan dan tidak sesuai dengan desain awal proyek.
- **Perbaikan Manual (oleh Saya):** Saya memeriksa kembali kode yang dihasilkan AI untuk memastikan *style* tampilan tetap konsisten dengan desain awal proyek. Selain itu, saya melakukan penyesuaian secara manual pada tata letak dan elemen tampilan agar hasil implementasi lebih rapi dan sesuai dengan keseluruhan desain aplikasi.

---

### Fitur integrasi

- Daftar Projects dapat dibaca secara publik dari `GET /api/v1/projects/`.
- Daftar Experiences dapat dibaca secara publik dari `GET /api/v1/experience/`.
- Penambahan Project dan Experience menggunakan `POST` dengan header `Authorization: Token <key>`.
- Form penambahan meminta login. Jika server menolak token dengan `401`, sesi lokal dihapus dan pengguna diminta login kembali.
- Daftar mendukung refresh, tampilan loading, error dengan tombol Retry, dan keadaan kosong. Ketuk item untuk melihat detailnya.
- Detail Project menampilkan data proyek beserta `star_count`, `is_starred`, dan `starred_by_names` yang dikirim API.

### Backend

- **Repositori Django:** `https://github.com/rafatacherie/myportofolio`
- **URL API yang sudah deploy:** `http://rafata-zahi-myportofolio.pws.cs.ui.ac.id`
- Endpoint yang dipakai aplikasi: `/api/v1/projects/`, `/api/v1/experience/`, dan `/api/v1/auth/token/`.

Untuk backend lokal, jalankan Django dengan `python manage.py runserver`. Android Emulator mengakses host komputer melalui `http://10.0.2.2:8000`; Chrome pada komputer yang sama memakai `http://localhost:8000`.

### Setup dan menjalankan aplikasi

Pastikan Flutter dan Dart SDK tersedia, lalu jalankan perintah berikut dari direktori proyek:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

Untuk Android Emulator, jalankan `flutter run` tanpa define agar aplikasi memakai default `http://10.0.2.2:8000`. Untuk backend yang sudah deploy, ganti nilai `API_BASE_URL` dengan URL publik backend, misalnya `flutter run -d chrome --dart-define=API_BASE_URL=https://<domain-backend>`.

Kode serialisasi hasil code generation memakai berkas `*.g.dart`. Berkas tersebut dikecualikan dari Git dan analyzer; jalankan `build_runner` setelah mengubah model JSON.

### Alur pemeriksaan end-to-end

1. Jalankan backend Django dan Flutter dengan base URL yang sesuai perangkat.
2. Buka **View Projects** atau **View Experiences** saat belum login; daftar tetap bisa dibaca.
3. Pilih **Add Project** atau **Add Experience**. Aplikasi akan meminta login sebelum form dibuka.
4. Isi dan simpan form. Periksa entri baru di halaman admin/web Django, lalu tarik daftar untuk memuat ulang.
5. Untuk memeriksa penanganan token kedaluwarsa, cabut token yang dipakai dari Django Admin, lalu kirim form. Aplikasi harus menghapus sesi dan meminta login kembali.
6. Gunakan **Logout** untuk mencabut token dan mengakhiri sesi.

### CI/CD

Workflow GitHub Actions berada di `.github/workflows/main.yaml`. Workflow menjalankan pemeriksaan Flutter melalui `very_good_workflows`, membuat kode JSON, membangun APK release, lalu mengunggah artefak bernama `app-release-apk`. Buka tab **Actions**, pilih run yang berhasil, lalu unduh artefak dari bagian **Artifacts**.

---