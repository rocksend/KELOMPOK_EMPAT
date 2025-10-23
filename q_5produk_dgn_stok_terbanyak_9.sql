SELECT *
FROM (
    SELECT 
        id_sparepart,
        nama_barang,
        stok_awal
    FROM public."SPAREPART"
    ORDER BY stok_awal DESC
    LIMIT 5
) AS top_sparepart;