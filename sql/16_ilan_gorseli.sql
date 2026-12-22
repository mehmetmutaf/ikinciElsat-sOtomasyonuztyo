USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

IF COL_LENGTH('dbo.Ilanlar', 'GorselYolu') IS NULL
BEGIN
    ALTER TABLE dbo.Ilanlar ADD GorselYolu NVARCHAR(260) NULL;
END
GO

UPDATE dbo.Ilanlar
SET GorselYolu = CASE
    WHEN Baslik LIKE N'%kulaklık%' OR Baslik LIKE N'%kulaklik%' OR Baslik LIKE N'%WH-1000%' THEN N'Assets/headphones.jpg'
    WHEN Baslik LIKE N'%saat%' OR Baslik LIKE N'%bileklik%' OR Baslik LIKE N'%Mi Band%' THEN N'Assets/watch.jpg'
    WHEN Baslik LIKE N'%hoparlör%' OR Baslik LIKE N'%hoparlor%' OR Baslik LIKE N'%JBL%' THEN N'Assets/speaker.jpg'
    WHEN Baslik LIKE N'%buzdol%' OR Baslik LIKE N'%çamaş%' OR Baslik LIKE N'%camas%' OR Baslik LIKE N'%bulaş%' OR Baslik LIKE N'%bulas%' OR Baslik LIKE N'%kurutma%' OR Baslik LIKE N'%dondurucu%' OR Baslik LIKE N'%klima%' OR Baslik LIKE N'%fırın%' OR Baslik LIKE N'%firin%' OR Baslik LIKE N'%ankastre%' THEN N'Assets/appliance.jpg'
    WHEN Baslik LIKE N'%süpürge%' OR Baslik LIKE N'%supurge%' OR Baslik LIKE N'%dyson%' THEN N'Assets/supurge.jpg'
    WHEN Baslik LIKE N'%airfryer%' OR Baslik LIKE N'%air fryer%' OR Baslik LIKE N'%fritöz%' OR Baslik LIKE N'%fritoz%' THEN N'Assets/airfryer.jpg'
    WHEN Baslik LIKE N'%tost%' OR Baslik LIKE N'%kahve%' THEN N'Assets/smallappliance.jpg'
    WHEN Baslik LIKE N'%televizyon%' OR Baslik LIKE N'% TV%' OR Baslik LIKE N'TV %' OR Baslik LIKE N'%OLED%' THEN N'Assets/tv.jpg'
    WHEN Baslik LIKE N'%iPhone%' OR Baslik LIKE N'%Galaxy%' OR Baslik LIKE N'%Redmi%' OR Baslik LIKE N'%telefon%' THEN N'Assets/phone.jpg'
    WHEN Baslik LIKE N'%MacBook%' OR Baslik LIKE N'%laptop%' OR Baslik LIKE N'%Lenovo%' OR Baslik LIKE N'%Acer%' OR Baslik LIKE N'%ASUS%' OR Baslik LIKE N'%HP %' THEN N'Assets/laptop.jpg'
    WHEN Baslik LIKE N'%çalışma mas%' OR Baslik LIKE N'%calisma mas%' OR (Baslik LIKE N'%masa%' AND Baslik LIKE N'%sandalye%') THEN N'Assets/calisma-masasi.jpg'
    WHEN Baslik LIKE N'%yemek mas%' THEN N'Assets/yemek-masasi.jpg'
    WHEN Baslik LIKE N'%kitaplık%' OR Baslik LIKE N'%kitaplik%' OR Baslik LIKE N'%masa%' OR Baslik LIKE N'%sandalye%' OR Baslik LIKE N'%dolap%' OR Baslik LIKE N'%koltuk%' OR Baslik LIKE N'%baza%' OR Baslik LIKE N'%sehpa%' THEN N'Assets/furniture.jpg'
    WHEN Baslik LIKE N'%kitap%' OR Baslik LIKE N'%Roman%' OR Baslik LIKE N'%TYT%' OR Baslik LIKE N'%KPSS%' OR Baslik LIKE N'%Set%' THEN N'Assets/book.jpg'
    WHEN Baslik LIKE N'%ayakkab%' OR Baslik LIKE N'%sneaker%' OR Baslik LIKE N'%Nike%' OR Baslik LIKE N'%Adidas%' THEN N'Assets/shoes.jpg'
    WHEN Baslik LIKE N'%mont%' OR Baslik LIKE N'%sweat%' OR Baslik LIKE N'%gömlek%' OR Baslik LIKE N'%gomlek%' OR Baslik LIKE N'%pantolon%' OR Baslik LIKE N'%ceket%' THEN N'Assets/clothing.jpg'
    WHEN Baslik LIKE N'%bisiklet%' OR Baslik LIKE N'%paten%' OR Baslik LIKE N'%koşu%' OR Baslik LIKE N'%kosu%' THEN N'Assets/bike.jpg'
    ELSE N'Assets/furniture.jpg'
END
WHERE GorselYolu IS NULL OR LTRIM(RTRIM(GorselYolu)) = N'';
GO

;WITH x AS (
    SELECT IlanID, Baslik, GorselYolu,
           ROW_NUMBER() OVER (PARTITION BY GorselYolu ORDER BY IlanID) AS rn
    FROM dbo.Ilanlar
)
UPDATE x SET GorselYolu = CASE
    WHEN GorselYolu = N'Assets/shoes.jpg' AND rn % 3 = 2 THEN N'Assets/shoes2.jpg'
    WHEN GorselYolu = N'Assets/shoes.jpg' AND rn % 3 = 0 THEN N'Assets/shoes3.jpg'
    WHEN GorselYolu = N'Assets/furniture.jpg' AND rn % 3 = 2 THEN N'Assets/furniture2.jpg'
    WHEN GorselYolu = N'Assets/furniture.jpg' AND rn % 3 = 0 THEN N'Assets/furniture3.jpg'
    WHEN GorselYolu = N'Assets/phone.jpg' AND rn % 2 = 0 THEN N'Assets/phone2.jpg'
    WHEN GorselYolu = N'Assets/laptop.jpg' AND rn % 2 = 0 THEN N'Assets/laptop2.jpg'
    WHEN GorselYolu = N'Assets/appliance.jpg' AND rn % 2 = 0 THEN N'Assets/appliance2.jpg'
    WHEN GorselYolu = N'Assets/smallappliance.jpg' AND rn % 2 = 0 THEN N'Assets/smallappliance2.jpg'
    WHEN GorselYolu = N'Assets/tv.jpg' AND rn % 2 = 0 THEN N'Assets/tv2.jpg'
    WHEN GorselYolu = N'Assets/book.jpg' AND rn % 2 = 0 THEN N'Assets/book2.jpg'
    WHEN GorselYolu = N'Assets/clothing.jpg' AND rn % 2 = 0 THEN N'Assets/clothing2.jpg'
    WHEN GorselYolu = N'Assets/bike.jpg' AND rn % 2 = 0 THEN N'Assets/bike2.jpg'
    ELSE GorselYolu END;
GO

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
        i.Silindi,
        i.GorselYolu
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
           KategoriID, KategoriAdi, SaticiID, SaticiAdi, SaticiSehri, Silindi, GorselYolu
    FROM dbo.vw_IlanDetaylari
    WHERE (@Baslik IS NULL OR Baslik LIKE N'%' + @Baslik + N'%')
      AND (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY IlanTarihi DESC;
END
GO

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
        (SELECT COUNT(*) FROM dbo.Teklifler AS t WHERE t.IlanID = i.IlanID AND t.Durum = N'Bekliyor') AS BekleyenTeklifSayisi,
        i.GorselYolu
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
           YayindaGunSayisi, KategoriAdi, SaticiID, SaticiAdi, SaticiSehri, BekleyenTeklifSayisi, GorselYolu
    FROM dbo.vw_FirsatUrunleri
    WHERE (@Baslik    IS NULL OR Baslik    LIKE N'%' + @Baslik + N'%')
      AND (@SaticiAdi IS NULL OR SaticiAdi LIKE N'%' + @SaticiAdi + N'%')
    ORDER BY Fiyat ASC, IlanTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Ekle
    @KullaniciID INT,
    @KategoriID  INT,
    @Baslik      NVARCHAR(200),
    @Aciklama    NVARCHAR(MAX) = NULL,
    @Fiyat       DECIMAL(18,2),
    @Durum       NVARCHAR(20)  = N'Yayinda',
    @FirsatMi    BIT           = 0,
    @GorselYolu  NVARCHAR(260) = NULL,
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

    INSERT INTO dbo.Ilanlar (KullaniciID, KategoriID, Baslik, Aciklama, Fiyat, Durum, FirsatMi, GorselYolu)
    VALUES (@KullaniciID, @KategoriID, @Baslik, @Aciklama, @Fiyat, @Durum, ISNULL(@FirsatMi, 0), NULLIF(LTRIM(RTRIM(@GorselYolu)), N''));

    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_Guncelle
    @IlanID     INT,
    @KategoriID INT,
    @Baslik     NVARCHAR(200),
    @Aciklama   NVARCHAR(MAX) = NULL,
    @Fiyat      DECIMAL(18,2),
    @Durum      NVARCHAR(20),
    @FirsatMi   BIT           = NULL,
    @GorselYolu NVARCHAR(260) = NULL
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
           FirsatMi   = COALESCE(@FirsatMi, FirsatMi),
           GorselYolu = CASE WHEN @GorselYolu IS NULL THEN GorselYolu ELSE NULLIF(LTRIM(RTRIM(@GorselYolu)), N'') END
     WHERE IlanID = @IlanID;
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
            i.Silindi, i.GorselYolu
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

CREATE OR ALTER PROCEDURE dbo.usp_Ilanlar_VitrinListele
    @KategoriID INT           = NULL,
    @Sehir      NVARCHAR(50)  = NULL,
    @Baslik     NVARCHAR(200) = NULL,
    @SadeceAktif BIT          = 1
AS
BEGIN
    SET NOCOUNT ON;
    SELECT  i.IlanID,
            i.Baslik,
            i.Fiyat,
            i.Durum,
            i.FirsatMi,
            i.IlanTarihi,
            k.KategoriAdi,
            u.Ad + N' ' + u.Soyad AS SaticiAdi,
            u.Sehir AS Sehir,
            i.Aciklama,
            i.GorselYolu
    FROM dbo.Ilanlar AS i
    JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
    JOIN dbo.Kategoriler  AS k ON k.KategoriID  = i.KategoriID
    WHERE (@KategoriID IS NULL OR i.KategoriID = @KategoriID)
      AND (@Sehir      IS NULL OR u.Sehir LIKE N'%' + @Sehir + N'%')
      AND (@Baslik     IS NULL
           OR i.Baslik LIKE N'%' + @Baslik + N'%'
           OR i.Aciklama LIKE N'%' + @Baslik + N'%'
           OR k.KategoriAdi LIKE N'%' + @Baslik + N'%'
           OR (u.Ad + N' ' + u.Soyad) LIKE N'%' + @Baslik + N'%'
           OR u.Sehir LIKE N'%' + @Baslik + N'%')
      AND (@SadeceAktif = 0    OR (i.Silindi = 0 AND i.Durum IN (N'Yayinda', N'Teklifli')))
    ORDER BY i.FirsatMi DESC, i.IlanTarihi DESC;
END
GO

PRINT N'16_ilan_gorseli.sql tamamlandi.';
GO

