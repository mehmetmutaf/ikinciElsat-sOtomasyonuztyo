/*
================================================================================
  DOSYA   : 03_triggers_and_indexes.sql
  PROJE   : 2. El Alim-Satim Otomasyonu
  AMAC    : 3 tabloda INSERT / UPDATE / DELETE trigger'lari
            + 1 adet INSTEAD OF trigger (soft delete)
            + PK disinda 3 tabloda arama/filtreleme index'leri

  TRIGGER ZINCIRI (nested triggers acik varsayilir):
    Teklif KABUL  -> TR_Teklifler_AfterUpdate -> Siparis INSERT
                  -> TR_Siparisler_AfterInsert -> Ilan 'Satildi' + diger teklifler 'Reddedildi'
    Siparis SIL   -> TR_Siparisler_AfterDelete -> Ilan 'Yayinda' + kabul offer 'Bekliyor'
    Ilan SIL      -> TR_Ilanlar_InsteadOfDelete -> Silindi=1 (fiziksel silinmez)
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/*==============================================================================
  A) INDEX'LER  (PK disinda 3 tablo: Ilanlar, Kullanicilar, Siparisler)
==============================================================================*/

-- Ilanlar: kategori + durum + fiyat filtresi (usi en cok kullanilan filtre)
IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = N'IX_Ilanlar_Kategori_Durum_Fiyat'
                 AND object_id = OBJECT_ID(N'dbo.Ilanlar'))
BEGIN
    CREATE INDEX IX_Ilanlar_Kategori_Durum_Fiyat
        ON dbo.Ilanlar (KategoriID, Durum, Fiyat);
END
GO

-- Ilanlar: "en pahali urun" siralamasi icin
IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = N'IX_Ilanlar_Fiyat'
                 AND object_id = OBJECT_ID(N'dbo.Ilanlar'))
BEGIN
    CREATE INDEX IX_Ilanlar_Fiyat
        ON dbo.Ilanlar (Fiyat DESC);
END
GO

-- Kullanicilar: sehir/e-posta aramasi
IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = N'IX_Kullanicilar_Sehir_Eposta'
                 AND object_id = OBJECT_ID(N'dbo.Kullanicilar'))
BEGIN
    CREATE INDEX IX_Kullanicilar_Sehir_Eposta
        ON dbo.Kullanicilar (Sehir, Eposta);
END
GO

-- Siparisler: musteri bazli siparis gecmisi / "en cok satin alan" raporu
IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = N'IX_Siparisler_Alici_Tarih'
                 AND object_id = OBJECT_ID(N'dbo.Siparisler'))
BEGIN
    CREATE INDEX IX_Siparisler_Alici_Tarih
        ON dbo.Siparisler (AliciID, SiparisTarihi DESC);
END
GO

/*==============================================================================
  B) TABLO 1/3 : ILANLAR
     - AFTER UPDATE  -> GuncellenmeTarihi otomatik (UPDATE islemi trigger ile)
     - INSTEAD OF DELETE -> soft delete (SILME islemi trigger ile)
==============================================================================*/
CREATE OR ALTER TRIGGER dbo.TR_Ilanlar_AfterUpdate
ON dbo.Ilanlar
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- 0 satir etkileyen UPDATE deklare edildiginde trigger yine tetiklenir; zinciri durdur.
    IF NOT EXISTS (SELECT 1 FROM inserted)
        RETURN;

    -- Recursion guard: trigger'in kendi yazdigi GuncellenmeTarihi guncellemesini atla.
    IF UPDATE(GuncellenmeTarihi)
        RETURN;

    IF NOT (UPDATE(Baslik) OR UPDATE(Aciklama) OR UPDATE(Fiyat)
            OR UPDATE(Durum) OR UPDATE(KategoriID))
        RETURN;

    UPDATE i
       SET i.GuncellenmeTarihi = SYSDATETIME()
    FROM dbo.Ilanlar AS i
    INNER JOIN inserted AS ins ON ins.IlanID = i.IlanID;
END
GO

CREATE OR ALTER TRIGGER dbo.TR_Ilanlar_InsteadOfDelete
ON dbo.Ilanlar
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM deleted)
        RETURN;

    -- Fiziksel DELETE yapilmaz; ilan "silinmis" isaretlenir.
    -- Boylece FK baglantilari (teklif/siparis) korunur, raporlar 'Silindi' ile filtreler.
    UPDATE i
       SET i.Silindi            = 1,
           i.Durum              = N'Pasif',
           i.GuncellenmeTarihi  = SYSDATETIME()
    FROM dbo.Ilanlar AS i
    INNER JOIN deleted AS d ON d.IlanID = i.IlanID
    WHERE i.Silindi = 0;
END
GO

/*==============================================================================
  C) TABLO 2/3 : TEKLIFLER
     - AFTER INSERT -> ilan durumunu 'Teklifli' yapar (INSERT islemi trigger ile)
     - AFTER UPDATE -> kabul edilen teklif otomatik SIPARIS acar
==============================================================================*/
CREATE OR ALTER TRIGGER dbo.TR_Teklifler_AfterInsert
ON dbo.Teklifler
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM inserted)
        RETURN;

    UPDATE i
       SET i.Durum = N'Teklifli'
    FROM dbo.Ilanlar AS i
    INNER JOIN inserted AS ins ON ins.IlanID = i.IlanID
    WHERE i.Durum = N'Yayinda'
      AND i.Silindi = 0;
    -- Bu update, TR_Ilanlar_AfterUpdate'i tetikler -> GuncellenmeTarihi yazilir.
END
GO

CREATE OR ALTER TRIGGER dbo.TR_Teklifler_AfterUpdate
ON dbo.Teklifler
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM inserted) OR NOT EXISTS (SELECT 1 FROM deleted)
        RETURN;

    IF NOT UPDATE(Durum)
        RETURN;

    -- Sadece 'Bekliyor' -> 'KabulEdildi' gecisinde ve o ilana siparis yoksa siparis ac.
    -- 0 satirlik INSERT bile AFTER INSERT trigger'i tetikleyecegi icin once kontrol ediyoruz.
    IF NOT EXISTS (
        SELECT 1
        FROM inserted AS ins
        INNER JOIN deleted AS del ON del.TeklifID = ins.TeklifID
        WHERE ins.Durum = N'KabulEdildi'
          AND del.Durum <> N'KabulEdildi'
          AND NOT EXISTS (SELECT 1
                          FROM dbo.Siparisler AS s
                          WHERE s.IlanID = ins.IlanID)
    )
        RETURN;

    INSERT INTO dbo.Siparisler
        (IlanID, TeklifID, AliciID, SiparisTutari, OdemeDurumu, SiparisDurumu)
    SELECT  ins.IlanID,
            ins.TeklifID,
            ins.KullaniciID,
            ins.TeklifFiyati,
            N'Bekliyor',
            N'Hazirlaniyor'
    FROM inserted AS ins
    INNER JOIN deleted AS del ON del.TeklifID = ins.TeklifID
    WHERE ins.Durum = N'KabulEdildi'
      AND del.Durum <> N'KabulEdildi'
      AND NOT EXISTS (SELECT 1
                      FROM dbo.Siparisler AS s
                      WHERE s.IlanID = ins.IlanID);
    -- Buradaki INSERT, TR_Siparisler_AfterInsert'i tetikler.
END
GO

/*==============================================================================
  D) TABLO 3/3 : SIPARISLER
     - AFTER INSERT -> ilan 'Satildi', diger bekleyen teklifler 'Reddedildi'
     - AFTER DELETE -> ilan 'Yayinda', kabul edilmis teklif 'Bekliyor'
==============================================================================*/
CREATE OR ALTER TRIGGER dbo.TR_Siparisler_AfterInsert
ON dbo.Siparisler
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM inserted)
        RETURN;

    -- 1) Ilani satildi isaretle (ornek: siparis olusunca ilan 'Satildi' olur)
    UPDATE i
       SET i.Durum = N'Satildi'
    FROM dbo.Ilanlar AS i
    INNER JOIN inserted AS ins ON ins.IlanID = i.IlanID;

    -- 2) Ayni ilana verilmis diger bekleyen teklifleri reddet
    UPDATE t
       SET t.Durum = N'Reddedildi'
    FROM dbo.Teklifler AS t
    INNER JOIN inserted AS ins ON ins.IlanID = t.IlanID
    WHERE t.Durum = N'Bekliyor'
      AND (ins.TeklifID IS NULL OR t.TeklifID <> ins.TeklifID);
    -- Bu update TR_Teklifler_AfterUpdate'i tetikler; 'Reddedildi' oldugu icin yeni siparis acilmaz.
END
GO

CREATE OR ALTER TRIGGER dbo.TR_Siparisler_AfterDelete
ON dbo.Siparisler
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM deleted)
        RETURN;

    -- Ilani tekrar satisa ac (baska siparis yoksa)
    UPDATE i
       SET i.Durum = N'Yayinda'
    FROM dbo.Ilanlar AS i
    INNER JOIN deleted AS d ON d.IlanID = i.IlanID
    WHERE i.Silindi = 0
      AND NOT EXISTS (SELECT 1 FROM dbo.Siparisler AS s WHERE s.IlanID = i.IlanID);

    -- Kabul edilmis teklifi yeniden bekliyor duruma getir (tekrar kabul edilebilsin)
    UPDATE t
       SET t.Durum = N'Bekliyor'
    FROM dbo.Teklifler AS t
    INNER JOIN deleted AS d ON d.TeklifID = t.TeklifID
    WHERE t.Durum = N'KabulEdildi';
END
GO

/*------------------------------------------------------------------------------
  KONTROL
------------------------------------------------------------------------------*/
SELECT  t.name        AS TriggerAdi,
        OBJECT_NAME(t.parent_id) AS Tablo,
        t.is_disabled AS DevreDisi
FROM sys.triggers AS t
WHERE t.parent_id > 0
ORDER BY Tablo, TriggerAdi;
GO

SELECT  OBJECT_NAME(i.object_id) AS Tablo,
        i.name AS IndexAdi,
        i.is_primary_key AS PKmi
FROM sys.indexes AS i
WHERE i.object_id IN (OBJECT_ID(N'dbo.Ilanlar'),
                      OBJECT_ID(N'dbo.Kullanicilar'),
                      OBJECT_ID(N'dbo.Siparisler'))
  AND i.name IS NOT NULL
ORDER BY Tablo, IndexAdi;
GO

PRINT N'Aşama 3 tamam: trigger ve index’ler oluşturuldu.';
GO
