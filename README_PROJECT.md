# FLIGHT ETL BENCHMARK

## Judul Proyek

Implementasi ETL Pipeline dan Benchmarking Format Penyimpanan (CSV vs. Parquet) pada Dataset Penerbangan (2020–2026) Menggunakan PySpark

## Identitas Anggota Kelompok

| No. | Nama Anggota | NIM |
|---:|---|---|
| 1 | Muhammad Alif | 241011055 |
| 2 | Ahmad Fauzan Syalwah | 241011057 |
| 3 | Muh Alif Ripaldi | 241011059 |
| 4 | Muhammad Aqsha Ridwan | 241011089 |
| 5 | Rezki Haedil Safitrah | 241011102 |


## Pembagian Tanggung Jawab

| No. | Nama Anggota | Tanggung Jawab |
|---:|---|---|
| 1 | Muhammad Alif | Data Acquisition & Ingestion |
| 2 | Ahmad Fauzan Syalwah | Data Ingestion & Schema Validation |
| 3 | Muh Alif Ripaldi | Data Exploration & Data Quality |
| 4 | Muhammad Aqsha Ridwan | ETL Pipeline & Data Transformation |
| 5 | Rezki Haedil Safitrah | Benchmarking & Performance Analysis |


## Sumber Dataset

Bureau of Transportation Statistics (BTS) - TranStats

https://transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr

Dataset: Reporting Carrier On-Time Performance (1987-present).

## Konfigurasi Dataset

| Pengaturan | Pilihan |
|---|---|
| Geography | All |
| Tahun | 2020–2026 |
| Periode | Seluruh bulan yang tersedia |
| PreZipped File | Aktif |
| Field Name | Seluruh kolom yang tersedia |

## Target Dataset

Ukuran CSV hasil ekstraksi ditargetkan lebih dari 5.000 MB.
Ukuran aktual harus diukur setelah pengunduhan dan ekstraksi.

## Cakupan Pertemuan

| Pertemuan | Materi |
|---|---|
| 9 | Dataset Acquisition dan Preparation |
| 10 | Instalasi dan Konfigurasi Environment |
| 11 | Data Ingestion Menggunakan PySpark |
| 12 | Data Exploration dan Data Quality |
| 13 | Implementasi ETL Pipeline |
| 14 | Benchmarking CSV dan Parquet |
| 15 | Optimasi Performa PySpark |
| 16 | Finalisasi dan Evaluasi Proyek |

## Struktur Direktori

- dataset/raw/zip: file ZIP asli dari BTS.
- dataset/raw/csv: CSV setelah ekstraksi.
- dataset/metadata: metadata dataset.
- dataset/processed/csv: hasil ETL dalam CSV.
- dataset/processed/parquet: hasil ETL dalam Parquet.
- notebooks: notebook setiap pertemuan.
- results: hasil eksperimen dan benchmark.
- reports: laporan proyek.
- logs: log proses.
- tests: pengujian.

## Catatan

1. Notebook Pertemuan 9–16 tetap disediakan.
2. Instalasi Pertemuan 10 dilakukan bersama.
3. Pembagian tugas teknis utama difokuskan pada Pertemuan 11–15.
4. Dataset mentah tidak diunggah ke GitHub.
5. Ukuran ZIP tidak sama dengan ukuran CSV hasil ekstraksi.
6. Pengujian Pandas harus memperhatikan kapasitas RAM.
7. Benchmark dilakukan dengan kondisi pengujian yang konsisten.
