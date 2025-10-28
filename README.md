# **TUGAS 5 - Pertemuan 7: Kalkulator Uang Kembalian (Dart)**

## **Identitas**

* **Nama:** Fina Julianti
* **NIM:** H1D023119
* **Shift:** E
* **Program Studi:** Informatika
* **Universitas:** Universitas Jenderal Soedirman

---

## **Deskripsi Singkat**

Program ini merupakan aplikasi berbasis **Command Line Interface (CLI)** sederhana yang berfungsi untuk menghitung **uang kembalian** dari suatu transaksi dan menampilkan rincian **pecahan uang** yang digunakan untuk mengembalikan jumlah tersebut.

Seluruh logika program ditulis dalam satu file, yaitu `main.dart`, agar mudah dijalankan dan dikumpulkan melalui platform seperti DartPad atau terminal.

---

## **Fungsi dan Alur Program (`main.dart`)**

Secara garis besar, alur kerja program adalah sebagai berikut:

1. Menentukan nilai **total belanja** dan **uang yang dibayar** (diset langsung di dalam kode).
2. Menghitung **jumlah kembalian** dengan rumus:

   ```
   kembalian = uangDibayar - totalBelanja
   ```
3. Menyimpan daftar pecahan uang (Rp100.000 hingga Rp100) ke dalam sebuah list.
4. Menggunakan perulangan untuk menghitung jumlah lembar dari setiap pecahan yang dibutuhkan untuk memenuhi nilai kembalian.
5. Menampilkan hasil perhitungan berupa rincian pecahan dan sisa kembalian (jika ada).

---

## **Contoh Output**

Berikut contoh hasil keluaran program sesuai dengan nilai yang ada di dalam kode saat ini:

```
=== Kalkulator Uang Kembalian ===

Total belanja : Rp37200
Uang dibayar  : Rp50000
Kembalian     : Rp12800

Rincian pecahan kembalian:

Rp10000 x 1 lembar
Rp2000 x 1 lembar
Rp500 x 1 lembar
Rp200 x 1 lembar
Rp100 x 1 lembar

Kembalian pas, tidak ada sisa.
```

---

## **Penjelasan Kode**

Berikut penjelasan singkat mengenai struktur dan fungsi dari kode di dalam `main.dart`:

* **`import 'dart:async';`**
  Digunakan agar program dapat memanfaatkan `Future.delayed()` untuk menunda tampilan output beberapa milidetik, sehingga hasil tidak langsung muncul sekaligus. Hal ini membuat tampilan lebih teratur dan mudah dibaca.

* **Deklarasi variabel**

  ```dart
  int totalBelanja = 37200;
  int uangDibayar = 50000;
  ```

  Variabel diset secara manual di dalam kode. Nilainya dapat diganti sesuai kebutuhan atau dikembangkan untuk menerima input dari pengguna.

* **Perhitungan kembalian**

  ```dart
  int kembalian = uangDibayar - totalBelanja;
  ```

  Menghitung jumlah uang kembalian berdasarkan total belanja dan jumlah uang yang dibayar.

* **Daftar pecahan uang**

  ```dart
  List<int> pecahan = [100000, 50000, 20000, 10000, 5000, 2000, 1000, 500, 200, 100];
  ```

  List ini berfungsi sebagai referensi pecahan uang yang digunakan dalam proses perhitungan.

* **Perulangan untuk menghitung jumlah lembar tiap pecahan**

  ```dart
  for (int uang in pecahan) {
      int jumlahLembar = kembalian ~/ uang;
      if (jumlahLembar > 0) {
          print("Rp$uang x $jumlahLembar lembar");
          kembalian %= uang;
          await Future.delayed(Duration(milliseconds: 200));
      }
  }
  ```

  Operator `~/` digunakan untuk pembagian bulat, sedangkan `%` digunakan untuk menghitung sisa kembalian.

* **Percabangan kondisi akhir**
  Menampilkan apakah masih ada sisa kembalian yang tidak dapat dipecah, atau jika kembalian sudah pas.

---

## **Kesimpulan**

Program **Kalkulator Uang Kembalian** ini menunjukkan penerapan dasar pemrograman Dart yang meliputi:

* penggunaan **variabel**,
* **perulangan** (`for`),
* **percabangan** (`if`),
* serta **list** dan **operator aritmetika** (`~/` dan `%`).

Selain itu, program juga menampilkan konsep **pengendalian waktu output** menggunakan `Future.delayed()`, sehingga hasil tampil dengan jeda yang lebih nyaman untuk dibaca.


