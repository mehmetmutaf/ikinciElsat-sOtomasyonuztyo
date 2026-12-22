/*
================================================================================
  DOSYA   : 01_database_and_tables.sql
  PROJE   : 2. El Alim-Satim Otomasyonu (Dolap / Letgo benzeri)
  AMAC    : Veri tabani + 6 tablo (3NF) + PK/FK/UNIQUE/CHECK kisitlari
  NOT     : SSMS Database Diagram icin tum tablolar FK ile tek bagli graf olusturur.
            Bu script'i ilk calistirdiginizda mevcut DB silinip yeniden kurulur.
================================================================================
*/
SET NOCOUNT ON;
GO

IF DB_ID(N'IkinciElSatisDB') IS NOT NULL
BEGIN
    ALTER DATABASE [IkinciElSatisDB] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [IkinciElSatisDB];
END
GO

CREATE DATABASE [IkinciElSatisDB]
    COLLATE Turkish_CI_AS;
GO

USE [IkinciElSatisDB];
GO

/*------------------------------------------------------------------------------
  1) KATEGORILER  (hiyerarsik, ust kategori kendine FK)
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Kategoriler
(
    KategoriID       INT IDENTITY(1,1) NOT NULL,
    KategoriAdi      NVARCHAR(100)  NOT NULL,
    UstKategoriID    INT            NULL,
    Aciklama         NVARCHAR(500)  NULL,
    OlusturmaTarihi  DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Kategoriler_OlusturmaTarihi DEFAULT (SYSDATETIME()),

    CONSTRAINT PK_Kategoriler PRIMARY KEY CLUSTERED (KategoriID),
    CONSTRAINT UQ_Kategoriler_KategoriAdi UNIQUE (KategoriAdi),
    CONSTRAINT FK_Kategoriler_UstKategori FOREIGN KEY (UstKategoriID)
        REFERENCES dbo.Kategoriler (KategoriID),
    CONSTRAINT CK_Kategoriler_Ad CHECK (LEN(LTRIM(RTRIM(KategoriAdi))) > 0)
);
GO

/*------------------------------------------------------------------------------
  2) KULLANICILAR (hem alici hem satici olabilir; rol ayrimina gerek yok)
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Kullanicilar
(
    KullaniciID  INT IDENTITY(1,1) NOT NULL,
    Ad           NVARCHAR(50)   NOT NULL,
    Soyad        NVARCHAR(50)   NOT NULL,
    Eposta       NVARCHAR(256)  NOT NULL,
    Telefon      NVARCHAR(20)   NULL,
    SifreHash    NVARCHAR(256)  NOT NULL,
    Sehir        NVARCHAR(80)   NULL,
    KayitTarihi  DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Kullanicilar_KayitTarihi DEFAULT (SYSDATETIME()),
    Silindi      BIT            NOT NULL
        CONSTRAINT DF_Kullanicilar_Silindi DEFAULT (0),

    CONSTRAINT PK_Kullanicilar PRIMARY KEY CLUSTERED (KullaniciID),
    CONSTRAINT UQ_Kullanicilar_Eposta UNIQUE (Eposta),
    CONSTRAINT CK_Kullanicilar_Eposta CHECK (Eposta LIKE N'%@%'),
    CONSTRAINT CK_Kullanicilar_Ad CHECK (LEN(LTRIM(RTRIM(Ad))) > 0)
);
GO

/*------------------------------------------------------------------------------
  3) ILANLAR / URUNLER
     Satir tekrari yok: fiyat, durum ve tarih dogrudan ilana bagli.
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Ilanlar
(
    IlanID             INT IDENTITY(1,1) NOT NULL,
    KullaniciID        INT            NOT NULL,   -- SATICI
    KategoriID         INT            NOT NULL,
    Baslik             NVARCHAR(200)  NOT NULL,
    Aciklama           NVARCHAR(MAX)  NULL,
    Fiyat              DECIMAL(18,2)  NOT NULL,
    Durum              NVARCHAR(20)   NOT NULL
        CONSTRAINT DF_Ilanlar_Durum DEFAULT (N'Yayinda'),
    IlanTarihi         DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Ilanlar_IlanTarihi DEFAULT (SYSDATETIME()),
    GuncellenmeTarihi  DATETIME2(0)   NULL,
    Silindi            BIT            NOT NULL
        CONSTRAINT DF_Ilanlar_Silindi DEFAULT (0),

    CONSTRAINT PK_Ilanlar PRIMARY KEY CLUSTERED (IlanID),
    CONSTRAINT FK_Ilanlar_Kullanici FOREIGN KEY (KullaniciID)
        REFERENCES dbo.Kullanicilar (KullaniciID),
    CONSTRAINT FK_Ilanlar_Kategori FOREIGN KEY (KategoriID)
        REFERENCES dbo.Kategoriler (KategoriID),
    CONSTRAINT CK_Ilanlar_Fiyat CHECK (Fiyat >= 0),
    CONSTRAINT CK_Ilanlar_Durum CHECK
        (Durum IN (N'Yayinda', N'Teklifli', N'Rezerve', N'Satildi', N'Pasif'))
);
GO

/*------------------------------------------------------------------------------
  4) TEKLIFLER
     Bir kullanici ayni ilana birden fazla teklif veremez (UQ: IlanID+KullaniciID).
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Teklifler
(
    TeklifID       INT IDENTITY(1,1) NOT NULL,
    IlanID         INT            NOT NULL,
    KullaniciID    INT            NOT NULL,   -- TEKLIF VEREN (ALICI)
    TeklifFiyati   DECIMAL(18,2)  NOT NULL,
    TeklifTarihi   DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Teklifler_TeklifTarihi DEFAULT (SYSDATETIME()),
    Durum          NVARCHAR(20)   NOT NULL
        CONSTRAINT DF_Teklifler_Durum DEFAULT (N'Bekliyor'),
    TeklifNotu     NVARCHAR(500)  NULL,

    CONSTRAINT PK_Teklifler PRIMARY KEY CLUSTERED (TeklifID),
    CONSTRAINT UQ_Teklifler_Ilan_Kullanici UNIQUE (IlanID, KullaniciID),
    CONSTRAINT FK_Teklifler_Ilan FOREIGN KEY (IlanID)
        REFERENCES dbo.Ilanlar (IlanID),
    CONSTRAINT FK_Teklifler_Kullanici FOREIGN KEY (KullaniciID)
        REFERENCES dbo.Kullanicilar (KullaniciID),
    CONSTRAINT CK_Teklifler_Fiyat CHECK (TeklifFiyati > 0),
    CONSTRAINT CK_Teklifler_Durum CHECK
        (Durum IN (N'Bekliyor', N'KabulEdildi', N'Reddedildi'))
);
GO

/*------------------------------------------------------------------------------
  5) SIPARISLER
     Ikinci el urun tek oldugu icin ilan basina 1 siparis (UQ: IlanID).
     SATICI ID BURADA TUTULMAZ: Ilanlar -> KullaniciID uzerinden turetilir (3NF).
     SiparisTutari, fiyatin SIPARIS ANINDAKI anlik kaydidir (snapshot).
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Siparisler
(
    SiparisID      INT IDENTITY(1,1) NOT NULL,
    IlanID         INT            NOT NULL,
    TeklifID       INT            NULL,
    AliciID        INT            NOT NULL,
    SiparisTarihi  DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Siparisler_SiparisTarihi DEFAULT (SYSDATETIME()),
    SiparisTutari  DECIMAL(18,2)  NOT NULL,
    OdemeDurumu    NVARCHAR(20)   NOT NULL
        CONSTRAINT DF_Siparisler_OdemeDurumu DEFAULT (N'Bekliyor'),
    SiparisDurumu  NVARCHAR(20)   NOT NULL
        CONSTRAINT DF_Siparisler_SiparisDurumu DEFAULT (N'Hazirlaniyor'),
    KargoTakipNo   NVARCHAR(100)  NULL,

    CONSTRAINT PK_Siparisler PRIMARY KEY CLUSTERED (SiparisID),
    CONSTRAINT UQ_Siparisler_Ilan UNIQUE (IlanID),
    CONSTRAINT FK_Siparisler_Ilan FOREIGN KEY (IlanID)
        REFERENCES dbo.Ilanlar (IlanID),
    CONSTRAINT FK_Siparisler_Teklif FOREIGN KEY (TeklifID)
        REFERENCES dbo.Teklifler (TeklifID) ON DELETE SET NULL,
    CONSTRAINT FK_Siparisler_Alici FOREIGN KEY (AliciID)
        REFERENCES dbo.Kullanicilar (KullaniciID),
    CONSTRAINT CK_Siparisler_Tutar CHECK (SiparisTutari > 0),
    CONSTRAINT CK_Siparisler_Odeme CHECK
        (OdemeDurumu IN (N'Bekliyor', N'Odendi', N'IadeEdildi')),
    CONSTRAINT CK_Siparisler_Durum CHECK
        (SiparisDurumu IN (N'Hazirlaniyor', N'Kargoda', N'TeslimEdildi', N'Iptal'))
);
GO

/*------------------------------------------------------------------------------
  6) DEGERLENDIRMELER
     DEGERLENDIREN ID TUTULMAZ: Siparisler -> AliciID uzerinden turetilir (3NF).
     Siparis basina 1 degerlendirme (UQ). Siparis silinirse yorum da silinir.
------------------------------------------------------------------------------*/
CREATE TABLE dbo.Degerlendirmeler
(
    DegerlendirmeID     INT IDENTITY(1,1) NOT NULL,
    SiparisID           INT            NOT NULL,
    Puan                INT            NOT NULL,
    Yorum               NVARCHAR(1000) NULL,
    DegerlendirmeTarihi DATETIME2(0)   NOT NULL
        CONSTRAINT DF_Degerlendirmeler_Tarih DEFAULT (SYSDATETIME()),

    CONSTRAINT PK_Degerlendirmeler PRIMARY KEY CLUSTERED (DegerlendirmeID),
    CONSTRAINT UQ_Degerlendirmeler_Siparis UNIQUE (SiparisID),
    CONSTRAINT FK_Degerlendirmeler_Siparis FOREIGN KEY (SiparisID)
        REFERENCES dbo.Siparisler (SiparisID) ON DELETE CASCADE,
    CONSTRAINT CK_Degerlendirmeler_Puan CHECK (Puan BETWEEN 1 AND 5)
);
GO

/*------------------------------------------------------------------------------
  DIAGRAM KONTROLü: FK iliskilerini hizli gormek icin
------------------------------------------------------------------------------*/
SELECT  fk.name        AS ForeignKeyAdi,
        tp.name        AS ChildTablo,
        cp.name        AS ChildKolon,
        tr.name        AS ParentTablo,
        cr.name        AS ParentKolon
FROM sys.foreign_keys AS fk
JOIN sys.foreign_key_columns AS fkc ON fkc.constraint_object_id = fk.object_id
JOIN sys.tables AS tp ON tp.object_id = fkc.parent_object_id
JOIN sys.columns AS cp ON cp.object_id = fkc.parent_object_id AND cp.column_id = fkc.parent_column_id
JOIN sys.tables AS tr ON tr.object_id = fkc.referenced_object_id
JOIN sys.columns AS cr ON cr.object_id = fkc.referenced_object_id AND cr.column_id = fkc.referenced_column_id
ORDER BY ChildTablo, ForeignKeyAdi;
GO

PRINT N'Aşama 1 tamam: 6 tablo ve FK ilişkileri oluşturuldu.';
GO
