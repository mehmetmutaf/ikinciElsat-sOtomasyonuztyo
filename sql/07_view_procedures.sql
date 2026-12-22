/*
================================================================================
  DOSYA   : 07_view_procedures.sql
  AMAC    : 05_views.sql icindeki 10 VIEW icin listeleme stored procedure'leri
            + ana menu icin sistem ozeti procedure'si.
  KURAL   : WinForms tarafi HICBIR yerde "SELECT ... FROM view" yazmaz;
            tum raporlar bu procedure'lar uzerinden cekilir.
  NOT     : CREATE OR ALTER kullanilir; script tekrar calistirilabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* 1) Ilan detaylari */
CREATE OR ALTER PROCEDURE dbo.usp_vw_IlanDetaylari_Listele
    @Baslik NVARCHAR(200) = NULL,
    @IlanID INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT IlanID, Baslik, Aciklama, Fiyat, Durum, IlanTarihi, GuncellenmeTarihi,
           KategoriID, KategoriAdi, SaticiID, SaticiAdi, SaticiSehri, Silindi
    FROM dbo.vw_IlanDetaylari
    WHERE (@Baslik IS NULL OR Baslik LIKE N'%' + @Baslik + N'%')
      AND (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY IlanTarihi DESC;
END
GO

/* 2) En pahali 2 ilan */
CREATE OR ALTER PROCEDURE dbo.usp_vw_EnPahaliIlanlar_Listele
AS
BEGIN
    SET NOCOUNT ON;
    SELECT IlanID, Baslik, Fiyat, IlanTarihi, KategoriAdi
    FROM dbo.vw_EnPahaliIlanlar
    ORDER BY Fiyat DESC;
END
GO

/* 3) En cok urun satin alan musteriler */
CREATE OR ALTER PROCEDURE dbo.usp_vw_EnCokUrunSatinAlanMusteriler_Listele
    @MusteriAdi NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT KullaniciID, MusteriAdi, Sehir, SiparisSayisi, ToplamHarcama
    FROM dbo.vw_EnCokUrunSatinAlanMusteriler
    WHERE (@MusteriAdi IS NULL OR MusteriAdi LIKE N'%' + @MusteriAdi + N'%')
    ORDER BY SiparisSayisi DESC, ToplamHarcama DESC;
END
GO

/* 4) En cok ilan veren saticilar */
CREATE OR ALTER PROCEDURE dbo.usp_vw_EnCokIlanVerenSaticilar_Listele
    @SaticiAdi NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT KullaniciID, SaticiAdi, IlanSayisi, SatilanIlanSayisi
    FROM dbo.vw_EnCokIlanVerenSaticilar
    WHERE (@SaticiAdi IS NULL OR SaticiAdi LIKE N'%' + @SaticiAdi + N'%')
    ORDER BY IlanSayisi DESC;
END
GO

/* 5) Kategoriye gore urun sayilari */
CREATE OR ALTER PROCEDURE dbo.usp_vw_KategoriyeGoreUrunSayilari_Listele
    @KategoriAdi NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT KategoriID, KategoriAdi, ToplamIlanSayisi, AktifIlanSayisi, SatilanIlanSayisi
    FROM dbo.vw_KategoriyeGoreUrunSayilari
    WHERE (@KategoriAdi IS NULL OR KategoriAdi LIKE N'%' + @KategoriAdi + N'%')
    ORDER BY ToplamIlanSayisi DESC;
END
GO

/* 6) Siparis detaylari */
CREATE OR ALTER PROCEDURE dbo.usp_vw_SiparisDetaylari_Listele
    @IlanID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SiparisID, SiparisTarihi, SiparisTutari, OdemeDurumu, SiparisDurumu, KargoTakipNo,
           IlanID, IlanBasligi, AliciID, AliciAdi, SaticiID, SaticiAdi, TeklifID, TeklifFiyati
    FROM dbo.vw_SiparisDetaylari
    WHERE (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY SiparisTarihi DESC;
END
GO

/* 7) Teklif detaylari */
CREATE OR ALTER PROCEDURE dbo.usp_vw_TeklifDetaylari_Listele
    @IlanID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TeklifID, TeklifFiyati, TeklifTarihi, Durum, TeklifNotu,
           IlanID, IlanBasligi, IlanFiyati, TeklifVerenID, TeklifVerenAdi
    FROM dbo.vw_TeklifDetaylari
    WHERE (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY TeklifTarihi DESC;
END
GO

/* 8) Satici degerlendirme ozeti */
CREATE OR ALTER PROCEDURE dbo.usp_vw_SaticiDegerlendirmeOzeti_Listele
    @SaticiAdi NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SaticiID, SaticiAdi, DegerlendirmeSayisi, OrtalamaPuan
    FROM dbo.vw_SaticiDegerlendirmeOzeti
    WHERE (@SaticiAdi IS NULL OR SaticiAdi LIKE N'%' + @SaticiAdi + N'%')
    ORDER BY OrtalamaPuan DESC;
END
GO

/* 9) Aylik satis ozeti */
CREATE OR ALTER PROCEDURE dbo.usp_vw_AylikSatisOzeti_Listele
    @Yil INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Yil, Ay, SiparisSayisi, Ciro
    FROM dbo.vw_AylikSatisOzeti
    WHERE (@Yil IS NULL OR Yil = @Yil)
    ORDER BY Yil DESC, Ay DESC;
END
GO

/* 10) Fiyat altinda bekleyen teklifler */
CREATE OR ALTER PROCEDURE dbo.usp_vw_FiyatAltindaTeklifler_Listele
    @IlanID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TeklifID, IlanID, IlanBasligi, IlanFiyati, TeklifFiyati, Fark, TeklifVeren
    FROM dbo.vw_FiyatAltindaTeklifler
    WHERE (@IlanID IS NULL OR IlanID = @IlanID)
    ORDER BY Fark DESC;
END
GO

/* 11) Ana menu baglanti durumu icin ozet */
CREATE OR ALTER PROCEDURE dbo.usp_Sistem_Ozet
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 'Kategori' AS KayitTuru, COUNT(*) AS Adet FROM dbo.Kategoriler
    UNION ALL SELECT 'Kullanici', COUNT(*) FROM dbo.Kullanicilar
    UNION ALL SELECT 'Ilan', COUNT(*) FROM dbo.Ilanlar
    UNION ALL SELECT 'Teklif', COUNT(*) FROM dbo.Teklifler
    UNION ALL SELECT 'Siparis', COUNT(*) FROM dbo.Siparisler
    UNION ALL SELECT 'Degerlendirme', COUNT(*) FROM dbo.Degerlendirmeler;
END
GO

SELECT p.name AS ProcedureAdi
FROM sys.procedures AS p
WHERE p.name LIKE N'usp_vw\_%' ESCAPE N'\' OR p.name = N'usp_Sistem_Ozet'
ORDER BY p.name;
GO

PRINT N'Adım 1 tamam: 10 VIEW procedure + 1 sistem procedure oluşturuldu.';
GO
