/*
================================================================================
  DOSYA   : 08_ornek_alim_satislari_cogalt.sql
  AMAC    : Ornek alim-satim kayitlarini cogaltir.
            Her calistirmada YENI bir parti eklenir (mevcut veri silinmez):
              + 15 kullanici
              + 30 ilan (kisi basina 2)
              + 60 teklif (ilan basina 2)
              + 20 siparis (teklif kabul trigger'i ile)  [3 ilanda 2 teklif bekler]
              + 15 degerlendirme
            Butun ekleme/guncellemeler SADECE stored procedure ile yapilir.
            Siparis tarihi, aylik ciro raporunun cesitli olmasi icin demo
            amacli bir procedure ile dagitilir.
  NOT     : 01-07 scriptleri calistirilmis olmalidir.
            Tekrar calistirma guvenlidir; yeni demo numarasi otomatik bulunur.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* Sadece demo verisi icin kullanilan tarih procedure'si (uygulama kullanmaz). */
CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_DemoTarihAyarla
    @SiparisID     INT,
    @SiparisTarihi DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Siparisler WHERE SiparisID = @SiparisID)
    BEGIN
        RAISERROR(N'Siparis bulunamadi. SiparisID: %d', 16, 1, @SiparisID);
        RETURN;
    END
    UPDATE dbo.Siparisler SET SiparisTarihi = @SiparisTarihi WHERE SiparisID = @SiparisID;
END
GO

SET NOCOUNT ON;
GO

DECLARE @TabloKullanicilar TABLE
(
    Sira        INT IDENTITY(1,1),
    KullaniciID INT
);
DECLARE @TabloIlanlar TABLE
(
    Sira       INT IDENTITY(1,1),
    IlanID     INT,
    SaticiSira INT,
    Fiyat      DECIMAL(18,2)
);
DECLARE @TabloSiparisler TABLE
(
    SiparisID     INT,
    IlanID        INT,
    IlanBasligi   NVARCHAR(200),
    AliciID       INT,
    AliciAdi      NVARCHAR(200),
    SaticiID      INT,
    SaticiAdi     NVARCHAR(200),
    TeklifID      INT,
    SiparisTarihi DATETIME2(0),
    SiparisTutari DECIMAL(18,2),
    OdemeDurumu   NVARCHAR(20),
    SiparisDurumu NVARCHAR(20),
    KargoTakipNo  NVARCHAR(100)
);
DECLARE @TabloKategoriler TABLE
(
    KategoriID     INT,
    KategoriAdi    NVARCHAR(100),
    UstKategoriID  INT,
    UstKategoriAdi NVARCHAR(100),
    Aciklama       NVARCHAR(500),
    OlusturmaTarihi DATETIME2(0)
);

/* Kategori kimlikleri de procedure'den okunur. */
INSERT INTO @TabloKategoriler EXEC dbo.usp_Kategoriler_Listele;

DECLARE @KatTelefon INT, @KatBilgisayar INT, @KatKitap INT,
        @KatModa INT, @KatEv INT, @KatElektronik INT;
SELECT @KatTelefon    = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Telefon';
SELECT @KatBilgisayar = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Bilgisayar';
SELECT @KatKitap      = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Kitap';
SELECT @KatModa       = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Moda';
SELECT @KatEv         = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Ev ve Yasam';
SELECT @KatElektronik = KategoriID FROM @TabloKategoriler WHERE KategoriAdi = N'Elektronik';

IF @KatTelefon IS NULL OR @KatBilgisayar IS NULL OR @KatKitap IS NULL
   OR @KatModa IS NULL OR @KatEv IS NULL OR @KatElektronik IS NULL
BEGIN
    RAISERROR(N'06_sample_data_and_tests.sql once calistirilmali (kategoriler eksik).', 16, 1);
    RETURN;
END

/* Yeni partinin baslangic numarasi: mevcut demo epostalarina gore otomatik. */
DECLARE @Baslangic INT;
SELECT @Baslangic = ISNULL(MAX(CAST(SUBSTRING(Eposta, 5, CHARINDEX(N'@', Eposta) - 5) AS INT)), 0) + 1
FROM dbo.Kullanicilar
WHERE Eposta LIKE N'demo[0-9]%@ornek.com';

DECLARE @N INT = 15;
DECLARE @Son INT = @Baslangic + @N - 1;

DECLARE @i INT = 1, @No INT, @YeniKullanici INT, @YeniIlan INT;
DECLARE @Ad NVARCHAR(50), @Soyad NVARCHAR(50), @Eposta NVARCHAR(256),
        @Sehir NVARCHAR(80), @TelefonNo NVARCHAR(20);
DECLARE @Tur INT, @Tur2 INT, @KategoriID INT, @KategoriID2 INT,
        @Baslik NVARCHAR(200), @Baslik2 NVARCHAR(200),
        @Fiyat DECIMAL(18,2), @Fiyat2 DECIMAL(18,2);

/*------------------------------------------------------------------------------
   1) 15 yeni kullanici + 30 yeni ilan (hepsi procedure ile)
------------------------------------------------------------------------------*/
WHILE @i <= @N
BEGIN
    SET @No = @Baslangic + @i - 1;

    SET @Ad     = CASE @i % 6 WHEN 0 THEN N'Ayse'   WHEN 1 THEN N'Mustafa' WHEN 2 THEN N'Fatma'
                              WHEN 3 THEN N'Emre'   WHEN 4 THEN N'Deniz'   ELSE N'Selin' END;
    SET @Soyad  = CASE @i % 5 WHEN 0 THEN N'Yildiz' WHEN 1 THEN N'Arslan' WHEN 2 THEN N'Koc'
                             WHEN 3 THEN N'Ozdemir' ELSE N'Aydin' END;
    SET @Eposta = N'demo' + CAST(@No AS NVARCHAR(10)) + N'@ornek.com';
    SET @TelefonNo = N'0533-' + RIGHT(N'0000000' + CAST(@No AS NVARCHAR(10)), 7);
    SET @Sehir  = CASE @i % 6 WHEN 0 THEN N'İstanbul' WHEN 1 THEN N'Ankara' WHEN 2 THEN N'İzmir'
                             WHEN 3 THEN N'Bursa'   WHEN 4 THEN N'Antalya' ELSE N'Adana' END;

    EXEC dbo.usp_Kullanicilar_Ekle
         @Ad = @Ad, @Soyad = @Soyad, @Eposta = @Eposta, @Telefon = @TelefonNo,
         @SifreHash = N'demo-hash', @Sehir = @Sehir, @YeniID = @YeniKullanici OUTPUT;

    INSERT INTO @TabloKullanicilar (KullaniciID) VALUES (@YeniKullanici);

    /* Birinci ilan */
    SET @Tur = (@i % 6) + 1;
    SET @KategoriID = CASE @Tur
        WHEN 1 THEN @KatTelefon WHEN 2 THEN @KatBilgisayar WHEN 3 THEN @KatKitap
        WHEN 4 THEN @KatModa    WHEN 5 THEN @KatEv         ELSE @KatElektronik END;
    SET @Baslik = CASE @Tur
        WHEN 1 THEN N'Telefon' WHEN 2 THEN N'Dizustu Bilgisayar' WHEN 3 THEN N'Kitap Seti'
        WHEN 4 THEN N'Giyim'   WHEN 5 THEN N'Ev Esyasi'         ELSE N'Elektronik' END
        + N' #' + CAST(@No AS NVARCHAR(10));
    SET @Fiyat = CASE @Tur
        WHEN 1 THEN 12000 WHEN 2 THEN 22000 WHEN 3 THEN 400
        WHEN 4 THEN 950   WHEN 5 THEN 1800  ELSE 2600 END + (@No % 5) * 250;

    EXEC dbo.usp_Ilanlar_Ekle
         @KullaniciID = @YeniKullanici, @KategoriID = @KategoriID,
         @Baslik = @Baslik, @Aciklama = N'Demo ilan - temiz ve calisiyor.',
         @Fiyat = @Fiyat, @Durum = N'Yayinda', @YeniID = @YeniIlan OUTPUT;
    INSERT INTO @TabloIlanlar (IlanID, SaticiSira, Fiyat) VALUES (@YeniIlan, @i, @Fiyat);

    /* Ikinci ilan */
    SET @Tur2 = ((@i + 3) % 6) + 1;
    SET @KategoriID2 = CASE @Tur2
        WHEN 1 THEN @KatTelefon WHEN 2 THEN @KatBilgisayar WHEN 3 THEN @KatKitap
        WHEN 4 THEN @KatModa    WHEN 5 THEN @KatEv         ELSE @KatElektronik END;
    SET @Baslik2 = CASE @Tur2
        WHEN 1 THEN N'Telefon' WHEN 2 THEN N'Dizustu Bilgisayar' WHEN 3 THEN N'Kitap Seti'
        WHEN 4 THEN N'Giyim'   WHEN 5 THEN N'Ev Esyasi'         ELSE N'Elektronik' END
        + N' #' + CAST(@No AS NVARCHAR(10)) + N'-B';
    SET @Fiyat2 = CASE @Tur2
        WHEN 1 THEN 10000 WHEN 2 THEN 18000 WHEN 3 THEN 350
        WHEN 4 THEN 750   WHEN 5 THEN 1300  ELSE 2100 END + (@No % 4) * 200;

    EXEC dbo.usp_Ilanlar_Ekle
         @KullaniciID = @YeniKullanici, @KategoriID = @KategoriID2,
         @Baslik = @Baslik2, @Aciklama = N'Demo ilan - ikinci urun.',
         @Fiyat = @Fiyat2, @Durum = N'Yayinda', @YeniID = @YeniIlan OUTPUT;
    INSERT INTO @TabloIlanlar (IlanID, SaticiSira, Fiyat) VALUES (@YeniIlan, @i, @Fiyat2);

    SET @i = @i + 1;
END

/*------------------------------------------------------------------------------
   2) Teklifler ve teklif kabul -> siparis trigger zinciri
------------------------------------------------------------------------------*/
DECLARE @j INT = 1, @JMax INT, @IlanID INT, @SaticiSira INT, @FiyatBirim DECIMAL(18,2);
DECLARE @Al1 INT, @Al2 INT, @Alici1 INT, @Alici2 INT,
        @Teklif1 INT, @Teklif2 INT, @SiparisID INT,
        @TeklifFiyati1 DECIMAL(18,2), @TeklifFiyati2 DECIMAL(18,2),
        @SiparisDurumu NVARCHAR(20), @Kargo NVARCHAR(100),
        @Tarih DATETIME2(0), @Puan INT, @DegerlendirmeID INT;

SELECT @JMax = COUNT(*) FROM @TabloIlanlar;

WHILE @j <= @JMax
BEGIN
    SELECT @IlanID = IlanID, @SaticiSira = SaticiSira, @FiyatBirim = Fiyat
    FROM @TabloIlanlar WHERE Sira = @j;

    /* Satici disindaki iki alici; UQ (IlanID, KullaniciID) ihlal edilmez. */
    SET @Al1 = ((@SaticiSira + 2) % @N) + 1;
    SET @Al2 = ((@SaticiSira + 7) % @N) + 1;
    SELECT @Alici1 = KullaniciID FROM @TabloKullanicilar WHERE Sira = @Al1;
    SELECT @Alici2 = KullaniciID FROM @TabloKullanicilar WHERE Sira = @Al2;

    -- EXEC icinde ifade kullanilamadiginden fiyatlar once degiskene alinir.
    SET @TeklifFiyati1 = ROUND(@FiyatBirim * 0.93, 2);
    SET @TeklifFiyati2 = ROUND(@FiyatBirim * 0.88, 2);

    EXEC dbo.usp_Teklifler_Ekle @IlanID = @IlanID, @KullaniciID = @Alici1,
         @TeklifFiyati = @TeklifFiyati1, @TeklifNotu = N'Demo ilk teklif',
         @YeniID = @Teklif1 OUTPUT;
    EXEC dbo.usp_Teklifler_Ekle @IlanID = @IlanID, @KullaniciID = @Alici2,
         @TeklifFiyati = @TeklifFiyati2, @TeklifNotu = N'Demo ikinci teklif',
         @YeniID = @Teklif2 OUTPUT;

    /* Her 3 ilandan 2'sinde teklif kabul edilir -> TR_Teklifler_AfterUpdate siparis acar.
       3'te 1'iTeklifli kalir; boylece aktif ilan/report verisi de artar. */
    IF @j % 3 <> 0
    BEGIN
        EXEC dbo.usp_Teklifler_Guncelle @TeklifID = @Teklif1, @Durum = N'KabulEdildi';

        SET @SiparisID = NULL;
        DELETE FROM @TabloSiparisler;
        INSERT INTO @TabloSiparisler EXEC dbo.usp_Siparisler_Listele @IlanID = @IlanID;
        SELECT TOP 1 @SiparisID = SiparisID FROM @TabloSiparisler ORDER BY SiparisID DESC;

        IF @SiparisID IS NOT NULL
        BEGIN
            SET @SiparisDurumu = CASE @j % 3
                WHEN 0 THEN N'Hazirlaniyor' WHEN 1 THEN N'Kargoda' ELSE N'TeslimEdildi' END;
            SET @Kargo = N'DMO-' + CAST(YEAR(SYSDATETIME()) AS NVARCHAR(4)) + N'-'
                       + RIGHT(N'000000' + CAST(@SiparisID AS NVARCHAR(10)), 6);

            EXEC dbo.usp_Siparisler_Guncelle
                 @SiparisID = @SiparisID, @OdemeDurumu = N'Odendi',
                 @SiparisDurumu = @SiparisDurumu, @KargoTakipNo = @Kargo;

            /* Aylik ciro raporunda birden cok ay gorunsun. */
            SET @Tarih = DATEADD(MONTH, -(@j % 6), SYSDATETIME());
            EXEC dbo.usp_Siparisler_DemoTarihAyarla
                 @SiparisID = @SiparisID, @SiparisTarihi = @Tarih;

            IF @j % 4 <> 0
            BEGIN
                SET @Puan = 3 + (@j % 3);
                EXEC dbo.usp_Degerlendirmeler_Ekle
                     @SiparisID = @SiparisID, @Puan = @Puan,
                     @Yorum = N'Demo alim-satim: urun beklendiği gibiydi.',
                     @YeniID = @DegerlendirmeID OUTPUT;
            END
        END
    END

    SET @j = @j + 1;
END

PRINT N'Yeni demo partisi eklendi: baslangic no=' + CAST(@Baslangic AS NVARCHAR(10))
      + N', bitis no=' + CAST(@Son AS NVARCHAR(10)) + N'.';
GO

/*------------------------------------------------------------------------------
   3) OZET VE RAPOR KONTROL
------------------------------------------------------------------------------*/
SELECT 'Kategori' AS Tur, COUNT(*) AS Adet FROM dbo.Kategoriler
UNION ALL SELECT 'Kullanici', COUNT(*) FROM dbo.Kullanicilar
UNION ALL SELECT 'Ilan', COUNT(*) FROM dbo.Ilanlar
UNION ALL SELECT 'Teklif', COUNT(*) FROM dbo.Teklifler
UNION ALL SELECT 'Siparis', COUNT(*) FROM dbo.Siparisler
UNION ALL SELECT 'Degerlendirme', COUNT(*) FROM dbo.Degerlendirmeler;

SELECT Durum, Silindi, COUNT(*) AS IlanSayisi
FROM dbo.Ilanlar GROUP BY Durum, Silindi ORDER BY Durum;

SELECT OdemeDurumu, SiparisDurumu, COUNT(*) AS SiparisSayisi
FROM dbo.Siparisler GROUP BY OdemeDurumu, SiparisDurumu ORDER BY OdemeDurumu;

SELECT 'vw_AylikSatisOzeti' AS Kaynak, v.* FROM dbo.vw_AylikSatisOzeti AS v;
SELECT 'vw_EnCokUrunSatinAlanMusteriler' AS Kaynak, v.* FROM dbo.vw_EnCokUrunSatinAlanMusteriler AS v;
SELECT 'vw_EnCokIlanVerenSaticilar' AS Kaynak, v.* FROM dbo.vw_EnCokIlanVerenSaticilar AS v;
SELECT 'vw_SaticiDegerlendirmeOzeti' AS Kaynak, v.* FROM dbo.vw_SaticiDegerlendirmeOzeti AS v;
GO

PRINT N'08_ornek_alim_satislari_cogalt.sql tamamlandi.';
GO
