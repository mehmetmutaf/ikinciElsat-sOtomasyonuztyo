USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

DECLARE @IlanID INT, @KategoriID INT, @Baslik NVARCHAR(200), @Aciklama NVARCHAR(MAX), @Fiyat DECIMAL(18,2), @Durum NVARCHAR(20), @FirsatMi BIT;
DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT IlanID, KategoriID, Baslik, Aciklama, Fiyat, Durum, FirsatMi
    FROM dbo.Ilanlar
    WHERE Baslik LIKE N'%airfryer%' OR Baslik LIKE N'%air fryer%' OR Baslik LIKE N'%fritöz%' OR Baslik LIKE N'%fritoz%';
OPEN cur;
FETCH NEXT FROM cur INTO @IlanID, @KategoriID, @Baslik, @Aciklama, @Fiyat, @Durum, @FirsatMi;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC dbo.usp_Ilanlar_Guncelle
        @IlanID = @IlanID,
        @KategoriID = @KategoriID,
        @Baslik = @Baslik,
        @Aciklama = @Aciklama,
        @Fiyat = @Fiyat,
        @Durum = @Durum,
        @FirsatMi = @FirsatMi,
        @GorselYolu = N'Assets/airfryer.jpg';
    FETCH NEXT FROM cur INTO @IlanID, @KategoriID, @Baslik, @Aciklama, @Fiyat, @Durum, @FirsatMi;
END
CLOSE cur;
DEALLOCATE cur;
GO

PRINT N'20_airfryer_gorseli.sql tamamlandi.';
GO
