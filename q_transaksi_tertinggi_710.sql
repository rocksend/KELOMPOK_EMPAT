SELECT 
    p.id_pelanggan,
    p.nama_depan,
    p.nama_belakang,
    SUM(js.biaya) AS total_transaksi
FROM public."PELANGGAN" p
JOIN public."SERVICE" s ON p.id_pelanggan = s.id_pelanggan
JOIN public."SERVICE_JENIS_SERVICE" sjs ON s.id_service = sjs.id_service
JOIN public."JENIS_SERVICE" js ON sjs.id_jenis = js.id_jenis
GROUP BY p.id_pelanggan, p.nama_depan, p.nama_belakang
ORDER BY total_transaksi DESC;
