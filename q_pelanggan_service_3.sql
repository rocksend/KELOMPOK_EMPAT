SELECT 
    p.id_pelanggan,
    p.nama_depan,
    p.nama_belakang,
    COUNT(s.id_service) AS jumlah_service
FROM public."PELANGGAN" p
JOIN public."SERVICE" s ON p.id_pelanggan = s.id_pelanggan
GROUP BY p.id_pelanggan, p.nama_depan, p.nama_belakang
HAVING COUNT(s.id_service) = (
    SELECT MAX(jumlah_service)
    FROM (
        SELECT COUNT(s2.id_service) AS jumlah_service
        FROM public."SERVICE" s2
        GROUP BY s2.id_pelanggan
    ) AS subquery
);