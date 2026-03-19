-- ============================================================
-- IRIS DATASET - SQL QUERIES
-- ============================================================

-- Query awal: ambil semua data
SELECT * FROM iris;


-- ============================================================
-- 1. Distribusi setiap spesies iris dalam dataset
-- ============================================================
SELECT
    species,
    COUNT(*) AS jumlah,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM iris), 2) AS persentase
FROM iris
GROUP BY species
ORDER BY jumlah DESC;


-- ============================================================
-- 2. Korelasi antara petal_length dan petal_width
--    Menggunakan rumus Pearson Correlation Coefficient
-- ============================================================
SELECT
    ROUND(
        (
            COUNT(*) * SUM(petal_length * petal_width)
            - SUM(petal_length) * SUM(petal_width)
        ) /
        (
            SQRT(
                (COUNT(*) * SUM(petal_length * petal_length) - SUM(petal_length) * SUM(petal_length))
                *
                (COUNT(*) * SUM(petal_width * petal_width) - SUM(petal_width) * SUM(petal_width))
            )
        ),
    4) AS korelasi_petal_length_vs_width
FROM iris;


-- ============================================================
-- 3. Rata-rata sepal_length untuk setiap spesies iris
-- ============================================================
SELECT
    species,
    ROUND(AVG(sepal_length), 3) AS avg_sepal_length
FROM iris
GROUP BY species
ORDER BY avg_sepal_length DESC;


-- ============================================================
-- 4. Spesies iris dengan petal area terbesar (rata-rata)
-- ============================================================
SELECT
    species,
    ROUND(AVG(petal_area), 4) AS avg_petal_area,
    ROUND(MAX(petal_area), 4) AS max_petal_area,
    ROUND(MIN(petal_area), 4) AS min_petal_area
FROM iris
GROUP BY species
ORDER BY avg_petal_area DESC
LIMIT 1;

-- Jika ingin melihat semua spesies (untuk perbandingan):
SELECT
    species,
    ROUND(AVG(petal_area), 4) AS avg_petal_area,
    ROUND(MAX(petal_area), 4) AS max_petal_area,
    ROUND(MIN(petal_area), 4) AS min_petal_area
FROM iris
GROUP BY species
ORDER BY avg_petal_area DESC;


-- ============================================================
-- 5. Jumlah observasi untuk setiap spesies iris
-- ============================================================
SELECT
    species,
    COUNT(*) AS jumlah_observasi
FROM iris
GROUP BY species
ORDER BY species;

