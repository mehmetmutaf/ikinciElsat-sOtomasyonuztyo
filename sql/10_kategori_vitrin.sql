/*
================================================================================
  DOSYA   : 10_kategori_vitrin.sql
  AMAC    : Letgo tarzı kategori vitrin ekranı için listeleme procedure'leri.
            Kategoriye göre ilanları şehir/satıcı bilgisiyle getirir.
  NOT     : 09 sonrası çalıştırılır. Tekrar çalıştırılabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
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
            i.Aciklama
    FROM dbo.Ilanlar AS i
    JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
    JOIN dbo.Kategoriler  AS k ON k.KategoriID  = i.KategoriID
    WHERE (@KategoriID IS NULL OR i.KategoriID = @KategoriID)
      AND (@Sehir      IS NULL OR u.Sehir LIKE N'%' + @Sehir + N'%')
      AND (@Baslik     IS NULL OR i.Baslik LIKE N'%' + @Baslik + N'%')
      AND (@SadeceAktif = 0    OR (i.Silindi = 0 AND i.Durum IN (N'Yayinda', N'Teklifli')))
    ORDER BY i.FirsatMi DESC, i.IlanTarihi DESC;
END
GO

PRINT N'10_kategori_vitrin.sql tamamlandi.';
GO
