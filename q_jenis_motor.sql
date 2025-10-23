SELECT 
    m.jenis, 
    COUNT(s.id_service) AS jumlah_service
FROM public."MOTOR" m
LEFT JOIN public."SERVICE" s ON m.id_motor = s.id_motor
GROUP BY m.jenis
ORDER BY jumlah_service DESC;
