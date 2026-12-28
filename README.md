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
- **Struktur:** `dataset/raw/csv/<tahun>/*.csv` (tidak diunggah ke repo)

## Environment
Spark `local[*]`, PySpark [versi], Python [versi], platform [isi].

## Pipeline
Ingestion CSV → pemeriksaan schema → penggabungan → transformasi PySpark → penyimpanan Parquet → benchmark → visualisasi.
Seluruh transformasi memakai PySpark DataFrame API atau Spark SQL.

## Cara Menjalankan
1. Clone repo dan letakkan dataset di `dataset/raw/csv/<tahun>/`.
2. Jalankan `notebooks/ETL_Flight_CSV_vs_Parquet_PySpark.ipynb` dari atas ke bawah.
3. Commit dan push dari terminal.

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
