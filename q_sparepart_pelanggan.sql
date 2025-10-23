SELECT id_sparepart, "Total_Pemakaian"
FROM(
SELECT id_sparepart, SUM(jumlah_sparepart) AS "Total_Pemakaian"
FROM "SERVICE_SPAREPART"
GROUP BY id_sparepart
) AS "Subquery"
ORDER BY "Total_Pemakaian" DESC;