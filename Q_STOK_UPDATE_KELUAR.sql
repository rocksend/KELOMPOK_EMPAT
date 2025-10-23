CREATE OR REPLACE VIEW "Q_STOK_UPDATE_KELUAR" AS
SELECT
    s.id_sparepart,
    s.nama_barang,
    s.stok_awal,
    COALESCE((
        SELECT SUM(CAST(k.jumlah_sparepart AS INTEGER))
        FROM "SERVICE_SPAREPART" k
        WHERE k.id_sparepart = s.id_sparepart
    ), 0) AS stok_keluar
FROM "SPAREPART" s;
