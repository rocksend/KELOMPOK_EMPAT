
SELECT
    s.id_sparepart,
    s.nama_barang,
    s.stok_awal,

    COALESCE((
        SELECT SUM(CAST(p.jumlah AS INTEGER))
        FROM "SPAREPART_PEMBELIAN" p
        WHERE p.id_sparepart = s.id_sparepart
    ), 0) AS stok_masuk,

    COALESCE((
        SELECT SUM(CAST(k.jumlah_sparepart AS INTEGER))
        FROM "SERVICE_SPAREPART" k
        WHERE k.id_sparepart = s.id_sparepart
    ), 0) AS stok_keluar,

    CAST(s.stok_awal AS INTEGER)
    + COALESCE((
        SELECT SUM(CAST(p.jumlah AS INTEGER))
        FROM "SPAREPART_PEMBELIAN" p
        WHERE p.id_sparepart = s.id_sparepart
    ), 0)
    - COALESCE((
        SELECT SUM(CAST(k.jumlah_sparepart AS INTEGER))
        FROM "SERVICE_SPAREPART" k
        WHERE k.id_sparepart = s.id_sparepart
    ), 0) AS stok_tersedia

FROM "SPAREPART" s;
