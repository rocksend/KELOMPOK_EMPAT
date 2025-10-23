SELECT 
    k.id_kategori,
    k.nama_kategori,
    s.nama_barang,
    (s.harga * SUM(ss.jumlah_sparepart)) AS total_penjualan
FROM public."KATEGORI" k
JOIN public."SPAREPART" s ON k.id_kategori = s.id_kategori
JOIN public."SERVICE_SPAREPART" ss ON s.id_sparepart = ss.id_sparepart
GROUP BY k.id_kategori, k.nama_kategori, s.id_sparepart, s.nama_barang, s.harga
HAVING (s.harga * SUM(ss.jumlah_sparepart)) = (
    SELECT MAX(sub_total)
    FROM (
        SELECT s2.id_kategori, (s2.harga * SUM(ss2.jumlah_sparepart)) AS sub_total
        FROM public."SPAREPART" s2
        JOIN public."SERVICE_SPAREPART" ss2 ON s2.id_sparepart = ss2.id_sparepart
        GROUP BY s2.id_kategori, s2.id_sparepart, s2.harga
    ) AS subquery
    WHERE subquery.id_kategori = k.id_kategori
);
