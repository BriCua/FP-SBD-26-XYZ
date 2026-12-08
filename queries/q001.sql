-- AUTHOR   : AGWYN SATRIA DHIAURAHMAN
-- NRP      : 5025261140

-- COBA PISAHIN SISTOLIK DAN DIASTOLIK
WITH tekananDarahPerawatan AS 
(
	SELECT 
		id_perawatan,
		SPLIT_PART(tekanan_darah, '/', 1)::INTEGER AS sistolik,
		SPLIT_PART(tekanan_darah, '/', 2)::INTEGER AS diastolik
	FROM perawatan
),
diagnosisHipertensi AS
(
	SELECT 
		pas.id_pasien
	FROM pasien pas
	JOIN pendaftaran reg
		ON pas.id_pasien = reg.id_pasien
	JOIN perawatan per
		ON reg.id_pendaftaran = per.id_pendaftaran
	WHERE per.diagnosa ILIKE '%Hipertensi%'
	-- JOIN tekananDarahPerawatan AS BP
	-- 	ON BP.id_perawatan = per.id_perawatan
),
bpHipertensi AS 
(
	SELECT * FROM tekananDarahPerawatan
	WHERE sistolik >= 140 AND diastolik >= 90
),
persistentHipertensi AS 
(
	SELECT 
		pas.id_pasien, 
		COUNT(*) AS jumlahHiper
	FROM bpHipertensi BP
	JOIN perawatan per
		ON BP.id_perawatan = per.id_perawatan
	JOIN pendaftaran regist
		ON per.id_pendaftaran  = regist.id_pendaftaran
	JOIN pasien pas
		ON pas.id_pasien = regist.id_pasien
	GROUP BY pas.id_pasien
	HAVING COUNT(*) > 1
), 
pasienHipertensi AS
(
	SELECT id_pasien FROM persistentHipertensi
	UNION
	SELECT id_pasien FROM diagnosisHipertensi
),
patientAge AS (
    SELECT 
        ph.id_pasien,
        EXTRACT(
            YEAR FROM AGE(
                MAX(care.waktu_mulai)::DATE,
                pas.tanggal_lahir
            )
        )::INTEGER AS umur
    FROM pasienHipertensi ph
    JOIN pasien pas
        ON ph.id_pasien = pas.id_pasien
    JOIN pendaftaran regist
        ON ph.id_pasien = regist.id_pasien
    JOIN perawatan care
        ON regist.id_pendaftaran = care.id_pendaftaran
    GROUP BY
        ph.id_pasien,
        pas.tanggal_lahir
)
-- SELECT * FROM pasienHipertensi
SELECT 
	CASE 
		WHEN umur < 20 THEN '<20'
		WHEN umur <= 50 THEN '20-50'
		ELSE '>50'
	END AS kelompok_umur,
	COUNT(*) AS jumlah_pasien
	FROM patientAge 
	GROUP BY 
		CASE 
			WHEN umur < 20 THEN '<20'
			WHEN umur <=50 THEN '20-50'
			ELSE  '>50'
		END;
