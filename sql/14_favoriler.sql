/*
================================================================================
  14_favoriler.sql
  Amaç: Kullanıcıların ilanları favorilemesi + fiyat düşünce bildirim üretmesi.
  - FavoriIlanlar tablosu
  - Favori ekle/listele/sil SP'leri
  - Bildirimler tablosu + listele/okundu SP'leri
  - TR_Ilanlar_AfterUpdate güncellemesi: fiyat düşüşünde favorileyenlere bildirim
  Tekrar çalıştırılabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* 1) FavoriIlanlar */
IF OBJECT_ID(N'dbo.FavoriIlanlar', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.FavoriIlanlar
    (
        FavoriID      INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_FavoriIlanlar PRIMARY KEY,
        KullaniciID   INT NOT NULL,
        IlanID        INT NOT NULL,
        FavoriTarihi  DATETIME2(0) NOT NULL CONSTRAINT DF_FavoriIlanlar_Tarih DEFAULT (SYSDATETIME()),
        CONSTRAINT FK_FavoriIlanlar_Kullanici FOREIGN KEY (KullaniciID) REFERENCES dbo.Kullanicilar(KullaniciID),
        CONSTRAINT FK_FavoriIlanlar_Ilan FOREIGN KEY (IlanID) REFERENCES dbo.Ilanlar(IlanID),
        CONSTRAINT UQ_FavoriIlanlar_KullaniciIlan UNIQUE (KullaniciID, IlanID)
    );
END
GO

/* 2) Bildirimler */
IF OBJECT_ID(N'dbo.Bildirimler', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Bildirimler
    (
        BildirimID    INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Bildirimler PRIMARY KEY,
        KullaniciID   INT NOT NULL,
        IlanID        INT NULL,
        Mesaj         NVARCHAR(400) NOT NULL,
        EskiFiyat     DECIMAL(18,2) NULL,
        YeniFiyat     DECIMAL(18,2) NULL,
        OlusturmaTarihi DATETIME2(0) NOT NULL CONSTRAINT DF_Bildirimler_Tarih DEFAULT (SYSDATETIME()),
        OkunduMu      BIT NOT NULL CONSTRAINT DF_Bildirimler_Okundu DEFAULT (0),
        CONSTRAINT FK_Bildirimler_Kullanici FOREIGN KEY (KullaniciID) REFERENCES dbo.Kullanicilar(KullaniciID),
        CONSTRAINT FK_Bildirimler_Ilan FOREIGN KEY (IlanID) REFERENCES dbo.Ilanlar(IlanID)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FavoriIlanlar_KullaniciID' AND object_id = OBJECT_ID('dbo.FavoriIlanlar'))
    CREATE INDEX IX_FavoriIlanlar_KullaniciID ON dbo.FavoriIlanlar(KullaniciID);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_FavoriIlanlar_IlanID' AND object_id = OBJECT_ID('dbo.FavoriIlanlar'))
    CREATE INDEX IX_FavoriIlanlar_IlanID ON dbo.FavoriIlanlar(IlanID);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Bildirimler_Kullanici_Okundu' AND object_id = OBJECT_ID('dbo.Bildirimler'))
    CREATE INDEX IX_Bildirimler_Kullanici_Okundu ON dbo.Bildirimler(KullaniciID, OkunduMu, OlusturmaTarihi DESC);
GO

/* 3) Favori SP'leri */
CREATE OR ALTER PROCEDURE dbo.usp_FavoriIlanlar_Ekle
    @KullaniciID INT,
    @IlanID      INT,
    @YeniID      INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.Kullanicilar WHERE KullaniciID=@KullaniciID AND Silindi=0)
    BEGIN RAISERROR(N'Kullanıcı bulunamadı.',16,1); RETURN; END
    IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=@IlanID AND Silindi=0)
    BEGIN RAISERROR(N'İlan bulunamadı.',16,1); RETURN; END
    IF EXISTS (SELECT 1 FROM dbo.FavoriIlanlar WHERE KullaniciID=@KullaniciID AND IlanID=@IlanID)
    BEGIN
        SELECT @YeniID = FavoriID FROM dbo.FavoriIlanlar WHERE KullaniciID=@KullaniciID AND IlanID=@IlanID;
        RETURN;
    END

    INSERT INTO dbo.FavoriIlanlar (KullaniciID, IlanID) VALUES (@KullaniciID, @IlanID);
    SET @YeniID = SCOPE_IDENTITY();
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_FavoriIlanlar_Listele
    @KullaniciID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT f.FavoriID, f.FavoriTarihi,
           f.KullaniciID, ku.Ad + N' ' + ku.Soyad AS KullaniciAdi,
           i.IlanID, i.Baslik, i.Fiyat, i.Durum, i.FirsatMi,
           k.KategoriAdi,
           s.Ad + N' ' + s.Soyad AS SaticiAdi, s.Sehir AS SaticiSehri
    FROM dbo.FavoriIlanlar f
    JOIN dbo.Kullanicilar ku ON ku.KullaniciID = f.KullaniciID
    JOIN dbo.Ilanlar i ON i.IlanID = f.IlanID
    JOIN dbo.Kategoriler k ON k.KategoriID = i.KategoriID
    JOIN dbo.Kullanicilar s ON s.KullaniciID = i.KullaniciID
    WHERE (@KullaniciID IS NULL OR f.KullaniciID = @KullaniciID)
    ORDER BY f.FavoriTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_FavoriIlanlar_Sil
    @FavoriID    INT = NULL,
    @KullaniciID INT = NULL,
    @IlanID      INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM dbo.FavoriIlanlar
    WHERE (@FavoriID IS NOT NULL AND FavoriID=@FavoriID)
       OR (@FavoriID IS NULL AND @KullaniciID IS NOT NULL AND @IlanID IS NOT NULL AND KullaniciID=@KullaniciID AND IlanID=@IlanID);
END
GO

/* 4) Bildirim SP'leri */
CREATE OR ALTER PROCEDURE dbo.usp_Bildirimler_Listele
    @KullaniciID INT = NULL,
    @SadeceOkunmamis BIT = 0
AS
BEGIN
    SET NOCOUNT ON;
    SELECT b.BildirimID, b.KullaniciID, ku.Ad + N' ' + ku.Soyad AS KullaniciAdi,
           b.IlanID, i.Baslik AS IlanBaslik, b.Mesaj, b.EskiFiyat, b.YeniFiyat,
           b.OlusturmaTarihi, b.OkunduMu
    FROM dbo.Bildirimler b
    JOIN dbo.Kullanicilar ku ON ku.KullaniciID = b.KullaniciID
    LEFT JOIN dbo.Ilanlar i ON i.IlanID = b.IlanID
    WHERE (@KullaniciID IS NULL OR b.KullaniciID=@KullaniciID)
      AND (@SadeceOkunmamis = 0 OR b.OkunduMu = 0)
    ORDER BY b.OkunduMu ASC, b.OlusturmaTarihi DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.usp_Bildirimler_OkunduYap
    @BildirimID  INT = NULL,
    @KullaniciID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Bildirimler
       SET OkunduMu = 1
     WHERE (@BildirimID IS NOT NULL AND BildirimID=@BildirimID)
        OR (@BildirimID IS NULL AND @KullaniciID IS NOT NULL AND KullaniciID=@KullaniciID);
END
GO

/* 5) İlan güncelleme trigger'ını güncelle: fiyat düşünce favorileyenlere bildirim */
CREATE OR ALTER TRIGGER dbo.TR_Ilanlar_AfterUpdate
ON dbo.Ilanlar
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM inserted) RETURN;
    IF UPDATE(GuncellenmeTarihi) RETURN;

    -- GuncellenmeTarihi
    IF (UPDATE(Baslik) OR UPDATE(Aciklama) OR UPDATE(Fiyat) OR UPDATE(Durum) OR UPDATE(KategoriID) OR UPDATE(FirsatMi))
    BEGIN
        UPDATE i
           SET i.GuncellenmeTarihi = SYSDATETIME()
        FROM dbo.Ilanlar AS i
        INNER JOIN inserted AS ins ON ins.IlanID = i.IlanID;
    END

    -- Fiyat düştüyse favorileyen kullanıcılara bildirim
    IF UPDATE(Fiyat)
    BEGIN
        INSERT INTO dbo.Bildirimler (KullaniciID, IlanID, Mesaj, EskiFiyat, YeniFiyat)
        SELECT f.KullaniciID,
               i.IlanID,
               N'Favorilediğiniz ilanın fiyatı düştü: ' + i.Baslik,
               d.Fiyat,
               i.Fiyat
        FROM inserted i
        JOIN deleted d ON d.IlanID = i.IlanID
        JOIN dbo.FavoriIlanlar f ON f.IlanID = i.IlanID
        WHERE i.Fiyat < d.Fiyat;
    END
END
GO

PRINT N'14_favoriler.sql tamamlandi.';
GO
