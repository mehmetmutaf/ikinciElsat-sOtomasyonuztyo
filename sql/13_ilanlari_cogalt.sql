USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO
/*
  13_ilanlari_cogalt.sql
  Amaç: Mevcut (Silindi=0, Yayinda/Teklifli) ilanları kopyalayarak ilan sayısını artırmak.
  Not: Tekrar çalıştırılabilir (aynı kopya başlığı varsa atlar). SP ile ekler.
*/
DECLARE @Multiplier INT = 3; -- her ilan için 3 ek kopya => toplam ~4 kat

IF OBJECT_ID('tempdb..#src') IS NOT NULL DROP TABLE #src;
SELECT IlanID, KullaniciID, KategoriID, Baslik, Aciklama, Fiyat, Durum, FirsatMi
INTO #src
FROM dbo.Ilanlar
WHERE Silindi = 0 AND Durum IN (N'Yayinda', N'Teklifli');

DECLARE @IlanID INT, @KullaniciID INT, @KategoriID INT, @Baslik NVARCHAR(200), @Aciklama NVARCHAR(MAX),
        @Fiyat DECIMAL(18,2), @Durum NVARCHAR(20), @FirsatMi BIT;
DECLARE @k INT, @YeniID INT, @YeniSatici INT, @YeniBaslik NVARCHAR(200), @YeniAciklama NVARCHAR(MAX),
        @YeniFiyat DECIMAL(18,2), @YeniFirsat BIT;

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT IlanID, KullaniciID, KategoriID, Baslik, Aciklama, Fiyat, Durum, FirsatMi FROM #src;

OPEN cur;
FETCH NEXT FROM cur INTO @IlanID,@KullaniciID,@KategoriID,@Baslik,@Aciklama,@Fiyat,@Durum,@FirsatMi;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @k = 1;
    WHILE @k <= @Multiplier
    BEGIN
        SET @YeniBaslik = LEFT(@Baslik + N' - Ek ' + CAST(@k AS NVARCHAR(10)), 200);
        SET @YeniAciklama = ISNULL(@Aciklama, N'') + N' (Benzer ilan / farklı satıcı.)';
        SET @YeniFiyat = CASE WHEN @k = 1 THEN @Fiyat WHEN @k = 2 THEN ROUND(@Fiyat * 0.97, 0) ELSE ROUND(@Fiyat * 1.03, 0) END;
        SET @YeniFirsat = CASE WHEN @k = 2 THEN 1 ELSE ISNULL(@FirsatMi,0) END;

        IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik = @YeniBaslik AND KategoriID = @KategoriID)
        BEGIN
            SELECT TOP 1 @YeniSatici = KullaniciID FROM dbo.Kullanicilar WHERE Silindi = 0 ORDER BY NEWID();
            IF @YeniSatici IS NULL SET @YeniSatici = @KullaniciID;
            EXEC dbo.usp_Ilanlar_Ekle
                @KullaniciID = @YeniSatici,
                @KategoriID  = @KategoriID,
                @Baslik      = @YeniBaslik,
                @Aciklama    = @YeniAciklama,
                @Fiyat       = @YeniFiyat,
                @Durum       = @Durum,
                @FirsatMi    = @YeniFirsat,
                @YeniID      = @YeniID OUTPUT;
        END
        SET @k = @k + 1;
    END
    FETCH NEXT FROM cur INTO @IlanID,@KullaniciID,@KategoriID,@Baslik,@Aciklama,@Fiyat,@Durum,@FirsatMi;
END
CLOSE cur; DEALLOCATE cur;
DROP TABLE #src;

PRINT N'13_ilanlari_cogalt.sql tamamlandi.';
GO
