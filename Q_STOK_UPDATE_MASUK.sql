CREATE OR REPLACE VIEW "Q_STOK_UPDATE_MASUK" AS
SELECT
    s.id_sparepart,
    s.nama_barang,
    s.stok_awal,
    COALESCE((
        SELECT SUM(CAST(p.jumlah AS INTEGER))
        FROM "SPAREPART_PEMBELIAN" p
        WHERE p.id_sparepart = s.id_sparepart
    ), 0) AS stok_masuk
FROM "SPAREPART" s;
