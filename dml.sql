-- MASTER TABLE
CREATE TABLE tenaga_medis (
    id_tenaga CHAR(6) 			NOT NULL PRIMARY KEY,
    nama_tenaga VARCHAR(100) 	NOT NULL,
    no_telepon VARCHAR(15) 		NOT NULL,
    posisi VARCHAR(10) 			NOT NULL,
    email VARCHAR(100) 			NOT NULL,
    spesialisasi VARCHAR(50)
);

CREATE TABLE pasien (
    id_pasien CHAR(6) 			NOT NULL PRIMARY KEY,
    nama_pasien VARCHAR(100) 	NOT NULL,
    no_telepon VARCHAR(15) 		NOT NULL,
    jenis_kelamin CHAR(1) 		NOT NULL,
    tanggal_lahir DATE 			NOT NULL,
    nik CHAR(16) 				NOT NULL,
    alamat VARCHAR(255),
    no_bpjs CHAR(13),
    riwayat_alergi VARCHAR(100),
);

CREATE TABLE staff (
    id_staff CHAR(6) 		NOT NULL PRIMARY KEY,
    nama_staff VARCHAR(100) NOT NULL,
    email VARCHAR(100) 		NOT NULL,
    no_telepon VARCHAR(15) 	NOT NULL,
    posisi VARCHAR(30) 		NOT NULL,
);

CREATE TABLE tindakan (
    id_tindakan CHAR(6) 		NOT NULL PRIMARY KEY,
    nama_tindakan VARCHAR(100) 	NOT NULL,
    kategori VARCHAR(10) 		NOT NULL,
);

CREATE TABLE obat (
    id_obat CHAR(6) 			NOT NULL PRIMARY KEY,
    nama_obat VARCHAR(100) 		NOT NULL,
    satuan VARCHAR(15) 			NOT NULL,
    stok INT 					NOT NULL,
    golongan VARCHAR(15) 		NOT NULL,
);

--- LEVEL 1 DEPENDENCIES

CREATE TABLE ruangan (
    id_ruangan CHAR(6) 			NOT NULL PRIMARY KEY,
    nomor_ruangan VARCHAR(10) 	NOT NULL,
    jenis_ruangan VARCHAR(15) 	NOT NULL,
    id_pengawas CHAR(6) 		NOT NULL,
	
    CONSTRAINT fk_ruangan_pengawas 
		FOREIGN KEY (id_pengawas)
        REFERENCES tenaga_medis (id_tenaga)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE pendaftaran (
    id_pendaftaran CHAR(7) 			NOT NULL PRIMARY KEY,
    tanggal_daftar TIMESTAMP 		NOT NULL,
    alasan VARCHAR(15) 				NOT NULL,
    status_pendaftaran VARCHAR(10) 	NOT NULL,
    metode_pembayaran VARCHAR(15) 	NOT NULL,
    id_pasien CHAR(6) 				NOT NULL,
    id_staff CHAR(6) 				NOT NULL,
    status_pasien VARCHAR(12),

	
    CONSTRAINT fk_pendaftaran_pasien 
		FOREIGN KEY (id_pasien)
        REFERENCES pasien (id_pasien)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
		
    CONSTRAINT fk_pendaftaran_staff 
		FOREIGN KEY (id_staff)
        REFERENCES staff (id_staff)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

--- LEVEL 2 DEPENDENCIES
CREATE TABLE peralatan (
    id_peralatan CHAR(6) 		NOT NULL PRIMARY KEY,
    jenis_peralatan VARCHAR(50) NOT NULL,
    kondisi VARCHAR(10) 		NOT NULL,
    id_ruangan CHAR(6) 			NOT NULL,

	CONSTRAINT fk_peralatan_ruangan 
		FOREIGN KEY (id_ruangan)
        REFERENCES ruangan (id_ruangan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE perawatan (
    id_perawatan CHAR(7) 		NOT NULL PRIMARY KEY,
    tekanan_darah VARCHAR(7) 	NOT NULL,
    suhu_tubuh NUMERIC(4,1) 	NOT NULL,
    diagnosa VARCHAR(255) 		NOT NULL,
    waktu_mulai TIMESTAMP 		NOT NULL,
    waktu_selesai TIMESTAMP,
    berat_badan NUMERIC(5,2) 	NOT NULL,
    tinggi_badan NUMERIC(5,2) 	NOT NULL,
    id_pendaftaran CHAR(7) 		NOT NULL,
    id_tenaga CHAR(6) 			NOT NULL,
    id_ruangan CHAR(6) 			NOT NULL,
    catatan VARCHAR(255),
    CONSTRAINT pk_perawatan PRIMARY KEY (id_perawatan),
	
	-- We would not be able to delete pendaftaran
	-- Unless we delete perawatan, and other derivatives
	-- of pendaftaran first
    CONSTRAINT fk_perawatan_pendaftaran FOREIGN KEY (id_pendaftaran)
        REFERENCES pendaftaran (id_pendaftaran)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

	-- same thing with tenaga medis
    CONSTRAINT fk_perawatan_tenaga FOREIGN KEY (id_tenaga)
        REFERENCES tenaga_medis (id_tenaga)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

	-- same thing with ruangan
    CONSTRAINT fk_perawatan_ruangan FOREIGN KEY (id_ruangan)
        REFERENCES ruangan (id_ruangan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 4. Third-Level Dependent Tables
CREATE TABLE detail_tindakan (
    id_perawatan CHAR(7) 	NOT NULL,
    id_tindakan CHAR(6) 	NOT NULL,
    jumlah INT			 	NOT NULL,
    hasil VARCHAR(255),

	CONSTRAINT pk_detail_tindakan
		PRIMARY KEY(id_perawatan, id_tindakan),
	
    CONSTRAINT fk_detail_tindakan_perawatan 
		FOREIGN KEY (id_perawatan)
        REFERENCES perawatan (id_perawatan)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
		
    CONSTRAINT fk_detail_tindakan_tindakan 
		FOREIGN KEY (id_tindakan)
        REFERENCES tindakan (id_tindakan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE resep (
    id_resep CHAR(7) 		NOT NULL PRIMARY KEY,
    tanggal_resep TIMESTAMP NOT NULL,
    id_perawatan CHAR(7) 	NOT NULL,
    id_apoteker CHAR(6) 	NOT NULL,
	
    CONSTRAINT fk_resep_perawatan 
		FOREIGN KEY (id_perawatan)
        REFERENCES perawatan (id_perawatan)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
		
    CONSTRAINT fk_resep_apoteker 
		FOREIGN KEY (id_apoteker)
        REFERENCES tenaga_medis (id_tenaga)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


CREATE TABLE detail_resep (
    id_resep CHAR(7) 			NOT NULL,
    id_obat CHAR(6) 			NOT NULL,
    dosis VARCHAR(30) 			NOT NULL,
    jumlah INT 					NOT NULL,
    aturan_pakai VARCHAR(50) 	NOT NULL,
	
    CONSTRAINT pk_detail_resep 
		PRIMARY KEY (id_resep, id_obat),
		
    CONSTRAINT fk_detail_resep_resep 
		FOREIGN KEY (id_resep)
        REFERENCES resep (id_resep)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detail_resep_obat 
		FOREIGN KEY (id_obat)
        REFERENCES obat (id_obat)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
