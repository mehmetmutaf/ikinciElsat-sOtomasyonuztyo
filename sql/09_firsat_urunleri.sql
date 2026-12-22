/*
================================================================================
  DOSYA   : 09_firsat_urunleri.sql
  AMAC    : "Fırsat Ürünleri" özelliği: kullanıcıların hızlı satmak istediği
            ilanları işaretleyebilmesi. Ilanlar tablosuna FirsatMi alanı ekler,
            ilgili procedure/view'ları günceller ve fırsat view/procedure'u oluşturur.
  NOT     : 01-07 (ve varsa 08) sonrası çalıştırılır. Tekrar çalıştırılabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* 1) Kolon (varsa atla) */
IF COL_LENGTH('dbo.Ilanlar', 'FirsatMi') IS NULL
BEGIN
    ALTER TABLE dbo.Ilanlar ADD FirsatMi BIT NOT NULL
        CONSTRAINT DF_Ilanlar_FirsatMi DEFAULT (0);
END
GO

/* 2) Ilan procedure'leri (FirsatMi destekli) */
CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Ekle
    @KullaniciID INT,
    @KategoriID  INT,
    @Baslik      NVARCHAR(200),
    @Aciklama    NVARCHAR(MAX) = NULL,
    @Fiyat       DECIMAL(18,2),
    @Durum       NVARCHAR(20)  = N'Yayinda',
    @FirsatMi    BIT           = 0,
    @YeniID      INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Satici (KullaniciID) bulunamadi: %d', 16, 1, @KullaniciID);
        RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE KategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Kategori bulunamadi: %d', 16, 1, @KategoriID);
        RETURN;
    END

    INSERT INTO dbo.Ilanlar (KullaniciID, KategoriID, Baslik, Aciklama, Fiyat, Durum, FirsatMi)
    VALUES (@KullaniciID, @KategoriID, @Baslik, @Aciklama, @Fiyat, @Durum, ISNULL(@FirsatMi, 0));

    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Listele
    @IlanID       INT           = NULL,
    @KullaniciID  INT           = NULL,
    @KategoriID   INT           = NULL,
    @Durum        NVARCHAR(20)  = NULL,
    @Baslik       NVARCHAR(200) = NULL,
    @MinFiyat     DECIMAL(18,2) = NULL,
    @MaxFiyat     DECIMAL(18,2) = NULL,
    @SadeceAktif  BIT           = 1,
    @SadeceFirsat BIT           = 0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  i.IlanID, i.Baslik, i.Fiyat, i.Durum, i.FirsatMi, i.IlanTarihi, i.GuncellenmeTarihi,
            i.KullaniciID, u.Ad + N' ' + u.Soyad AS SaticiAdi,
            i.KategoriID, k.KategoriAdi,
            i.Silindi
    FROM dbo.Ilanlar AS i
    JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
    JOIN dbo.Kategoriler  AS k ON k.KategoriID  = i.KategoriID
    WHERE (@IlanID      IS NULL OR i.IlanID      = @IlanID)
      AND (@KullaniciID IS NULL OR i.KullaniciID = @KullaniciID)
      AND (@KategoriID  IS NULL OR i.KategoriID  = @KategoriID)
      AND (@Durum       IS NULL OR i.Durum       = @Durum)
      AND (@Baslik      IS NULL OR i.Baslik      LIKE N'%' + @Baslik + N'%')
      AND (@MinFiyat    IS NULL OR i.Fiyat      >= @MinFiyat)
      AND (@MaxFiyat    IS NULL OR i.Fiyat      <= @MaxFiyat)
      AND (@SadeceAktif = 0     OR i.Silindi     = 0)
      AND (@SadeceFirsat = 0    OR i.FirsatMi    = 1)
    ORDER BY i.FirsatMi DESC, i.IlanTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Guncelle
    @IlanID     INT,
    @KategoriID INT,
    @Baslik     NVARCHAR(200),
    @Aciklama   NVARCHAR(MAX) = NULL,
    @Fiyat      DECIMAL(18,2),
    @Durum      NVARCHAR(20),
    @FirsatMi   BIT           = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID = @IlanID AND Silindi = 0)
    BEGIN
        RAISERROR(N'Ilana bulunamadi veya silinmis: IlanID: %d', 16, 1, @IlanID);
        RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE KategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Kategori bulunamadi: %d', 16, 1, @KategoriID);
        RETURN;
    END

    UPDATE dbo.Ilanlar
       SET KategoriID = @KategoriID,
           Baslik     = @Baslik,
           Aciklama   = @Aciklama,
           Fiyat      = @Fiyat,
           Durum      = @Durum,
           FirsatMi   = COALESCE(@FirsatMi, FirsatMi)
     WHERE IlanID = @IlanID;

    -- GuncellenmeTarihi'ni TR_Ilanlar_AfterUpdate trigger'i otomatik yazar.
END
GO

/* 3) Detay VIEW + procedure (FirsatMi dahil) */
CREATE OR ALTER VIEW dbo.vw_IlanDetaylari
AS
SELECT  i.IlanID,
        i.Baslik,
        i.Aciklama,
        i.Fiyat,
        i.Durum,
        i.FirsatMi,
        i.IlanTarihi,
        i.GuncellenmeTarihi,
        k.KategoriID,
        k.KategoriAdi,
        u.KullaniciID  AS SaticiID,
        u.Ad + N' ' + u.Soyad AS SaticiAdi,
        u.Sehir        AS SaticiSehri,
        i.Silindi
FROM dbo.Ilanlar AS i
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
JOIN dbo.Kategoriler  AS k ON k.KategoriID  = i.KategoriID;
GO

CREATE OR ALTER PROCEDURE dbo.usp_vw_IlanDetaylari_Listele
    @Baslik NVARCHAR(200) = NULL,
    @IlanID INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT IlanID, Baslik, Aciklama, Fiyat, Durum, FirsatMi, IlanTarihi, GuncellenmeTarihi,
           KategoriID, KategoriAdi, SaticiID, SaticiAdi, SaticiSehri, Silindi
    FROM dbo.vw_IlanDetaylari
    WHERE (@Baslik IS NULL OR Baslik LIKE N'%' + @Baslik + N'%')
      AND (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY IlanTarihi DESC;
END
GO

/* 4) Fırsat Ürünleri view + procedure */
CREATE OR ALTER VIEW dbo.vw_FirsatUrunleri
AS
SELECT  i.IlanID,
        i.Baslik,
        i.Aciklama,
        i.Fiyat,
        i.Durum,
        i.IlanTarihi,
        i.GuncellenmeTarihi,
        DATEDIFF(DAY, i.IlanTarihi, SYSDATETIME()) AS YayindaGunSayisi,
        k.KategoriAdi,
        u.KullaniciID AS SaticiID,
        u.Ad + N' ' + u.Soyad AS SaticiAdi,
        u.Sehir AS SaticiSehri,
        (SELECT COUNT(*) FROM dbo.Teklifler AS t WHERE t.IlanID = i.IlanID AND t.Durum = N'Bekliyor') AS BekleyenTeklifSayisi
FROM dbo.Ilanlar AS i
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
JOIN dbo.Kategoriler  AS k ON k.KategoriID  = i.KategoriID
WHERE i.Silindi = 0
  AND i.FirsatMi = 1
  AND i.Durum IN (N'Yayinda', N'Teklifli');
GO

CREATE OR ALTER PROCEDURE dbo.usp_vw_FirsatUrunleri_Listele
    @Baslik    NVARCHAR(200) = NULL,
    @SaticiAdi NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT IlanID, Baslik, Aciklama, Fiyat, Durum, IlanTarihi, GuncellenmeTarihi,
           YayindaGunSayisi, KategoriAdi, SaticiID, SaticiAdi, SaticiSehri, BekleyenTeklifSayisi
    FROM dbo.vw_FirsatUrunleri
    WHERE (@Baslik    IS NULL OR Baslik    LIKE N'%' + @Baslik + N'%')
      AND (@SaticiAdi IS NULL OR SaticiAdi LIKE N'%' + @SaticiAdi + N'%')
    ORDER BY Fiyat ASC, IlanTarihi DESC;
END
GO

/* 5) Bazı mevcut ilanları fırsat olarak işaretle (demo) */
UPDATE dbo.Ilanlar
   SET FirsatMi = 1
 WHERE Silindi = 0
   AND Durum IN (N'Yayinda', N'Teklifli')
   AND IlanID IN (SELECT TOP (12) IlanID FROM dbo.Ilanlar WHERE Silindi = 0 AND Durum IN (N'Yayinda', N'Teklifli') ORDER BY Fiyat ASC);
GO

PRINT N'09_firsat_urunleri.sql tamamlandi.';
GO
