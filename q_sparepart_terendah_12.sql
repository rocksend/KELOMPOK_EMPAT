SELECT 
    s.id_sparepart,
    s.nama_barang,
    s.harga,
    s.stok_awal,
    s.id_kategori
FROM public."SPAREPART" s
ORDER BY (
    SELECT COUNT(*)
    FROM public."SPAREPART" sp
    WHERE sp.harga <= s.harga
) ASC;