# Flight ETL Benchmark: CSV vs Parquet dengan PySpark

**Proyek Akhir Big Data**  
**Kategori A: Batch ETL & Parquet Benchmark**

**Kelompok:** Ada2 Ji Itu

**Repositori:** https://github.com/AhmadFauzanSyalwahOld/UAS-BIG-DATA

---

## 1. Deskripsi Proyek

Proyek ini berfokus pada implementasi pipeline Extract, Transform, Load (ETL) menggunakan PySpark terhadap dataset penerbangan dari Bureau of Transportation Statistics (BTS).

Data penerbangan periode 2022–2026 diproses melalui tahapan ingestion, pemeriksaan schema, pembersihan data, transformasi, validasi, dan penyimpanan ke dalam format CSV serta Parquet.

Proyek ini juga mencakup benchmarking untuk membandingkan performa kedua format penyimpanan berdasarkan ukuran file, waktu pembacaan, waktu penulisan, dan waktu query agregasi. Selain itu, dilakukan pengujian Pandas dan PySpark serta kajian optimasi performa PySpark pada lingkungan lokal.

## 2. Tujuan

1. Membangun pipeline ETL menggunakan PySpark.
2. Melakukan ingestion dataset penerbangan periode 2022–2026.
3. Memeriksa struktur, kualitas, dan kelengkapan data.
4. Melakukan transformasi dan validasi menggunakan PySpark DataFrame API.
5. Menyimpan hasil ETL dalam format CSV dan Parquet.
6. Membandingkan ukuran penyimpanan dan performa pemrosesan kedua format.
7. Membandingkan performa Pandas dan PySpark pada proses pembacaan serta agregasi data.
8. Mengevaluasi konfigurasi dan optimasi performa PySpark.
9. Menyajikan hasil eksperimen dalam bentuk tabel dan visualisasi.

## 3. Anggota dan Pembagian Tugas

### 3.1 Pembagian Tanggung Jawab Utama

| No. | Anggota | Tanggung Jawab |
|---:|---|---|
| 1 | Muhammad Aqsha Ridwan (Aqsha) | Implementasi ETL Pipeline |
| 2 | Ikky | Benchmarking CSV dan Parquet |
| 3 | Ahmad Fauzan Syalwah | Optimasi Performa PySpark |

### 3.2 Ruang Lingkup Pekerjaan

**Aqsha – Implementasi ETL Pipeline**
- Implementasi proses ingestion dataset.
- Pemeriksaan schema dan struktur data.
- Pembersihan dan transformasi data.
- Penanganan missing value.
- Pemeriksaan duplikasi.
- Validasi hasil ETL.
- Penyimpanan hasil ke format CSV dan Parquet.

**Ikky – Benchmarking CSV dan Parquet**
- Persiapan dataset untuk pengujian.
- Pengukuran ukuran penyimpanan.
- Pengujian waktu pembacaan CSV dan Parquet.
- Pengujian waktu penulisan CSV dan Parquet.
- Pengujian query dan agregasi.
- Rekapitulasi serta analisis hasil benchmark.

**Ahmad Fauzan Syalwah – Optimasi Performa PySpark**
- Pemeriksaan konfigurasi Spark dan lingkungan eksekusi.
- Evaluasi penggunaan resource pada pemrosesan lokal.
- Analisis partisi dan konfigurasi Spark.
- Evaluasi karakteristik lazy evaluation.
- Pengujian dan evaluasi performa proses pembacaan serta agregasi.
- Dokumentasi konfigurasi dan hasil evaluasi performa PySpark.

Seluruh anggota tetap berkolaborasi dalam integrasi, review, pengujian, dan finalisasi proyek.

## 4. Dataset

### 4.1 Sumber Data

Dataset menggunakan **Reporting Carrier On-Time Performance** yang disediakan oleh Bureau of Transportation Statistics (BTS), Amerika Serikat.

- Sumber: Bureau of Transportation Statistics.
- Portal dataset: https://transtats.bts.gov/PREZIP/
- Periode penelitian: 2022–2026.
- Format data mentah: CSV dalam arsip ZIP.
- Kategori: data penerbangan dan ketepatan waktu penerbangan.

### 4.2 Karakteristik Dataset

| Informasi | Hasil |
|---|---:|
| Periode dataset | 2022–2026 |
| Arsip ZIP | 58 |
| Total ukuran arsip ZIP | 1,57 GB |
| File CSV hasil ekstraksi | 58 |
| Total ukuran CSV mentah | 14,1380 GB |
| Total record | 33.579.739 |
| Kolom awal | 110 |
| Kolom yang digunakan | 36 |
| Periode bulanan tersedia | 58 bulan |
| Periode bulanan tidak tersedia | 2 bulan |

### 4.3 Distribusi Dataset per Tahun

| Tahun | Jumlah File |
|---|---:|
| 2022 | 12 |
| 2023 | 12 |
| 2024 | 12 |
| 2025 | 12 |
| 2026 | 10 |
| **Total** | **58** |

Catatan: data tahun 2026 hanya mencakup 10 bulan yang tersedia dari sumber BTS.

### 4.4 Distribusi Record per Tahun

| Tahun | Jumlah Record | Persentase |
|---|---:|---:|
| 2022 | 6.729.125 | 20,04% |
| 2023 | 6.847.899 | 20,39% |
| 2024 | 7.079.061 | 21,08% |
| 2025 | 7.001.619 | 20,85% |
| 2026 | 5.922.035 | 17,64% |
| **Total** | **33.579.739** | **100%** |

## 5. Environment dan Teknologi

Pengembangan dan pengujian dilakukan pada komputer lokal dengan sistem operasi Windows 64-bit.

| Komponen | Versi/Konfigurasi |
|---|---|
| Sistem Operasi | Windows 64-bit |
| Processor | Intel Core i3-1215U |
| RAM | 16 GB |
| Python | 3.13.2 |
| PySpark | 4.3.0 |
| Apache Spark | 4.3.0 |
| Java | Temurin JDK 17.0.21.1 |
| Hadoop | 3.5.0 |
| Notebook | Jupyter Notebook / VS Code |
| Spark Master | `local[1]` |
| Shuffle Partitions | 4 |
| Driver Host | `127.0.0.1` |
| Driver Bind Address | `127.0.0.1` |

### Library Utama

- PySpark: pemrosesan data.
- Pandas: pembanding pemrosesan data.
- NumPy: komputasi numerik.
- Matplotlib: visualisasi.
- Pathlib dan OS: pengelolaan file dan direktori.
- Time: pengukuran waktu eksekusi.

Instalasi dependensi:

```bash
pip install -r requirements.txt
```

Untuk Windows:

```bash
setup.bat
```

**Catatan konfigurasi:** eksperimen yang telah direkam menggunakan `local[1]` dengan empat shuffle partitions. Konfigurasi ini digunakan sebagai dasar evaluasi pada lingkungan lokal, bukan sebagai pengujian pada cluster Spark.

## 6. Struktur Repositori

```text
UAS-BIG-DATA/
├── dataset/
│   ├── raw/
│   │   └── csv/
│   │       ├── 2022/
│   │       ├── 2023/
│   │       ├── 2024/
│   │       ├── 2025/
│   │       └── 2026/
│   ├── processed/
│   │   ├── csv/
│   │   │   └── flight_dataset_csv/
│   │   └── parquet/
│   │       └── flight_dataset_parquet/
│   └── benchmark/
├── logs/
├── notebooks/
│   ├── Pertemuan_09.ipynb
│   ├── Pertemuan_10.ipynb
│   ├── Pertemuan_11.ipynb
│   ├── Pertemuan_12.ipynb
│   ├── Pertemuan_13.ipynb
│   ├── Pertemuan_14.ipynb
│   ├── Pertemuan_15.ipynb
│   └── Pertemuan_16.ipynb
├── reports/
├── results/
│   ├── benchmark/
│   │   ├── rekap_benchmark_csv_parquet.csv
│   │   └── rekap_benchmark_pandas_pyspark.csv
│   └── figures/
│       ├── perbandingan_csv_parquet.png
│       ├── perbandingan_pandas_pyspark.png
│       └── total_waktu_pandas_pyspark.png
├── tests/
├── .gitignore
├── LICENSE
├── README_PROJECT.md
├── requirements.txt
└── setup.bat
```

**Keterangan:**
- `dataset/` menyimpan data mentah, hasil ETL, dan data benchmark.
- `notebooks/` menyimpan notebook eksperimen setiap pertemuan.
- `results/benchmark/` menyimpan rekap hasil pengujian.
- `results/figures/` menyimpan visualisasi hasil eksperimen.
- `reports/` menyimpan dokumen laporan proyek.
- Dataset berukuran besar tidak disertakan dalam repositori.

## 7. Implementasi ETL Pipeline

Tahapan ETL dilakukan menggunakan PySpark DataFrame API.

```text
Dataset CSV BTS (2022–2026)
           |
           v
      Ingestion
           |
           v
   Schema Inspection
           |
           v
   Data Consolidation
           |
           v
    Data Cleaning
           |
           v
  Missing Value Inspection
           |
           v
   Duplicate Inspection
           |
           v
    Data Validation
           |
           v
      ETL Output
        /     \
       v       v
      CSV    Parquet
```

### 7.1 Ingestion

- Membaca 58 file CSV.
- Menggunakan header sebagai nama kolom.
- Menggunakan `inferSchema=False`.
- Membaca data awal sebagai string.
- Menggunakan mode `PERMISSIVE`.
- Menghasilkan 33.579.739 record dengan 110 kolom.

### 7.2 Data Cleaning

- Memilih 36 kolom yang relevan.
- Menghapus spasi di awal dan akhir nilai.
- Mengubah string kosong menjadi NULL.
- Menghapus baris yang seluruh kolom terpilihnya NULL.

### 7.3 Missing Value Inspection

Hasil pemeriksaan missing value pada 36 kolom:

- Total missing cells: 171.638.581.
- Tidak ditemukan kolom yang seluruh nilainya NULL.
- Kolom kategorikal yang diperiksa tidak memiliki nilai kosong.
- Missing value pada kolom tertentu dipertahankan karena dapat menunjukkan kondisi khusus penerbangan.

Contoh kolom dengan missing value tinggi:

| Kolom | Missing Value | Persentase |
|---|---:|---:|
| CancellationCode | 32.999.545 | 98,27% |
| CarrierDelay | 26.493.171 | 78,90% |
| WeatherDelay | 26.493.171 | 78,90% |
| NASDelay | 26.493.171 | 78,90% |
| SecurityDelay | 26.493.171 | 78,90% |
| LateAircraftDelay | 26.493.171 | 78,90% |
| ArrDelay | 668.262 | 1,99% |
| DepDelay | 560.919 | 1,67% |

### 7.4 Duplicate Inspection

Pemeriksaan duplikasi dilakukan menggunakan `dropDuplicates()`.

| Indikator | Jumlah |
|---|---:|
| Record sebelum pemeriksaan | 33.579.739 |
| Record setelah pemeriksaan | 33.579.739 |
| Duplikasi yang dihapus | 0 |

### 7.5 Data Validation

Aturan validasi meliputi:

- Tahun berada pada rentang 2022–2026.
- Bulan berada pada rentang 1–12.
- Jarak penerbangan lebih besar dari 0.
- `Cancelled` dan `Diverted` bernilai 0 atau 1.
- Kolom `FlightDate`, `Reporting_Airline`, `Origin`, dan `Dest` tersedia.
- Kolom numerik yang diwajibkan dapat dikonversi ke tipe numerik.

Hasil validasi:

| Indikator | Jumlah |
|---|---:|
| Total record | 33.579.739 |
| Record valid | 33.579.739 |
| Record tidak valid | 0 |
| Persentase valid | 100% |

### 7.6 Load

Hasil ETL disimpan dalam dua format:

- CSV: `dataset/processed/csv/flight_dataset_csv`
- Parquet: `dataset/processed/parquet/flight_dataset_parquet`

Kedua format memiliki 33.579.739 record dan 36 kolom. Hasil ETL awal menghasilkan 100 file untuk setiap format.

## 8. Benchmarking CSV dan Parquet

Pengujian benchmarking dilakukan untuk mengevaluasi perbedaan performa kedua format penyimpanan.

### 8.1 Ukuran Penyimpanan

| Indikator | CSV | Parquet |
|---|---:|---:|
| Jumlah file | 100 | 100 |
| Ukuran | 5.749,20 MB | 862,60 MB |
| Jumlah record | 33.579.739 | 33.579.739 |
| Jumlah kolom | 36 | 36 |

Parquet menggunakan sekitar 15% dari ukuran penyimpanan CSV, sehingga memberikan penghematan ruang sekitar 85%.

### 8.2 Waktu Membaca

Pengujian dilakukan sebanyak tiga kali. Nilai median digunakan sebagai hasil perbandingan.

| Pengujian | CSV (detik) | Parquet (detik) |
|---|---:|---:|
| 1 | 17,50 | 0,72 |
| 2 | 16,94 | 0,49 |
| 3 | 17,49 | 0,54 |
| **Median** | **17,49** | **0,54** |

Parquet memiliki median waktu pembacaan sekitar 96,91% lebih rendah atau sekitar 32,4 kali lebih cepat dibandingkan CSV.

Pengukuran mencakup proses pembacaan dan `count`, bukan materialisasi seluruh nilai dari 36 kolom ke memori.

### 8.3 Waktu Menulis

| Indikator | CSV | Parquet |
|---|---:|---:|
| Waktu menulis | 232,53 detik | 252,47 detik |
| Jumlah file output | 10 | 10 |
| Ukuran output | 5.749,16 MB | 869,41 MB |
| Jumlah record | 33.579.739 | 33.579.739 |

CSV lebih cepat sekitar 19,94 detik atau 7,90% pada pengujian penulisan tersebut.

Spark menggunakan lazy evaluation sehingga waktu penulisan dapat mencakup sebagian proses pembacaan sumber DataFrame. Hasil ini tidak sepenuhnya merepresentasikan waktu penulisan murni.

### 8.4 Query dan Agregasi

Pengujian dilakukan dengan mengelompokkan data berdasarkan `Reporting_Airline`, kemudian menghitung jumlah penerbangan, rata-rata `DepDelay`, rata-rata `ArrDelay`, dan jumlah nilai `DepDelay` yang tersedia.

Satu kali warm-up dilakukan sebelum tiga pengujian.

| Pengujian | CSV (detik) | Parquet (detik) |
|---|---:|---:|
| 1 | 90,43 | 7,51 |
| 2 | 66,96 | 6,91 |
| 3 | 66,42 | 7,00 |
| **Median** | **66,96** | **7,00** |

Hasil agregasi menghasilkan 17 kelompok maskapai dan hasil perhitungan kedua format sesuai.

Parquet memiliki median waktu agregasi sekitar 89,55% lebih rendah atau sekitar 9,57 kali lebih cepat dibandingkan CSV.

### 8.5 Rekapitulasi Benchmark

| Indikator | CSV | Parquet |
|---|---:|---:|
| Jumlah file ETL | 100 | 100 |
| Ukuran penyimpanan ETL | 5.749,20 MB | 862,60 MB |
| Jumlah record | 33.579.739 | 33.579.739 |
| Jumlah kolom | 36 | 36 |
| Waktu membaca | 17,49 detik | 0,54 detik |
| Waktu menulis benchmark | 232,53 detik | 252,47 detik |
| Waktu agregasi | 66,96 detik | 7,00 detik |

Catatan: ukuran penyimpanan pada tabel rekapitulasi berasal dari output ETL awal, sedangkan waktu penulisan berasal dari pengujian penulisan ulang yang menghasilkan 10 file per format. Keduanya merupakan eksperimen berbeda.

## 9. Optimasi Performa PySpark

Bagian ini merupakan ruang lingkup pekerjaan Ahmad Fauzan Syalwah.

Optimasi performa PySpark berfokus pada evaluasi konfigurasi Spark dan karakteristik eksekusi pemrosesan data dalam lingkungan lokal.

### 9.1 Konfigurasi Spark

Konfigurasi eksperimen yang digunakan:

| Parameter | Nilai |
|---|---|
| Master | `local[1]` |
| Shuffle Partitions | 4 |
| Driver Host | `127.0.0.1` |
| Driver Bind Address | `127.0.0.1` |
| Python | 3.13.2 |
| PySpark | 4.3.0 |
| Java | 17.0.21.1 |

### 9.2 Aspek Evaluasi Performa

Evaluasi performa mencakup:

1. Konfigurasi jumlah worker lokal.
2. Pengaturan jumlah shuffle partitions.
3. Evaluasi jumlah partisi DataFrame.
4. Pengamatan lazy evaluation pada operasi Spark.
5. Pengukuran waktu pembacaan dan agregasi.
6. Pemeriksaan kesesuaian jumlah record dan hasil pemrosesan.

### 9.3 Hasil Pengujian yang Tersedia

Pengujian yang telah direkam menunjukkan:

- CSV benchmark memiliki 50 partisi pada tahap persiapan data.
- Parquet benchmark memiliki 10 partisi.
- Hasil pembacaan CSV dan Parquet memiliki jumlah record serta struktur kolom yang sesuai.
- Pengujian agregasi menunjukkan Parquet lebih cepat daripada CSV pada skenario yang digunakan.
- Konfigurasi Spark yang digunakan dalam eksperimen adalah `local[1]` dengan empat shuffle partitions.

**Catatan:** data eksperimen yang tersedia belum memberikan perbandingan terukur sebelum dan sesudah optimasi konfigurasi Spark secara khusus. Oleh karena itu, angka peningkatan performa akibat optimasi PySpark belum dapat disimpulkan secara terpisah dari hasil benchmark CSV dan Parquet.

## 10. Perbandingan Pandas dan PySpark

Pengujian menggunakan satu file CSV Januari 2022:

`On_Time_Reporting_Carrier_On_Time_Performance_(1987_present)_2022_1.csv`

Karakteristik file:

| Indikator | Nilai |
|---|---:|
| Periode | Januari 2022 |
| Ukuran file | 229,89 MB |
| Jumlah record | 537.902 |
| Kolom yang digunakan | 3 |

Kolom yang digunakan adalah `Reporting_Airline`, `DepDelay`, dan `ArrDelay`.

### 10.1 Hasil Pengujian

| Metrik | Pandas | PySpark |
|---|---:|---:|
| Jumlah record | 537.902 | 537.902 |
| Waktu membaca | 3,42 detik | 1,25 detik |
| Waktu agregasi | 0,33 detik | 2,23 detik |
| Total waktu terukur | 3,75 detik | 3,48 detik |

### 10.2 Analisis

- PySpark lebih cepat dalam pembacaan data dengan selisih 2,17 detik.
- Pandas lebih cepat dalam agregasi dengan selisih 1,90 detik.
- Total waktu terukur PySpark lebih rendah sekitar 0,27 detik.

Hasil tersebut hanya berlaku untuk satu file Januari 2022 dan tidak dapat digeneralisasi terhadap keseluruhan dataset.

Spark menggunakan lazy evaluation sehingga operasi `count` dan pengambilan hasil agregasi dapat memicu pemrosesan terpisah apabila DataFrame tidak di-cache. Total waktu pada tabel merupakan penjumlahan waktu tahap yang diukur.

## 11. Eksplorasi Data Penerbangan

### 11.1 Statistik Deskriptif

| Variabel | Rata-rata | Median | Maksimum |
|---|---:|---:|---:|
| Distance | 834,19 | 680 | 5.095 |
| AirTime | 115,20 | 98 | 953 |
| DepDelay | 13,16 | - | 4.413 |
| ArrDelay | 7,57 | - | 4.405 |

### 11.2 Analisis Penerbangan Terlambat

Penerbangan dikategorikan terlambat apabila `ArrDelay >= 15` menit. Penerbangan yang dibatalkan, dialihkan, atau tidak memiliki nilai `ArrDelay` tidak dimasukkan dalam perhitungan.

| Indikator | Jumlah |
|---|---:|
| Penerbangan yang memenuhi kriteria | 32.911.477 |
| Penerbangan terlambat | 7.086.572 |
| Persentase keterlambatan | 21,53% |

Persentase keterlambatan per tahun:

| Tahun | Persentase |
|---|---:|
| 2022 | 21,08% |
| 2023 | 20,56% |
| 2024 | 20,82% |
| 2025 | 22,31% |
| 2026 | 23,11% |

Data 2026 hanya mencakup 10 bulan sehingga perbandingan tahunan perlu mempertimbangkan perbedaan cakupan periode.

## 12. Visualisasi

Kode visualisasi disiapkan untuk menghasilkan:

| Nama File | Isi |
|---|---|
| `perbandingan_csv_parquet.png` | Perbandingan hasil benchmark CSV dan Parquet |
| `perbandingan_pandas_pyspark.png` | Perbandingan waktu pembacaan dan agregasi Pandas vs PySpark |
| `total_waktu_pandas_pyspark.png` | Perbandingan total waktu terukur Pandas dan PySpark |

Lokasi penyimpanan:

```text
results/figures/
```

Ukuran penyimpanan (MB) dan waktu pemrosesan (detik) sebaiknya disajikan dalam grafik terpisah karena memiliki satuan yang berbeda.

## 13. Cara Menjalankan Proyek

### 13.1 Clone Repository

```bash
git clone https://github.com/AhmadFauzanSyalwahOld/UAS-BIG-DATA.git
cd UAS-BIG-DATA
```

### 13.2 Instalasi Dependensi

```bash
pip install -r requirements.txt
```

Atau pada Windows:

```bash
setup.bat
```

### 13.3 Menyiapkan Dataset

Unduh dataset dari:

https://transtats.bts.gov/PREZIP/

Letakkan file CSV pada struktur:

```text
dataset/
└── raw/
    └── csv/
        ├── 2022/
        ├── 2023/
        ├── 2024/
        ├── 2025/
        └── 2026/
```

Pastikan file yang digunakan sesuai dengan cakupan penelitian 2022–2026.

### 13.4 Menjalankan Notebook

Buka notebook melalui Jupyter Notebook atau VS Code.

Urutan utama pengerjaan:

1. Ingestion dan pemeriksaan schema.
2. Data exploration dan data quality.
3. Implementasi ETL dan penyimpanan CSV/Parquet.
4. Validasi hasil ETL.
5. Benchmark CSV dan Parquet.
6. Evaluasi optimasi performa PySpark.
7. Benchmark Pandas dan PySpark.
8. Rekapitulasi dan visualisasi hasil.

Nama dan urutan notebook perlu disesuaikan dengan isi file aktual dalam repositori.

## 14. Kesimpulan

Pipeline ETL menggunakan PySpark berhasil memproses 33.579.739 record penerbangan dari 58 file CSV dengan 36 kolom terpilih. Hasil validasi menunjukkan seluruh record memenuhi aturan validasi yang diterapkan dan tidak ditemukan duplikasi berdasarkan seluruh kolom terpilih.

Pada pengujian format penyimpanan, Parquet memberikan efisiensi ruang sekitar 85% dibandingkan CSV. Parquet juga memiliki median waktu pembacaan sekitar 32,4 kali lebih cepat dan median waktu agregasi sekitar 9,57 kali lebih cepat pada skenario pengujian.

Namun, CSV memiliki waktu penulisan lebih cepat sekitar 19,94 detik pada eksperimen yang dilakukan. Hal ini menunjukkan bahwa pemilihan format penyimpanan perlu mempertimbangkan pola penggunaan data.

Pada perbandingan Pandas dan PySpark, PySpark memiliki total waktu terukur sedikit lebih rendah pada satu file Januari 2022, sementara Pandas lebih cepat dalam agregasi. Hasil ini tidak dapat digeneralisasi ke seluruh dataset.

Evaluasi performa PySpark menunjukkan pentingnya konfigurasi worker, partisi, dan pemahaman lazy evaluation dalam menjalankan pemrosesan data. Pengujian lanjutan sebelum dan sesudah perubahan konfigurasi diperlukan untuk mengukur dampak optimasi secara khusus.

Secara keseluruhan, Parquet lebih sesuai untuk penyimpanan data hasil ETL yang sering dibaca dan dianalisis, sedangkan CSV tetap berguna untuk pertukaran data dan kompatibilitas aplikasi.

## 15. Referensi

1. Bureau of Transportation Statistics. *Reporting Carrier On-Time Performance*. https://transtats.bts.gov/PREZIP/
2. Apache Spark. *PySpark Documentation*. https://spark.apache.org/docs/latest/api/python/
3. Apache Spark. *Spark SQL and DataFrames*. https://spark.apache.org/docs/latest/sql-programming-guide.html
4. Apache Parquet. *Apache Parquet Documentation*. https://parquet.apache.org/docs/

---

## Catatan Reproduksibilitas

- Dataset mentah tidak disertakan dalam repositori karena ukurannya besar.
- Eksperimen dilakukan pada komputer lokal dengan konfigurasi Spark `local[1]`.
- Hasil benchmark dapat berbeda berdasarkan spesifikasi perangkat, kondisi penyimpanan, cache sistem operasi, dan konfigurasi Spark.
- Waktu pembacaan menggunakan median tiga kali pengujian.
- Pengujian agregasi CSV dan Parquet menggunakan satu kali warm-up.
- Pengujian Pandas dan PySpark menggunakan satu file Januari 2022.
- Waktu penulisan perlu ditafsirkan dengan mempertimbangkan lazy evaluation Spark.
- Pengukuran dampak optimasi performa secara khusus memerlukan pengujian sebelum dan sesudah perubahan konfigurasi.