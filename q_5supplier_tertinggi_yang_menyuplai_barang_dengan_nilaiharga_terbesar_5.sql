SELECT 
    s.id_supplier,
    s.nama_perusahaan,
    subquery.total_nilai_rupiah
FROM (
    SELECT 
        p.id_supplier,
        SUM(CAST(sp.harga_beli AS NUMERIC) * CAST(sp.jumlah AS NUMERIC)) AS total_nilai_rupiah
    FROM public."PEMBELIAN" p
    JOIN public."SPAREPART_PEMBELIAN" sp 
        ON p.id_pembelian = sp.id_pembelian
    GROUP BY p.id_supplier
) AS subquery
JOIN public."SUPPLIER" s 
    ON s.id_supplier = subquery.id_supplier
ORDER BY subquery.total_nilai_rupiah DESC
LIMIT 5;