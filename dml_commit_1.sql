-- =========================================================
-- DML Tambahan - FP Sistem Basis Data: Rumah Sakit ITS
-- Isi: pasien yang MASIH DIRAWAT (status_pasien = 'Dirawat')
--      dan pasien yang MENINGGAL (status_pasien = 'Meninggal')
-- Jalankan SETELAH DDL + DML utama. Urutan mengikuti dependensi FK.
-- Tanggal "hari ini" pada data = 2026-12-08.
-- =========================================================

BEGIN;

-- ---------------------------------------------------------
-- 1. MASTER TAMBAHAN
-- ---------------------------------------------------------

-- obat: ob0026 - ob0035 (10 baris)
INSERT INTO obat (id_obat, nama_obat, satuan, stok, golongan) VALUES
    ('ob0026', 'Furosemide 20 mg/2 ml', 'Ampul', 300, 'Keras'),
    ('ob0027', 'Furosemide 40 mg', 'Tablet', 800, 'Keras'),
    ('ob0028', 'Insulin Kerja Cepat 100 IU/ml', 'Vial', 120, 'Keras'),
    ('ob0029', 'Magnesium Sulfat 20%', 'Vial', 80, 'Keras'),
    ('ob0030', 'Nifedipine 10 mg', 'Tablet', 500, 'Keras'),
    ('ob0031', 'Aspirin 80 mg', 'Tablet', 1000, 'Keras'),
    ('ob0032', 'Norepinefrin 4 mg/4 ml', 'Ampul', 40, 'Keras'),
    ('ob0033', 'Midazolam 5 mg/ml', 'Ampul', 30, 'Psikotropika'),
    ('ob0034', 'Metilprednisolon 4 mg', 'Tablet', 600, 'Keras'),
    ('ob0035', 'Ipratropium Bromida 0,5 mg', 'Ampul', 150, 'Keras');

-- tindakan: td0021 - td0027 (7 baris)
INSERT INTO tindakan (id_tindakan, nama_tindakan, kategori) VALUES
    ('td0021', 'CT Scan Kepala', 'MCU'),
    ('td0022', 'Kultur Darah', 'MCU'),
    ('td0023', 'Ekokardiografi', 'MCU'),
    ('td0024', 'Analisa Gas Darah', 'MCU'),
    ('td0025', 'Resusitasi Jantung Paru (RJP)', 'Tindakan'),
    ('td0026', 'Intubasi dan Ventilasi Mekanik', 'Tindakan'),
    ('td0027', 'Pemeriksaan Troponin I', 'MCU');

-- ruangan: ICU (2 baris)
INSERT INTO ruangan (id_ruangan, nomor_ruangan, jenis_ruangan, id_pengawas) VALUES
    ('ru0021', 'ICU-01', 'ICU', 'dr0005'),
    ('ru0022', 'ICU-02', 'ICU', 'dr0004');

-- peralatan: isi ICU (4 baris)
INSERT INTO peralatan (id_peralatan, jenis_peralatan, kondisi, id_ruangan) VALUES
    ('al0031', 'Ventilator', 'Baik', 'ru0021'),
    ('al0032', 'Monitor Pasien', 'Baik', 'ru0021'),
    ('al0033', 'Ventilator', 'Baik', 'ru0022'),
    ('al0034', 'Monitor Pasien', 'Baik', 'ru0022');

-- pasien: ps0026 - ps0031 (6 baris)
INSERT INTO pasien (id_pasien, nama_pasien, no_telepon, jenis_kelamin, tanggal_lahir, alamat, nik, no_bpjs, riwayat_alergi) VALUES
    ('ps0026', 'Darmawan Setiadi', '085730109694', 'L', '1958-08-21', 'Jl. Raya Rungkut Kidul No. 9, Rungkut, Surabaya', '3578112108580026', '0001234583842', NULL),
    ('ps0027', 'Rafi Alfarizi', '085730113913', 'L', '2018-10-09', 'Jl. Keputih Tegal No. 22, Sukolilo, Surabaya', '3578090910180027', '0001234584759', NULL),
    ('ps0028', 'Sugeng Riyanto', '085730118132', 'L', '1972-05-30', 'Jl. Gubeng Airlangga No. 5, Gubeng, Surabaya', '3578073005720028', NULL, 'Penisilin'),
    ('ps0029', 'Anisa Rahmadani', '085730122351', 'P', '1997-07-02', 'Jl. Medokan Sawah No. 31, Rungkut, Surabaya', '3578114207970029', '0001234585676', NULL),
    ('ps0030', 'Mulyono Hadi', '085730126570', 'L', '1946-02-11', 'Jl. Kenjeran No. 140, Tambaksari, Surabaya', '3578081102460030', '0001234586593', 'Sulfa'),
    ('ps0031', 'Reza Firmansyah', '085730130789', 'L', '1991-12-17', 'Jl. Jagir Wonokromo No. 72, Wonokromo, Surabaya', '3578041712910031', NULL, NULL);

-- ---------------------------------------------------------
-- 2. PENDAFTARAN: pd00090 - pd00098 (9 baris)
--    pd00090-95 : masih dirawat (Diproses / Dirawat)
--    pd00096-98 : meninggal     (Selesai  / Meninggal)
--    (pd00085 / ps0019 yang sudah ada = pasien dirawat ke-7)
-- ---------------------------------------------------------
INSERT INTO pendaftaran (id_pendaftaran, tanggal_daftar, alasan, status_pendaftaran, metode_pembayaran, status_pasien, id_pasien, id_staff) VALUES
    ('pd00090', '2026-12-04 22:10:00', 'Gawat Darurat', 'Diproses', 'BPJS', 'Dirawat', 'ps0026', 'st0005'),
    ('pd00091', '2026-12-06 14:30:00', 'Gawat Darurat', 'Diproses', 'BPJS', 'Dirawat', 'ps0027', 'st0001'),
    ('pd00092', '2026-12-05 03:40:00', 'Gawat Darurat', 'Diproses', 'Asuransi Lain', 'Dirawat', 'ps0005', 'st0002'),
    ('pd00093', '2026-12-07 05:20:00', 'Gawat Darurat', 'Diproses', 'BPJS', 'Dirawat', 'ps0023', 'st0003'),
    ('pd00094', '2026-12-06 09:15:00', 'Rawat Inap', 'Diproses', 'Asuransi Lain', 'Dirawat', 'ps0028', 'st0004'),
    ('pd00095', '2026-12-05 19:30:00', 'Gawat Darurat', 'Diproses', 'BPJS', 'Dirawat', 'ps0029', 'st0001'),
    ('pd00096', '2026-11-15 22:40:00', 'Gawat Darurat', 'Selesai', 'BPJS', 'Meninggal', 'ps0030', 'st0006'),
    ('pd00097', '2026-10-25 01:10:00', 'Gawat Darurat', 'Selesai', 'Langsung', 'Meninggal', 'ps0031', 'st0004'),
    ('pd00098', '2026-12-01 20:30:00', 'Gawat Darurat', 'Selesai', 'BPJS', 'Meninggal', 'ps0006', 'st0002');

-- ---------------------------------------------------------
-- 3. PERAWATAN: pw00156 - pw00204 (49 baris)
-- ---------------------------------------------------------
INSERT INTO perawatan (id_perawatan, tekanan_darah, suhu_tubuh, diagnosa, catatan, waktu_mulai, waktu_selesai, berat_badan, tinggi_badan, id_pendaftaran, id_tenaga, id_ruangan) VALUES
    -- A. ps0026 Darmawan - Gagal jantung kongestif (masih dirawat, ru0015)
    ('pw00156', '160/100', 36.8, 'Gagal jantung kongestif akut', 'Dirujuk rawat inap', '2026-12-04 22:25:00', '2026-12-04 23:10:00', 78.40, 168, 'pd00090', 'dr0003', 'ru0008'),
    ('pw00157', '150/95', 36.7, 'Gagal jantung kongestif', NULL, '2026-12-05 08:15:00', '2026-12-05 08:35:00', 77.60, 168, 'pd00090', 'dr0009', 'ru0015'),
    ('pw00158', '140/90', 36.6, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-05 20:00:00', '2026-12-05 20:15:00', 77.10, 168, 'pd00090', 'pr0006', 'ru0015'),
    ('pw00159', '145/90', 36.6, 'Gagal jantung kongestif, perbaikan', NULL, '2026-12-06 08:20:00', '2026-12-06 08:40:00', 76.20, 168, 'pd00090', 'dr0009', 'ru0015'),
    ('pw00160', '135/85', 36.5, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-06 20:00:00', '2026-12-06 20:15:00', 75.90, 168, 'pd00090', 'pr0004', 'ru0015'),
    ('pw00161', '135/85', 36.6, 'Gagal jantung kongestif, perbaikan', 'Edukasi pembatasan cairan dan garam', '2026-12-07 08:25:00', '2026-12-07 08:45:00', 75.00, 168, 'pd00090', 'dr0009', 'ru0015'),
    ('pw00162', '130/80', 36.5, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 74.80, 168, 'pd00090', 'pr0006', 'ru0015'),
    ('pw00163', '130/80', 36.5, 'Observasi tanda vital pagi', NULL, '2026-12-08 06:45:00', '2026-12-08 07:00:00', 74.50, 168, 'pd00090', 'pr0004', 'ru0015'),

    -- B. ps0027 Rafi (anak) - DBD grade II (masih dirawat, ru0016)
    ('pw00164', '100/60', 39.3, 'Febris hari ke-3, suspek DBD', 'Dirujuk rawat inap', '2026-12-06 14:45:00', '2026-12-06 15:25:00', 24.80, 125, 'pd00091', 'dr0001', 'ru0009'),
    ('pw00165', '95/60', 38.0, 'DBD grade II', 'Ptekie di lengan, trombosit menurun', '2026-12-07 08:30:00', '2026-12-07 08:50:00', 24.60, 125, 'pd00091', 'dr0007', 'ru0016'),
    ('pw00166', '95/55', 37.6, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 24.70, 125, 'pd00091', 'pr0003', 'ru0016'),
    ('pw00167', '100/65', 37.4, 'DBD grade II', NULL, '2026-12-08 07:05:00', '2026-12-08 07:25:00', 24.90, 125, 'pd00091', 'dr0007', 'ru0016'),

    -- C. ps0005 Hendra - Ketoasidosis diabetik (IGD -> ICU -> rawat inap ru0012)
    ('pw00168', '100/60', 37.6, 'Diabetes melitus tipe 2 dengan ketoasidosis', 'Dirujuk ICU', '2026-12-05 03:55:00', '2026-12-05 04:45:00', 79.80, 168, 'pd00092', 'dr0002', 'ru0008'),
    ('pw00169', '105/65', 37.2, 'Ketoasidosis diabetik, observasi ketat', NULL, '2026-12-05 05:10:00', '2026-12-05 05:40:00', 79.60, 168, 'pd00092', 'dr0005', 'ru0021'),
    ('pw00170', '110/70', 36.9, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-05 14:00:00', '2026-12-05 14:15:00', 79.50, 168, 'pd00092', 'pr0001', 'ru0021'),
    ('pw00171', '115/75', 36.8, 'Ketoasidosis diabetik, perbaikan', 'Boleh pindah ruang rawat inap', '2026-12-06 08:30:00', '2026-12-06 08:50:00', 79.70, 168, 'pd00092', 'dr0005', 'ru0021'),
    ('pw00172', '125/80', 36.7, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-06 15:00:00', '2026-12-06 15:15:00', 80.00, 168, 'pd00092', 'pr0002', 'ru0012'),
    ('pw00173', '130/80', 36.6, 'Diabetes melitus tipe 2, KAD teratasi', NULL, '2026-12-07 08:40:00', '2026-12-07 09:00:00', 80.20, 168, 'pd00092', 'dr0005', 'ru0012'),
    ('pw00174', '130/80', 36.6, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 80.10, 168, 'pd00092', 'pr0004', 'ru0012'),

    -- D. ps0023 Imam - PPOK eksaserbasi akut (masih dirawat, ru0010)
    ('pw00175', '140/85', 37.8, 'PPOK eksaserbasi akut', 'Dirujuk rawat inap', '2026-12-07 05:35:00', '2026-12-07 06:30:00', 68.90, 166, 'pd00093', 'dr0003', 'ru0008'),
    ('pw00176', '135/80', 37.4, 'PPOK eksaserbasi akut, dalam terapi', NULL, '2026-12-07 09:00:00', '2026-12-07 09:20:00', 68.70, 166, 'pd00093', 'dr0004', 'ru0010'),
    ('pw00177', '130/80', 37.1, 'Observasi tanda vital', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 68.80, 166, 'pd00093', 'pr0001', 'ru0010'),
    ('pw00178', '130/75', 36.9, 'Observasi tanda vital pagi', NULL, '2026-12-08 06:55:00', '2026-12-08 07:10:00', 68.60, 166, 'pd00093', 'pr0001', 'ru0010'),

    -- E. ps0028 Sugeng - Hernia inguinalis, herniorafi (masih dirawat, ru0011)
    ('pw00179', '130/80', 36.7, 'Hernia inguinalis lateralis dekstra', 'Dijadwalkan herniorafi besok', '2026-12-06 09:40:00', '2026-12-06 10:00:00', 68.20, 170, 'pd00094', 'dr0006', 'ru0006'),
    ('pw00180', '120/75', 36.6, 'Hernia inguinalis lateralis dekstra', 'Herniorafi berhasil', '2026-12-07 08:00:00', '2026-12-07 09:30:00', 68.10, 170, 'pd00094', 'dr0006', 'ru0017'),
    ('pw00181', '115/70', 36.8, 'Pasca herniorafi, observasi', NULL, '2026-12-07 14:00:00', '2026-12-07 14:15:00', 68.10, 170, 'pd00094', 'pr0005', 'ru0011'),
    ('pw00182', '120/75', 37.0, 'Observasi tanda vital, kondisi stabil', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 68.00, 170, 'pd00094', 'pr0002', 'ru0011'),
    ('pw00183', '120/75', 36.7, 'Pasca herniorafi, luka baik', 'Rencana pulang bila tidak ada keluhan', '2026-12-08 07:00:00', '2026-12-08 07:15:00', 68.00, 170, 'pd00094', 'dr0006', 'ru0011'),

    -- F. ps0029 Anisa - Preeklamsia berat (masih dirawat, ru0013)
    ('pw00184', '170/110', 36.9, 'Preeklamsia berat, usia kehamilan 36 minggu', 'Dirujuk rawat inap, MgSO4 dimulai', '2026-12-05 19:45:00', '2026-12-05 20:30:00', 74.60, 158, 'pd00095', 'dr0003', 'ru0008'),
    ('pw00185', '160/100', 36.8, 'Preeklamsia berat dalam terapi MgSO4', NULL, '2026-12-06 08:30:00', '2026-12-06 08:55:00', 74.20, 158, 'pd00095', 'dr0010', 'ru0013'),
    ('pw00186', '155/95', 36.8, 'Observasi tanda vital', NULL, '2026-12-06 20:00:00', '2026-12-06 20:15:00', 74.30, 158, 'pd00095', 'pr0004', 'ru0013'),
    ('pw00187', '145/90', 36.7, 'Preeklamsia berat, tekanan darah mulai terkontrol', NULL, '2026-12-07 08:30:00', '2026-12-07 08:50:00', 74.00, 158, 'pd00095', 'dr0010', 'ru0013'),
    ('pw00188', '140/90', 36.7, 'Observasi tanda vital', NULL, '2026-12-07 20:00:00', '2026-12-07 20:15:00', 74.10, 158, 'pd00095', 'pr0004', 'ru0013'),
    ('pw00189', '140/85', 36.6, 'Observasi tanda vital pagi', NULL, '2026-12-08 07:00:00', '2026-12-08 07:15:00', 74.00, 158, 'pd00095', 'pr0004', 'ru0013'),

    -- G. ps0030 Mulyono - Syok sepsis (MENINGGAL 2026-11-19, ICU-01)
    ('pw00190', '85/50', 39.2, 'Pneumonia berat dengan sepsis', 'Dirujuk ICU', '2026-11-15 22:55:00', '2026-11-15 23:45:00', 54.00, 164, 'pd00096', 'dr0001', 'ru0008'),
    ('pw00191', '80/50', 38.9, 'Syok sepsis e.c. pneumonia berat', 'Vasopresor dimulai', '2026-11-16 00:10:00', '2026-11-16 00:40:00', 54.00, 164, 'pd00096', 'dr0005', 'ru0021'),
    ('pw00192', '85/55', 38.5, 'Syok sepsis, kondisi kritis', NULL, '2026-11-16 08:30:00', '2026-11-16 08:50:00', 53.80, 164, 'pd00096', 'dr0005', 'ru0021'),
    ('pw00193', '80/50', 38.6, 'Observasi tanda vital, kondisi kritis', NULL, '2026-11-16 20:00:00', '2026-11-16 20:15:00', 53.80, 164, 'pd00096', 'pr0006', 'ru0021'),
    ('pw00194', '75/45', 38.8, 'Syok sepsis, kondisi memburuk', NULL, '2026-11-17 08:30:00', '2026-11-17 08:50:00', 54.20, 164, 'pd00096', 'dr0005', 'ru0021'),
    ('pw00195', '75/45', 38.9, 'Observasi tanda vital, kondisi kritis', NULL, '2026-11-17 20:00:00', '2026-11-17 20:15:00', 54.30, 164, 'pd00096', 'pr0003', 'ru0021'),
    ('pw00196', '70/40', 39.0, 'Syok sepsis dengan gagal napas', 'Dipasang ventilator mekanik', '2026-11-18 08:30:00', '2026-11-18 08:55:00', 54.50, 164, 'pd00096', 'dr0005', 'ru0021'),
    ('pw00197', '70/40', 39.1, 'Observasi tanda vital, kondisi kritis', NULL, '2026-11-18 20:00:00', '2026-11-18 20:15:00', 54.60, 164, 'pd00096', 'pr0003', 'ru0021'),
    ('pw00198', '50/30', 38.7, 'Syok sepsis refrakter, henti jantung', 'Meninggal dunia setelah RJP tidak berhasil', '2026-11-19 03:10:00', '2026-11-19 04:00:00', 54.60, 164, 'pd00096', 'dr0005', 'ru0021'),

    -- H. ps0031 Reza - Cedera kepala berat pasca KLL (MENINGGAL 2026-10-25)
    ('pw00199', '160/90', 36.5, 'Cedera kepala berat pasca kecelakaan lalu lintas', 'Penurunan kesadaran, dirujuk ICU', '2026-10-25 01:20:00', '2026-10-25 03:05:00', 70.00, 172, 'pd00097', 'dr0003', 'ru0008'),
    ('pw00200', '70/40', 36.2, 'Cedera kepala berat, herniasi otak', 'Meninggal dunia setelah RJP tidak berhasil', '2026-10-25 03:15:00', '2026-10-25 05:10:00', 70.00, 172, 'pd00097', 'dr0005', 'ru0021'),

    -- I. ps0006 Sri Wahyuni - STEMI, syok kardiogenik (MENINGGAL 2026-12-02, ICU-02)
    ('pw00201', '85/55', 36.5, 'Infark miokard akut (STEMI)', 'Nyeri dada hebat, dirujuk ICU', '2026-12-01 20:45:00', '2026-12-01 21:40:00', 51.80, 150, 'pd00098', 'dr0003', 'ru0008'),
    ('pw00202', '80/50', 36.4, 'STEMI inferior dengan syok kardiogenik', NULL, '2026-12-01 22:00:00', '2026-12-01 23:00:00', 51.80, 150, 'pd00098', 'dr0009', 'ru0022'),
    ('pw00203', '75/45', 36.3, 'Observasi tanda vital, kondisi kritis', NULL, '2026-12-02 02:10:00', '2026-12-02 02:25:00', 51.80, 150, 'pd00098', 'pr0006', 'ru0022'),
    ('pw00204', '60/40', 36.2, 'Syok kardiogenik, henti jantung', 'Meninggal dunia setelah RJP tidak berhasil', '2026-12-02 04:30:00', '2026-12-02 05:20:00', 51.80, 150, 'pd00098', 'dr0009', 'ru0022');

-- ---------------------------------------------------------
-- 4. DETAIL_TINDAKAN
-- ---------------------------------------------------------
INSERT INTO detail_tindakan (id_perawatan, id_tindakan, jumlah, hasil) VALUES
    -- A
    ('pw00156', 'td0001', 1, 'Sesak saat berbaring, edema tungkai, JVP meningkat'),
    ('pw00156', 'td0012', 1, 'Kardiomegali, edema paru'),
    ('pw00156', 'td0013', 1, 'Takikardia sinus, LVH'),
    ('pw00157', 'td0001', 1, 'Sesak berkurang, edema tungkai berkurang'),
    ('pw00157', 'td0023', 1, 'EF 35%, hipokinetik global'),
    ('pw00159', 'td0001', 1, 'Sesak berkurang, edema tungkai minimal'),
    ('pw00161', 'td0001', 1, 'Sesak berkurang, edema tungkai minimal'),
    -- B
    ('pw00164', 'td0001', 1, 'Demam tinggi hari ke-3, nyeri kepala'),
    ('pw00164', 'td0002', 1, 'Trombosit 88.000/µL, hematokrit 42%'),
    ('pw00164', 'td0004', 1, 'NS1 positif'),
    ('pw00165', 'td0001', 1, 'Nyeri perut, ptekie di lengan'),
    ('pw00165', 'td0003', 2, 'Pagi 71.000/µL, siang 65.000/µL'),
    ('pw00167', 'td0001', 1, 'Pasien lemas, tidak ada perdarahan'),
    ('pw00167', 'td0003', 1, 'Trombosit 79.000/µL'),
    -- C
    ('pw00168', 'td0001', 1, 'Lemas, napas cepat dan dalam, nyeri perut'),
    ('pw00168', 'td0006', 1, 'GDS 486 mg/dL'),
    ('pw00168', 'td0009', 1, 'Keton urin +3, glukosuria +4'),
    ('pw00168', 'td0010', 1, 'Kreatinin 1,4 mg/dL'),
    ('pw00168', 'td0024', 1, 'pH 7,18; HCO3 9 mEq/L'),
    ('pw00169', 'td0001', 1, 'Kesadaran composmentis, napas Kussmaul membaik'),
    ('pw00169', 'td0006', 4, 'GDS tiap jam: 412, 360, 301, 255 mg/dL'),
    ('pw00171', 'td0001', 1, 'Mual berkurang, nafsu makan membaik'),
    ('pw00171', 'td0006', 2, 'Pagi 198 mg/dL, siang 176 mg/dL'),
    ('pw00173', 'td0001', 1, 'Kondisi stabil, KAD teratasi'),
    ('pw00173', 'td0006', 1, 'GDS 164 mg/dL'),
    ('pw00173', 'td0007', 1, 'HbA1c 11,2%'),
    -- D
    ('pw00175', 'td0001', 1, 'Mengi, ekspirasi memanjang, SpO2 90%'),
    ('pw00175', 'td0012', 1, 'Hiperinflasi paru, diafragma mendatar'),
    ('pw00175', 'td0024', 1, 'pH 7,33; pCO2 52 mmHg; pO2 64 mmHg'),
    ('pw00176', 'td0001', 1, 'Sesak berkurang, SpO2 94% dengan oksigen nasal'),
    -- E
    ('pw00179', 'td0001', 1, 'Benjolan lipat paha kanan, reponibel'),
    ('pw00179', 'td0014', 1, 'Hernia inguinalis lateralis dekstra, tanpa strangulasi'),
    ('pw00180', 'td0020', 1, 'Herniorafi dengan mesh, tanpa komplikasi'),
    ('pw00183', 'td0001', 1, 'Luka operasi kering, tidak ada infeksi'),
    -- F
    ('pw00184', 'td0001', 1, 'Nyeri kepala hebat, edema tungkai'),
    ('pw00184', 'td0009', 1, 'Protein urin +3'),
    ('pw00185', 'td0001', 1, 'Nyeri kepala berkurang, refleks patella normal'),
    ('pw00185', 'td0015', 1, 'Janin tunggal hidup, DJJ 142x/menit'),
    ('pw00187', 'td0001', 1, 'Nyeri kepala minimal, tekanan darah mulai terkontrol'),
    -- G
    ('pw00190', 'td0001', 1, 'Sesak berat, ronki basah kedua paru, akral dingin'),
    ('pw00190', 'td0002', 1, 'Leukosit 21.500/µL, trombosit 118.000/µL'),
    ('pw00190', 'td0012', 1, 'Infiltrat bilateral'),
    ('pw00190', 'td0022', 1, 'Sampel diambil sebelum antibiotik'),
    ('pw00191', 'td0001', 1, 'Hipotensi persisten, akral dingin'),
    ('pw00191', 'td0024', 1, 'pH 7,28; pCO2 32 mmHg; pO2 62 mmHg'),
    ('pw00192', 'td0001', 1, 'Kesadaran menurun, produksi urin menurun'),
    ('pw00192', 'td0010', 1, 'Kreatinin 2,8 mg/dL, ureum 96 mg/dL'),
    ('pw00194', 'td0001', 1, 'Kesadaran somnolen, hipotensi refrakter'),
    ('pw00196', 'td0001', 1, 'Gagal napas, SpO2 82%'),
    ('pw00196', 'td0026', 1, 'Terpasang ETT dan ventilator mekanik'),
    ('pw00198', 'td0001', 1, 'Henti jantung, asistol'),
    ('pw00198', 'td0025', 1, 'RJP 45 menit, tidak ada respons'),
    -- H
    ('pw00199', 'td0001', 1, 'Penurunan kesadaran GCS 6, pupil anisokor'),
    ('pw00199', 'td0021', 1, 'Perdarahan epidural temporal kanan, midline shift 9 mm'),
    ('pw00199', 'td0026', 1, 'Intubasi ETT, ventilasi dengan bag'),
    ('pw00200', 'td0001', 1, 'Tidak ada respons nyeri, pupil dilatasi'),
    ('pw00200', 'td0025', 1, 'RJP 30 menit, tidak ada respons'),
    -- I
    ('pw00201', 'td0001', 1, 'Nyeri dada hebat menjalar ke lengan kiri, keringat dingin'),
    ('pw00201', 'td0013', 1, 'ST elevasi di lead II, III, aVF'),
    ('pw00201', 'td0027', 1, 'Troponin I 9,2 ng/mL'),
    ('pw00202', 'td0001', 1, 'Syok kardiogenik, akral dingin'),
    ('pw00202', 'td0023', 1, 'EF 25%, hipokinetik dinding inferior'),
    ('pw00204', 'td0001', 1, 'Henti jantung, asistol'),
    ('pw00204', 'td0025', 1, 'RJP 40 menit, tidak ada respons');

-- ---------------------------------------------------------
-- 5. RESEP: rs00106 - rs00123 (18 baris)
-- ---------------------------------------------------------
INSERT INTO resep (id_resep, tanggal_resep, id_perawatan, id_apoteker) VALUES
    ('rs00106', '2026-12-04 23:25:00', 'pw00156', 'ap0001'),
    ('rs00107', '2026-12-05 08:50:00', 'pw00157', 'ap0003'),
    ('rs00108', '2026-12-06 15:40:00', 'pw00164', 'ap0004'),
    ('rs00109', '2026-12-07 09:10:00', 'pw00165', 'ap0003'),
    ('rs00110', '2026-12-05 04:55:00', 'pw00168', 'ap0001'),
    ('rs00111', '2026-12-06 09:00:00', 'pw00171', 'ap0003'),
    ('rs00112', '2026-12-07 09:10:00', 'pw00173', 'ap0002'),
    ('rs00113', '2026-12-07 06:20:00', 'pw00175', 'ap0001'),
    ('rs00114', '2026-12-07 09:30:00', 'pw00176', 'ap0004'),
    ('rs00115', '2026-12-07 10:15:00', 'pw00180', 'ap0002'),
    ('rs00116', '2026-12-05 20:50:00', 'pw00184', 'ap0004'),
    ('rs00117', '2026-12-06 09:10:00', 'pw00185', 'ap0001'),
    ('rs00118', '2026-11-15 23:50:00', 'pw00190', 'ap0003'),
    ('rs00119', '2026-11-16 00:50:00', 'pw00191', 'ap0002'),
    ('rs00120', '2026-11-18 09:00:00', 'pw00196', 'ap0001'),
    ('rs00121', '2026-10-25 02:05:00', 'pw00199', 'ap0004'),
    ('rs00122', '2026-12-01 21:05:00', 'pw00201', 'ap0002'),
    ('rs00123', '2026-12-01 22:20:00', 'pw00202', 'ap0003');

-- ---------------------------------------------------------
-- 6. DETAIL_RESEP
-- ---------------------------------------------------------
INSERT INTO detail_resep (id_resep, id_obat, dosis, jumlah, aturan_pakai) VALUES
    ('rs00106', 'ob0026', '20 mg', 3, 'Injeksi IV 2x sehari'),
    ('rs00106', 'ob0023', '5 mg', 30, '3x1 tablet sesudah makan'),
    ('rs00107', 'ob0027', '40 mg', 30, '1x1 tablet pagi hari'),
    ('rs00107', 'ob0016', '5 mg', 30, '1x1 tablet pagi hari'),
    ('rs00107', 'ob0031', '80 mg', 30, '1x1 tablet sesudah makan'),
    ('rs00108', 'ob0002', '120 mg/5 ml', 1, '3x1 sendok takar bila demam'),
    ('rs00108', 'ob0021', '500 ml', 4, 'Infus 20 tetes/menit'),
    ('rs00109', 'ob0002', '120 mg/5 ml', 1, '3x1 sendok takar bila demam'),
    ('rs00109', 'ob0021', '500 ml', 4, 'Infus 20 tetes/menit'),
    ('rs00110', 'ob0028', '100 IU/ml', 2, 'Drip IV sesuai protokol'),
    ('rs00110', 'ob0022', '500 ml', 6, 'Infus 30 tetes/menit'),
    ('rs00111', 'ob0028', '100 IU/ml', 1, 'Injeksi SC 3x sebelum makan'),
    ('rs00111', 'ob0019', '4 mg', 6, '3x1 tablet bila mual'),
    ('rs00112', 'ob0015', '500 mg', 60, '2x1 tablet sesudah makan'),
    ('rs00112', 'ob0028', '100 IU/ml', 1, 'Injeksi SC 3x sebelum makan'),
    ('rs00113', 'ob0018', '2 mg', 10, '3x1 tablet bila sesak'),
    ('rs00113', 'ob0035', '0,5 mg', 6, 'Nebulisasi 3x sehari'),
    ('rs00114', 'ob0034', '4 mg', 15, '3x1 tablet sesudah makan'),
    ('rs00114', 'ob0012', '500 mg', 10, '2x1 tablet, dihabiskan'),
    ('rs00115', 'ob0020', '30 mg', 3, 'Injeksi IV tiap 8 jam bila nyeri'),
    ('rs00115', 'ob0012', '500 mg', 10, '2x1 tablet, dihabiskan'),
    ('rs00115', 'ob0001', '500 mg', 10, '3x1 tablet bila nyeri'),
    ('rs00116', 'ob0029', '4 g', 2, 'Loading 4 g IV, lanjut 1 g/jam'),
    ('rs00116', 'ob0030', '10 mg', 30, '3x1 tablet bila TD >=160/110'),
    ('rs00117', 'ob0030', '10 mg', 30, '3x1 tablet sesudah makan'),
    ('rs00117', 'ob0006', '1 tablet', 30, '1x1 tablet malam hari'),
    ('rs00118', 'ob0014', '1 g', 5, 'Injeksi IV 1x sehari'),
    ('rs00118', 'ob0021', '500 ml', 4, 'Infus 20 tetes/menit'),
    ('rs00118', 'ob0001', '500 mg', 10, '3x1 tablet bila demam'),
    ('rs00119', 'ob0032', '4 mg/4 ml', 4, 'Drip IV titrasi sesuai tekanan darah'),
    ('rs00119', 'ob0022', '500 ml', 4, 'Infus 30 tetes/menit'),
    ('rs00120', 'ob0033', '5 mg/ml', 4, 'Injeksi IV sedasi, titrasi'),
    ('rs00120', 'ob0032', '4 mg/4 ml', 6, 'Drip IV titrasi sesuai tekanan darah'),
    ('rs00121', 'ob0021', '500 ml', 4, 'Infus 40 tetes/menit'),
    ('rs00121', 'ob0033', '5 mg/ml', 2, 'Injeksi IV sedasi saat intubasi'),
    ('rs00122', 'ob0031', '80 mg', 4, 'Loading 4 tablet dikunyah'),
    ('rs00122', 'ob0025', '5 mg', 1, 'Injeksi IV, sekali pemberian'),
    ('rs00123', 'ob0032', '4 mg/4 ml', 4, 'Drip IV titrasi sesuai tekanan darah'),
    ('rs00123', 'ob0022', '500 ml', 2, 'Infus 30 tetes/menit');

COMMIT;

