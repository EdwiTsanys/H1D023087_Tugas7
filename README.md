# M Edwi Tsanystya Raihan - H1D023087 - Shift A->F - Tugas 7

Aplikasi Flutter dengan tampilan modern yang menampilkan fitur login, dashboard, dan about page dengan UI yang menarik.

## 📱 Fitur Aplikasi

- **Login System**: Autentikasi user dengan username dan password
- **Dashboard**: Halaman utama dengan quick actions dan greeting
- **About Page**: Informasi detail tentang aplikasi
- **Side Navigation**: Menu navigasi dengan logout functionality
- **Local Storage**: Penyimpanan data user menggunakan SharedPreferences

## 🎨 Design Features

- **Modern UI**: Gradient backgrounds dan card-based layouts
- **Color Scheme**: Konsisten menggunakan Deep Purple theme
- **Interactive Elements**: Button dan card dengan hover effects
- **Responsive Design**: Layout yang adaptif untuk berbagai ukuran layar

## 📂 Struktur Kode (lib/)

### 1. **main.dart** - Entry Point Aplikasi
```dart
void main() => runApp(const MyApp());
```

**Penjelasan:**
- **`MyApp` Class**: Widget utama yang mengatur konfigurasi aplikasi
- **Theme Configuration**: Menggunakan `ThemeData` dengan Deep Purple color scheme
- **Material Design**: Implementasi Material Design dengan custom styling
- **App Bar Theme**: Kustomisasi tampilan AppBar dengan warna dan elevation
- **Button Theme**: Styling untuk ElevatedButton dengan rounded corners
- **Navigation**: Mengarahkan ke LoginPage sebagai halaman awal

**Key Components:**
- `MaterialApp`: Root widget untuk aplikasi Material Design
- `ThemeData.colorScheme`: Pengaturan skema warna aplikasi
- `ElevatedButtonThemeData`: Kustomisasi styling tombol

---

### 2. **login_page.dart** - Halaman Autentikasi
```dart
class LoginPage extends StatefulWidget
```

**Penjelasan:**
- **StatefulWidget**: Menggunakan state untuk mengelola input user
- **TextEditingController**: Mengelola input username dan password
- **SharedPreferences**: Menyimpan data login secara lokal
- **Gradient Background**: Background dengan gradient purple ke pink
- **Card Layout**: Form login dalam card dengan shadow dan rounded corners

**Key Methods:**
- `_saveUsername()`: Menyimpan username ke local storage
- `_showInput()`: Method untuk membuat input field dengan custom styling
- `_showDialog()`: Menampilkan dialog sukses/error login

**UI Components:**
- **Container dengan Gradient**: Background visual yang menarik
- **Card dengan Elevation**: Form container dengan shadow
- **TextField Custom**: Input dengan icon dan rounded border
- **Validation Logic**: Pengecekan username: "admin", password: "admin"

---

### 3. **home_page.dart** - Dashboard Utama
```dart
class HomePage extends StatefulWidget
```

**Penjelasan:**
- **Welcome Card**: Greeting card dengan gradient background dan informasi user
- **Quick Actions Grid**: Grid layout dengan 4 action cards (Dashboard, Settings, Notifications, Help)
- **User Data**: Menampilkan nama user dari SharedPreferences
- **Interactive Cards**: Cards yang dapat diklik dengan InkWell

**Key Methods:**
- `_loadUsername()`: Mengambil username dari local storage
- `_buildQuickActionCard()`: Method untuk membuat card action dengan parameter customizable

**UI Elements:**
- **Gradient Container**: Background dengan gradient subtle
- **GridView**: Layout grid 2x2 untuk quick actions
- **Color-coded Cards**: Setiap action memiliki warna yang berbeda (Blue, Orange, Red, Green)
- **Icon Integration**: Setiap card memiliki icon yang representatif

---

### 4. **about_page.dart** - Halaman Informasi
```dart
class AboutPage extends StatelessWidget
```

**Penjelasan:**
- **App Information Display**: Menampilkan informasi lengkap tentang aplikasi
- **Card-based Layout**: Informasi disusun dalam cards yang terpisah
- **Developer Info**: Informasi pengembang dan teknologi yang digunakan
- **Feature List**: Daftar fitur aplikasi dengan bullet points

**Key Components:**
- **Header Card**: Card utama dengan gradient dan icon besar
- **Info Cards**: Multiple cards dengan informasi berbeda
- **`_buildInfoCard()` Method**: Method reusable untuk membuat information cards

**Information Categories:**
- **Developer**: Info pengembang (H1D023087)
- **Technology**: Stack teknologi (Flutter & Dart)
- **Features**: Daftar fitur aplikasi
- **Contact**: Informasi kontak dan feedback

---

### 5. **sidemenu.dart** - Navigasi Samping
```dart
class Sidemenu extends StatelessWidget
```

**Penjelasan:**
- **Drawer Navigation**: Menu navigasi slide dari kiri
- **Custom Header**: Header dengan gradient dan avatar
- **Menu Items**: Item menu dengan icon, title, dan subtitle
- **Logout Functionality**: Fitur logout dengan confirmation dialog

**Key Methods:**
- `_buildMenuItem()`: Method untuk membuat custom menu item
- **Navigation Logic**: Menggunakan `Navigator.pushReplacement` untuk berpindah halaman
- **Dialog Confirmation**: Alert dialog untuk konfirmasi logout

**UI Features:**
- **Gradient Header**: Header dengan avatar dan welcome text
- **Custom ListTile**: Menu items dengan styling custom
- **Color Coding**: Different colors untuk menu biasa dan logout
- **Version Display**: Informasi versi di bagian bawah

## 🔧 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.x.x  # Local storage
```

**SharedPreferences**: Digunakan untuk menyimpan data user (username) secara lokal

## 🚀 Cara Menjalankan

1. **Clone project**
2. **Install dependencies**: `flutter pub get`
3. **Run aplikasi**: `flutter run`
4. **Login credentials**: 
   - Username: `admin`
   - Password: `admin`

## 📊 Arsitektur Aplikasi

```
lib/
├── main.dart           # Entry point & theme configuration
├── login_page.dart     # Authentication & user input
├── home_page.dart      # Dashboard & main interface
├── about_page.dart     # Application information
└── sidemenu.dart       # Navigation & menu system
```

## 🎯 Konsep Programming yang Diimplementasikan

1. **State Management**: StatefulWidget untuk mengelola state
2. **Navigation**: Navigator.push/pushReplacement untuk routing
3. **Local Storage**: SharedPreferences untuk data persistence
4. **Widget Reusability**: Custom widgets yang dapat digunakan ulang
5. **Custom Styling**: ThemeData dan custom widget styling
6. **Responsive Design**: Layout yang adaptif
7. **User Input Validation**: Form validation dan error handling

## Screnshoot Tampilan
<img width="613" height="876" alt="Image" src="https://github.com/user-attachments/assets/fe27335c-b6b5-40b8-97d2-45f45859c192" />
<img width="619" height="866" alt="Image" src="https://github.com/user-attachments/assets/a29f8a56-5962-42a6-a222-206ea68b1597" />
<img width="619" height="881" alt="Image" src="https://github.com/user-attachments/assets/8cc9c4b1-efe1-44d9-8aed-ec0f21f13157" />
<img width="617" height="881" alt="Image" src="https://github.com/user-attachments/assets/b41fc2c6-3fd1-4cea-8ede-b9411e218d0c" />
<img width="614" height="875" alt="Image" src="https://github.com/user-attachments/assets/79ce284d-2f7e-459e-8ce6-e0af7ca5b906" />
<img width="615" height="877" alt="Image" src="https://github.com/user-attachments/assets/c71b996a-bda6-492a-911a-f881bafd4c28" />
<img width="622" height="874" alt="Image" src="https://github.com/user-attachments/assets/d1820e91-d643-4315-ac82-6f29bbd6ee8a" />
