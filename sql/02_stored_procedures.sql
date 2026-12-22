/*
================================================================================
  DOSYA   : 02_stored_procedures.sql
  PROJE   : 2. El Alim-Satim Otomasyonu
  AMAC    : 6 tablo x 4 islem = 24 CRUD stored procedure
  KURAL   : Tum veri degisiklikleri UYGULAMA TARAFINDAN DOGRUDAN YAPILMAZ;
            her sey bu procedure'lar uzerinden yapilir.
  NOT     : "Ekle" procedure'lari @YeniID OUTPUT ile yeni kimligi dondurur.
            "Listele" procedure'larinda NULL parametre = filtre yok.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/*==============================================================================
  1) KATEGORILER
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Kategoriler_Ekle
    @KategoriAdi   NVARCHAR(100),
    @UstKategoriID INT          = NULL,
    @Aciklama      NVARCHAR(500) = NULL,
    @YeniID        INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF @UstKategoriID IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE KategoriID = @UstKategoriID)
    BEGIN
        RAISERROR(N'Ust kategori bulunamadi. UstKategoriID: %d', 16, 1, @UstKategoriID);
        RETURN;
    END

    INSERT INTO dbo.Kategoriler (KategoriAdi, UstKategoriID, Aciklama)
    VALUES (@KategoriAdi, @UstKategoriID, @Aciklama);

    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kategoriler_Listele
    @KategoriID    INT          = NULL,
    @KategoriAdi   NVARCHAR(100)= NULL,
    @UstKategoriID INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  k.KategoriID,
            k.KategoriAdi,
            k.UstKategoriID,
            ust.KategoriAdi AS UstKategoriAdi,
            k.Aciklama,
            k.OlusturmaTarihi
    FROM dbo.Kategoriler AS k
    LEFT JOIN dbo.Kategoriler AS ust ON ust.KategoriID = k.UstKategoriID
    WHERE (@KategoriID    IS NULL OR k.KategoriID    = @KategoriID)
      AND (@KategoriAdi   IS NULL OR k.KategoriAdi   LIKE N'%' + @KategoriAdi + N'%')
      AND (@UstKategoriID IS NULL OR k.UstKategoriID = @UstKategoriID)
    ORDER BY k.KategoriAdi;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kategoriler_Guncelle
    @KategoriID    INT,
    @KategoriAdi   NVARCHAR(100),
    @UstKategoriID INT           = NULL,
    @Aciklama      NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE KategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Kategori bulunamadi. KategoriID: %d', 16, 1, @KategoriID);
        RETURN;
    END
    IF @UstKategoriID = @KategoriID
    BEGIN
        RAISERROR(N'Bir kategori kendi ust kategorisi olamaz.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Kategoriler
       SET KategoriAdi   = @KategoriAdi,
           UstKategoriID = @UstKategoriID,
           Aciklama      = @Aciklama
     WHERE KategoriID = @KategoriID;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kategoriler_Sil
    @KategoriID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE KategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Kategori bulunamadi. KategoriID: %d', 16, 1, @KategoriID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Kategoriler WHERE UstKategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Alt kategorileri olan bir kategori silinemez.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE KategoriID = @KategoriID)
    BEGIN
        RAISERROR(N'Bu kategoriye bagli ilanlar var (soft delete edilmis olanlar da dahil). Silme iptal edildi.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Kategoriler WHERE KategoriID = @KategoriID;
END
GO

/*==============================================================================
  2) KULLANICILAR
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Kullanicilar_Ekle
    @Ad         NVARCHAR(50),
    @Soyad      NVARCHAR(50),
    @Eposta     NVARCHAR(256),
    @Telefon    NVARCHAR(20)   = NULL,
    @SifreHash  NVARCHAR(256),
    @Sehir      NVARCHAR(80)   = NULL,
    @YeniID     INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE Eposta = @Eposta)
    BEGIN
        RAISERROR(N'Bu e-posta zaten kayitli: %s', 16, 1, @Eposta);
        RETURN;
    END

    INSERT INTO dbo.Kullanicilar (Ad, Soyad, Eposta, Telefon, SifreHash, Sehir)
    VALUES (@Ad, @Soyad, @Eposta, @Telefon, @SifreHash, @Sehir);

    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kullanicilar_Listele
    @KullaniciID INT           = NULL,
    @Eposta      NVARCHAR(256) = NULL,
    @Sehir       NVARCHAR(80)  = NULL,
    @AdSoyad     NVARCHAR(100) = NULL,
    @SadeceAktif BIT           = 1
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  KullaniciID, Ad, Soyad, Ad + N' ' + Soyad AS AdSoyad,
            Eposta, Telefon, Sehir, KayitTarihi, Silindi
    FROM dbo.Kullanicilar
    WHERE (@KullaniciID IS NULL OR KullaniciID = @KullaniciID)
      AND (@Eposta      IS NULL OR Eposta      = @Eposta)
      AND (@Sehir       IS NULL OR Sehir       = @Sehir)
      AND (@AdSoyad     IS NULL OR Ad + N' ' + Soyad LIKE N'%' + @AdSoyad + N'%')
      AND (@SadeceAktif = 0    OR Silindi = 0)
    ORDER BY Ad, Soyad;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kullanicilar_Guncelle
    @KullaniciID INT,
    @Ad          NVARCHAR(50),
    @Soyad       NVARCHAR(50),
    @Eposta      NVARCHAR(256),
    @Telefon     NVARCHAR(20) = NULL,
    @SifreHash   NVARCHAR(256),
    @Sehir       NVARCHAR(80) = NULL,
    @Silindi     BIT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Kullanici bulunamadi. KullaniciID: %d', 16, 1, @KullaniciID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Kullanicilar
               WHERE Eposta = @Eposta AND KullaniciID <> @KullaniciID)
    BEGIN
        RAISERROR(N'Bu e-posta baska bir kullaniciya ait.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Kullanicilar
       SET Ad        = @Ad,
           Soyad     = @Soyad,
           Eposta    = @Eposta,
           Telefon   = @Telefon,
           SifreHash = @SifreHash,
           Sehir     = @Sehir,
           Silindi   = COALESCE(@Silindi, Silindi)
     WHERE KullaniciID = @KullaniciID;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Kullanicilar_Sil
    @KullaniciID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Kullanici bulunamadi. KullaniciID: %d', 16, 1, @KullaniciID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE KullaniciID = @KullaniciID)
       OR EXISTS (SELECT 1 FROM dbo.Teklifler WHERE KullaniciID = @KullaniciID)
       OR EXISTS (SELECT 1 FROM dbo.Siparisler WHERE AliciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Kullaniciya bagli ilan/teklif/siparis kaydi var. Silme iptal edildi.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Kullanicilar WHERE KullaniciID = @KullaniciID;
END
GO

/*==============================================================================
  3) ILANLAR
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Ekle
    @KullaniciID INT,
    @KategoriID  INT,
    @Baslik      NVARCHAR(200),
    @Aciklama    NVARCHAR(MAX) = NULL,
    @Fiyat       DECIMAL(18,2),
    @Durum       NVARCHAR(20)  = N'Yayinda',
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

    INSERT INTO dbo.Ilanlar (KullaniciID, KategoriID, Baslik, Aciklama, Fiyat, Durum)
    VALUES (@KullaniciID, @KategoriID, @Baslik, @Aciklama, @Fiyat, @Durum);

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
    @SadeceAktif  BIT           = 1
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  i.IlanID, i.Baslik, i.Fiyat, i.Durum, i.IlanTarihi, i.GuncellenmeTarihi,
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
    ORDER BY i.IlanTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Guncelle
    @IlanID     INT,
    @KategoriID INT,
    @Baslik     NVARCHAR(200),
    @Aciklama   NVARCHAR(MAX) = NULL,
    @Fiyat      DECIMAL(18,2),
    @Durum      NVARCHAR(20)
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
           Durum      = @Durum
     WHERE IlanID = @IlanID;

    -- GuncellenmeTarihi'ni TR_Ilanlar_AfterUpdate trigger'i otomatik yazar.
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Sil
    @IlanID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID = @IlanID AND Silindi = 0)
    BEGIN
        RAISERROR(N'Ilana bulunamadi veya zaten silinmis. IlanID: %d', 16, 1, @IlanID);
        RETURN;
    END

    -- Fiziksel DELETE degil: TR_Ilanlar_InsteadOfDelete soft delete uygular.
    DELETE FROM dbo.Ilanlar WHERE IlanID = @IlanID;
END
GO

/*==============================================================================
  4) TEKLIFLER
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Teklifler_Ekle
    @IlanID        INT,
    @KullaniciID   INT,
    @TeklifFiyati  DECIMAL(18,2),
    @TeklifNotu    NVARCHAR(500) = NULL,
    @YeniID        INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar
                   WHERE IlanID = @IlanID AND Silindi = 0 AND Durum IN (N'Yayinda', N'Teklifli'))
    BEGIN
        RAISERROR(N'Bu ilana teklif verilemez (kapali/satilmis veya silinmis). IlanID: %d', 16, 1, @IlanID);
        RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Teklif veren kullanici bulunamadi: %d', 16, 1, @KullaniciID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Teklifler
               WHERE IlanID = @IlanID AND KullaniciID = @KullaniciID)
    BEGIN
        RAISERROR(N'Bu kullanici bu ilana zaten teklif verdi.', 16, 1);
        RETURN;
    END
    IF @TeklifFiyati <= 0
    BEGIN
        RAISERROR(N'Teklif fiyati sifirdan buyuk olmalidir.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Teklifler (IlanID, KullaniciID, TeklifFiyati, TeklifNotu)
    VALUES (@IlanID, @KullaniciID, @TeklifFiyati, @TeklifNotu);

    SET @YeniID = SCOPE_IDENTITY();
    -- TR_Teklifler_AfterInsert ilan durumunu 'Teklifli' yapar.
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Teklifler_Listele
    @TeklifID    INT          = NULL,
    @IlanID      INT          = NULL,
    @KullaniciID INT          = NULL,
    @Durum       NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  t.TeklifID, t.IlanID, i.Baslik AS IlanBasligi,
            t.KullaniciID, u.Ad + N' ' + u.Soyad AS TeklifVeren,
            t.TeklifFiyati, i.Fiyat AS IlanFiyati,
            t.TeklifTarihi, t.Durum, t.TeklifNotu
    FROM dbo.Teklifler AS t
    JOIN dbo.Ilanlar AS i ON i.IlanID = t.IlanID
    JOIN dbo.Kullanicilar AS u ON u.KullaniciID = t.KullaniciID
    WHERE (@TeklifID    IS NULL OR t.TeklifID    = @TeklifID)
      AND (@IlanID      IS NULL OR t.IlanID      = @IlanID)
      AND (@KullaniciID IS NULL OR t.KullaniciID = @KullaniciID)
      AND (@Durum       IS NULL OR t.Durum       = @Durum)
    ORDER BY t.TeklifTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Teklifler_Guncelle
    @TeklifID      INT,
    @TeklifFiyati  DECIMAL(18,2) = NULL,
    @Durum         NVARCHAR(20)  = NULL,
    @TeklifNotu    NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Teklifler WHERE TeklifID = @TeklifID)
    BEGIN
        RAISERROR(N'Teklif bulunamadi. TeklifID: %d', 16, 1, @TeklifID);
        RETURN;
    END

    UPDATE dbo.Teklifler
       SET TeklifFiyati = COALESCE(@TeklifFiyati, TeklifFiyati),
           Durum        = COALESCE(@Durum, Durum),
           TeklifNotu   = CASE WHEN @TeklifNotu IS NULL THEN TeklifNotu ELSE @TeklifNotu END
     WHERE TeklifID = @TeklifID;

    -- Durum 'KabulEdildi' yapilirse TR_Teklifler_AfterUpdate otomatik siparis acar.
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Teklifler_Sil
    @TeklifID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Teklifler WHERE TeklifID = @TeklifID)
    BEGIN
        RAISERROR(N'Teklif bulunamadi. TeklifID: %d', 16, 1, @TeklifID);
        RETURN;
    END

    -- Siparis varsa FK ON DELETE SET NULL ile baglantisi kesilir, siparis yasamaya devam eder.
    DELETE FROM dbo.Teklifler WHERE TeklifID = @TeklifID;
END
GO

/*==============================================================================
  5) SIPARISLER
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_Ekle
    @IlanID         INT,
    @TeklifID       INT           = NULL,
    @AliciID        INT,
    @SiparisTutari  DECIMAL(18,2) = NULL,  -- NULL ise teklif/ilan fiyatindan turetilir
    @OdemeDurumu    NVARCHAR(20)  = N'Bekliyor',
    @SiparisDurumu  NVARCHAR(20)  = N'Hazirlaniyor',
    @KargoTakipNo   NVARCHAR(100) = NULL,
    @YeniID         INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID = @IlanID AND Silindi = 0)
    BEGIN
        RAISERROR(N'Siparis verilecek ilan bulunamadi veya silinmis: %d', 16, 1, @IlanID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE IlanID = @IlanID)
    BEGIN
        RAISERROR(N'Bu ilan icin zaten bir siparis var. IlanID: %d', 16, 1, @IlanID);
        RETURN;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID = @AliciID)
    BEGIN
        RAISERROR(N'Alici bulunamadi: %d', 16, 1, @AliciID);
        RETURN;
    END

    IF @SiparisTutari IS NULL
    BEGIN
        SELECT @SiparisTutari = COALESCE(
                   (SELECT TeklifFiyati FROM dbo.Teklifler WHERE TeklifID = @TeklifID),
                   (SELECT Fiyat FROM dbo.Ilanlar WHERE IlanID = @IlanID)
               );
    END

    INSERT INTO dbo.Siparisler
        (IlanID, TeklifID, AliciID, SiparisTutari, OdemeDurumu, SiparisDurumu, KargoTakipNo)
    VALUES
        (@IlanID, @TeklifID, @AliciID, @SiparisTutari, @OdemeDurumu, @SiparisDurumu, @KargoTakipNo);

    SET @YeniID = SCOPE_IDENTITY();
    -- TR_Siparisler_AfterInsert ilani 'Satildi' yapar, diger teklifleri reddeder.
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_Listele
    @SiparisID     INT          = NULL,
    @AliciID       INT          = NULL,
    @IlanID        INT          = NULL,
    @SiparisDurumu NVARCHAR(20) = NULL,
    @OdemeDurumu   NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  s.SiparisID, s.IlanID, i.Baslik AS IlanBasligi,
            s.AliciID, al.Ad + N' ' + al.Soyad AS AliciAdi,
            sa.KullaniciID AS SaticiID, sa.Ad + N' ' + sa.Soyad AS SaticiAdi,
            s.TeklifID, s.SiparisTarihi, s.SiparisTutari,
            s.OdemeDurumu, s.SiparisDurumu, s.KargoTakipNo
    FROM dbo.Siparisler AS s
    JOIN dbo.Ilanlar AS i ON i.IlanID = s.IlanID
    JOIN dbo.Kullanicilar AS al ON al.KullaniciID = s.AliciID
    JOIN dbo.Kullanicilar AS sa ON sa.KullaniciID = i.KullaniciID
    WHERE (@SiparisID     IS NULL OR s.SiparisID     = @SiparisID)
      AND (@AliciID       IS NULL OR s.AliciID       = @AliciID)
      AND (@IlanID        IS NULL OR s.IlanID        = @IlanID)
      AND (@SiparisDurumu IS NULL OR s.SiparisDurumu = @SiparisDurumu)
      AND (@OdemeDurumu   IS NULL OR s.OdemeDurumu   = @OdemeDurumu)
    ORDER BY s.SiparisTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_Guncelle
    @SiparisID     INT,
    @SiparisTutari DECIMAL(18,2) = NULL,
    @OdemeDurumu   NVARCHAR(20)  = NULL,
    @SiparisDurumu NVARCHAR(20)  = NULL,
    @KargoTakipNo  NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Siparisler WHERE SiparisID = @SiparisID)
    BEGIN
        RAISERROR(N'Siparis bulunamadi. SiparisID: %d', 16, 1, @SiparisID);
        RETURN;
    END

    UPDATE dbo.Siparisler
       SET SiparisTutari = COALESCE(@SiparisTutari, SiparisTutari),
           OdemeDurumu   = COALESCE(@OdemeDurumu, OdemeDurumu),
           SiparisDurumu = COALESCE(@SiparisDurumu, SiparisDurumu),
           KargoTakipNo  = CASE WHEN @KargoTakipNo IS NULL THEN KargoTakipNo ELSE @KargoTakipNo END
     WHERE SiparisID = @SiparisID;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_Sil
    @SiparisID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Siparisler WHERE SiparisID = @SiparisID)
    BEGIN
        RAISERROR(N'Siparis bulunamadi. SiparisID: %d', 16, 1, @SiparisID);
        RETURN;
    END

    -- Bagli degerlendirmeler ON DELETE CASCADE ile silinir.
    -- TR_Siparisler_AfterDelete ilani 'Yayinda' geri alir.
    DELETE FROM dbo.Siparisler WHERE SiparisID = @SiparisID;
END
GO

/*==============================================================================
  6) DEGERLENDIRMELER
==============================================================================*/
CREATE OR ALTER PROCEDURE dbo.usp_Degerlendirmeler_Ekle
    @SiparisID INT,
    @Puan      INT,
    @Yorum     NVARCHAR(1000) = NULL,
    @YeniID    INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Siparisler WHERE SiparisID = @SiparisID)
    BEGIN
        RAISERROR(N'Siparis bulunamadi. SiparisID: %d', 16, 1, @SiparisID);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Degerlendirmeler WHERE SiparisID = @SiparisID)
    BEGIN
        RAISERROR(N'Bu siparis icin zaten bir degerlendirme var.', 16, 1);
        RETURN;
    END
    IF @Puan < 1 OR @Puan > 5
    BEGIN
        RAISERROR(N'Puan 1 ile 5 arasinda olmalidir.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Degerlendirmeler (SiparisID, Puan, Yorum)
    VALUES (@SiparisID, @Puan, @Yorum);

    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Degerlendirmeler_Listele
    @DegerlendirmeID INT = NULL,
    @SiparisID       INT = NULL,
    @MinPuan         INT = NULL,
    @MaxPuan         INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  d.DegerlendirmeID, d.SiparisID, d.Puan, d.Yorum, d.DegerlendirmeTarihi,
            s.IlanID, i.Baslik AS IlanBasligi,
            s.AliciID, al.Ad + N' ' + al.Soyad AS Degerlendiren,
            sa.KullaniciID AS SaticiID, sa.Ad + N' ' + sa.Soyad AS Degerlendirilen
    FROM dbo.Degerlendirmeler AS d
    JOIN dbo.Siparisler AS s ON s.SiparisID = d.SiparisID
    JOIN dbo.Ilanlar AS i ON i.IlanID = s.IlanID
    JOIN dbo.Kullanicilar AS al ON al.KullaniciID = s.AliciID
    JOIN dbo.Kullanicilar AS sa ON sa.KullaniciID = i.KullaniciID
    WHERE (@DegerlendirmeID IS NULL OR d.DegerlendirmeID = @DegerlendirmeID)
      AND (@SiparisID       IS NULL OR d.SiparisID       = @SiparisID)
      AND (@MinPuan         IS NULL OR d.Puan           >= @MinPuan)
      AND (@MaxPuan         IS NULL OR d.Puan           <= @MaxPuan)
    ORDER BY d.DegerlendirmeTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Degerlendirmeler_Guncelle
    @DegerlendirmeID INT,
    @Puan            INT,
    @Yorum           NVARCHAR(1000) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Degerlendirmeler WHERE DegerlendirmeID = @DegerlendirmeID)
    BEGIN
        RAISERROR(N'Degerlendirme bulunamadi. DegerlendirmeID: %d', 16, 1, @DegerlendirmeID);
        RETURN;
    END
    IF @Puan < 1 OR @Puan > 5
    BEGIN
        RAISERROR(N'Puan 1 ile 5 arasinda olmalidir.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Degerlendirmeler
       SET Puan  = @Puan,
           Yorum = @Yorum
     WHERE DegerlendirmeID = @DegerlendirmeID;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Degerlendirmeler_Sil
    @DegerlendirmeID INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Degerlendirmeler WHERE DegerlendirmeID = @DegerlendirmeID)
    BEGIN
        RAISERROR(N'Degerlendirme bulunamadi. DegerlendirmeID: %d', 16, 1, @DegerlendirmeID);
        RETURN;
    END

    DELETE FROM dbo.Degerlendirmeler WHERE DegerlendirmeID = @DegerlendirmeID;
END
GO

/*------------------------------------------------------------------------------
  KONTROL: 24 procedure olmali
------------------------------------------------------------------------------*/
SELECT  p.name AS ProcedureAdi
FROM sys.procedures AS p
WHERE p.name LIKE N'usp\_%' ESCAPE N'\'
ORDER BY p.name;
GO

PRINT N'Aşama 2 tamam: 24 CRUD procedure oluşturuldu.';
GO
