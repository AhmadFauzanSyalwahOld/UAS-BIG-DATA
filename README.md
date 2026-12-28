# Flight ETL Benchmark: CSV vs Parquet dengan PySpark

Proyek Akhir Big Data | Kategori A: Batch ETL & Parquet Benchmark

**Kelompok:** Ada2 Ji Itu

**Repositori:** https://github.com/AhmadFauzanSyalwahOld/UAS-BIG-DATA

## Tujuan
Membangun ETL pipeline PySpark untuk data penerbangan dan membandingkan waktu eksekusi serta ukuran penyimpanan format CSV vs Parquet.

## Anggota

| Pekan | Tahapan | Penanggung Jawab |
|-------|---------|------------------|
| 11 | Ingestion & pemeriksaan schema | Muhammad Alif |
| 12 | ETL & Parquet | Muhammad Alif Ripaldi |
| 13 | Visualisasi & finalisasi | Muhammad Aqsha Ridwan |
| 14 | Presentasi | Rezki Haedil Safitrah |
| 15 | Presentasi | Ahmad Fauzan Syalwah |

## Pembagian Tanggung Jawab Utama

| No. | Nama Anggota | Tanggung Jawab |
|---:|---|---|
| 1 | Muhammad Alif | Data Acquisition & Ingestion |
| 2 | Ahmad Fauzan Syalwah | Data Ingestion & Schema Validation |
| 3 | Muhammad Alif Ripaldi | Data Exploration & Data Quality |
| 4 | Muhammad Aqsha Ridwan | ETL Pipeline & Data Transformation |
| 5 | Rezki Haedil Safitrah | Benchmarking & Performance Analysis |

Seluruh anggota tetap melakukan integrasi, review, dan pengujian bersama.

## Dataset
- **Sumber:** [isi]
- **Format:** CSV per tahun, total [isi] MB (> 5000 MB)
- **Lokasi:** folder `dataset/` (tidak diunggah ke repo karena ukurannya)
- **Struktur yang diharapkan:** `dataset/raw/csv/<tahun>/*.csv`

## Struktur Repositori

```
UAS-BIG-DATA/
├── dataset/          # data mentah, tidak diunggah ke repo
├── logs/             # log eksekusi
├── notebooks/
│   ├── Pertemuan_09.ipynb
│   ├── Pertemuan_10.ipynb
│   ├── Pertemuan_11.ipynb   # ingestion, pemeriksaan schema, penggabungan CSV
│   ├── Pertemuan_12.ipynb   # ETL & penyimpanan Parquet
│   ├── Pertemuan_13.ipynb   # visualisasi & finalisasi
│   ├── Pertemuan_14.ipynb
│   ├── Pertemuan_15.ipynb
│   └── Pertemuan_16.ipynb
├── reports/          # draf laporan akhir
├── results/          # hasil benchmark dan grafik
├── tests/            # pengujian
├── .gitignore
├── LICENSE
├── README_PROJECT.md
├── requirements.txt  # daftar library Python
└── setup.bat         # skrip instalasi di Windows
```

Catatan: isi tiap notebook (Pertemuan_09 sampai 16) perlu dicocokkan lagi dengan tahapan di tabel Anggota. Nama dan isi file di atas mengikuti screenshot repo.

## Environment
Spark `local[*]`, PySpark [versi], Python [versi], platform [isi].
Instalasi library: `pip install -r requirements.txt`. Untuk Windows, bisa juga jalankan `setup.bat`.

## Pipeline
Ingestion CSV → pemeriksaan schema → penggabungan → transformasi PySpark → penyimpanan Parquet → benchmark → visualisasi.
Seluruh transformasi memakai PySpark DataFrame API atau Spark SQL.

## Cara Menjalankan
1. Clone repo, lalu jalankan `setup.bat` atau `pip install -r requirements.txt`.
2. Letakkan dataset di `dataset/raw/csv/<tahun>/`.
3. Jalankan notebook di folder `notebooks/` secara berurutan, dari Pertemuan_11 hingga Pertemuan_13.
4. Hasil benchmark dan grafik tersimpan di `results/`.
5. Commit dan push dari terminal.

## Hasil Benchmark

| Skenario | Format | Waktu (detik) | Ukuran (MB) |
|----------|--------|---------------|-------------|
| Ingestion | CSV | [isi] | [isi] |
| Ingestion | Parquet | [isi] | [isi] |
| Agregasi per tahun | CSV | [isi] | - |
| Agregasi per tahun | Parquet | [isi] | - |

## Kesimpulan
[Isi setelah benchmark selesai.]

## Referensi
- [Sumber dataset]
- https://spark.apache.org/docs/latest/api/python/
