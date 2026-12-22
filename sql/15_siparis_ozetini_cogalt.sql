USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

CREATE OR ALTER PROCEDURE dbo.usp_Siparisler_DemoTarihAyarla
    @SiparisID     INT,
    @SiparisTarihi DATETIME2(0),
    @OdemeDurumu   NVARCHAR(20),
    @SiparisDurumu NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Siparisler
       SET SiparisTarihi = @SiparisTarihi,
           OdemeDurumu   = @OdemeDurumu,
           SiparisDurumu = @SiparisDurumu
     WHERE SiparisID = @SiparisID;
END
GO

DECLARE @HedefEklenecek INT = 180;
DECLARE @Eklenen INT = 0;

IF OBJECT_ID('tempdb..#Aday') IS NOT NULL DROP TABLE #Aday;
SELECT TOP (@HedefEklenecek)
       i.IlanID, i.KullaniciID AS SaticiID, i.Fiyat
INTO #Aday
FROM dbo.Ilanlar i
WHERE i.Silindi = 0
  AND i.Durum IN (N'Yayinda', N'Teklifli')
  AND NOT EXISTS (SELECT 1 FROM dbo.Siparisler s WHERE s.IlanID = i.IlanID)
ORDER BY i.FirsatMi DESC, i.Fiyat DESC, i.IlanID;

DECLARE @IlanID INT, @SaticiID INT, @Fiyat DECIMAL(18,2);
DECLARE @AliciID INT, @YeniSiparisID INT, @Tarih DATETIME2(0);
DECLARE @AyOffset INT, @Gun INT, @Odeme NVARCHAR(20), @Durum NVARCHAR(20);

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT IlanID, SaticiID, Fiyat FROM #Aday ORDER BY IlanID;

OPEN cur;
FETCH NEXT FROM cur INTO @IlanID, @SaticiID, @Fiyat;
WHILE @@FETCH_STATUS = 0 AND @Eklenen < @HedefEklenecek
BEGIN

    SELECT TOP 1 @AliciID = KullaniciID
    FROM dbo.Kullanicilar
    WHERE Silindi = 0 AND KullaniciID <> @SaticiID
    ORDER BY NEWID();

    IF @AliciID IS NULL
    BEGIN
        FETCH NEXT FROM cur INTO @IlanID, @SaticiID, @Fiyat;
        CONTINUE;
    END

    BEGIN TRY
        SET @YeniSiparisID = NULL;
        EXEC dbo.usp_Siparisler_Ekle
            @IlanID        = @IlanID,
            @TeklifID      = NULL,
            @AliciID       = @AliciID,
            @SiparisTutari = @Fiyat,
            @OdemeDurumu   = N'Odendi',
            @SiparisDurumu = N'TeslimEdildi',
            @KargoTakipNo  = NULL,
            @YeniID        = @YeniSiparisID OUTPUT;

        IF @YeniSiparisID IS NOT NULL
        BEGIN

            SET @AyOffset = @Eklenen % 12;
            SET @Gun = 1 + (@Eklenen % 27);
            SET @Tarih = DATEADD(DAY, -(@Gun - 1), DATEADD(MONTH, -@AyOffset, SYSDATETIME()));

            IF (@Eklenen % 9) = 0
            BEGIN SET @Odeme = N'Odendi'; SET @Durum = N'Kargoda'; END
            ELSE IF (@Eklenen % 17) = 0
            BEGIN SET @Odeme = N'Bekliyor'; SET @Durum = N'Hazirlaniyor'; END
            ELSE
            BEGIN SET @Odeme = N'Odendi'; SET @Durum = N'TeslimEdildi'; END

            EXEC dbo.usp_Siparisler_DemoTarihAyarla
                @SiparisID     = @YeniSiparisID,
                @SiparisTarihi = @Tarih,
                @OdemeDurumu   = @Odeme,
                @SiparisDurumu = @Durum;

            SET @Eklenen = @Eklenen + 1;
        END
    END TRY
    BEGIN CATCH

    END CATCH;

    FETCH NEXT FROM cur INTO @IlanID, @SaticiID, @Fiyat;
END
CLOSE cur; DEALLOCATE cur;
DROP TABLE #Aday;

PRINT N'Eklenen siparis sayisi: ' + CAST(@Eklenen AS NVARCHAR(20));
GO

SELECT COUNT(*) AS ToplamSiparis FROM dbo.Siparisler;
SELECT TOP 12 Yil, Ay, SiparisSayisi, Ciro
FROM dbo.vw_AylikSatisOzeti
ORDER BY Yil DESC, Ay DESC;
GO

PRINT N'15_siparis_ozetini_cogalt.sql tamamlandi.';
GO

