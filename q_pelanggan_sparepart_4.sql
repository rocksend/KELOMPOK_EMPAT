SELECT 
    p.id_pelanggan,
    p.nama_depan,
    p.nama_belakang,
    (
        SELECT SUM(ss.jumlah_sparepart)
        FROM public."SERVICE" s
        JOIN public."SERVICE_SPAREPART" ss ON s.id_service = ss.id_service
        WHERE s.id_pelanggan = p.id_pelanggan
    ) AS total_sparepart
FROM public."PELANGGAN" p
ORDER BY total_sparepart DESC NULLS LAST;
