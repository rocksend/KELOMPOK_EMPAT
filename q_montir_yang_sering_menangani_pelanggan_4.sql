SELECT 
    k.id_karyawan,
    k.nama_depan,
    k.nama_belakang,
    COUNT(s.id_service) AS jumlah_service
FROM public."KARYAWAN" k
JOIN public."SERVICE" s ON k.id_karyawan = s.id_karyawan
GROUP BY k.id_karyawan, k.nama_depan, k.nama_belakang
HAVING COUNT(s.id_service) = (
    SELECT MAX(jumlah_service)
    FROM (
        SELECT COUNT(s2.id_service) AS jumlah_service
        FROM public."SERVICE" s2
        GROUP BY s2.id_karyawan
    ) AS subquery
);