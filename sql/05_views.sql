/*
================================================================================
  DOSYA   : 05_views.sql
  AMAC    : 04_custom_queries.sql icindeki 10 ozel SELECT sorgusunun
            HER BIRINI ayri bir VIEW olarak veri tabanina kaydetmek.
  NOT     : SQL Server'da VIEW icinde ORDER BY sadece TOP ile birlikte kullanilabilir.
            TOP'lu sorgularda siralama korunmustur; digerlerinde siralama sorgu
            tarafinda (SELECT ... FROM view ... ORDER BY ...) verilir.
            CREATE OR ALTER kullanildiği icin script tekrar calistirilabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* 1) Ilan detaylari */
CREATE OR ALTER VIEW dbo.vw_IlanDetaylari
AS
SELECT  i.IlanID,
        i.Baslik,
        i.Aciklama,
        i.Fiyat,
        i.Durum,
        i.IlanTarihi,
        i.GuncellenmeTarihi,
        k.KategoriID,
        k.KategoriAdi,
        u.KullaniciID AS SaticiID,
        u.Ad + N' ' + u.Soyad AS SaticiAdi,
        u.Sehir AS SaticiSehri,
        i.Silindi
FROM dbo.Ilanlar AS i
JOIN dbo.Kategoriler AS k ON k.KategoriID = i.KategoriID
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID;
GO

/* 2) En pahali 2. el urun (en pahali 2 aktif ilan) */
CREATE OR ALTER VIEW dbo.vw_EnPahaliIlanlar
AS
SELECT TOP (2)
        i.IlanID,
        i.Baslik,
        i.Fiyat,
        i.IlanTarihi,
        k.KategoriAdi
FROM dbo.Ilanlar AS i
JOIN dbo.Kategoriler AS k ON k.KategoriID = i.KategoriID
WHERE i.Silindi = 0
  AND i.Durum <> N'Satildi'   -- Teklifli/Rezerve ilanlar da satista sayilir
ORDER BY i.Fiyat DESC;
GO

/* 3) En cok urun satin alan musteriler */
CREATE OR ALTER VIEW dbo.vw_EnCokUrunSatinAlanMusteriler
AS
SELECT TOP (10)
        u.KullaniciID,
        u.Ad + N' ' + u.Soyad AS MusteriAdi,
        u.Sehir,
        COUNT(s.SiparisID) AS SiparisSayisi,
        SUM(s.SiparisTutari) AS ToplamHarcama
FROM dbo.Siparisler AS s
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = s.AliciID
GROUP BY u.KullaniciID, u.Ad, u.Soyad, u.Sehir
ORDER BY SiparisSayisi DESC, ToplamHarcama DESC;
GO

/* 4) En cok ilan veren saticilar */
CREATE OR ALTER VIEW dbo.vw_EnCokIlanVerenSaticilar
AS
SELECT TOP (10)
        u.KullaniciID,
        u.Ad + N' ' + u.Soyad AS SaticiAdi,
        COUNT(i.IlanID) AS IlanSayisi,
        SUM(CASE WHEN i.Durum = N'Satildi' THEN 1 ELSE 0 END) AS SatilanIlanSayisi
FROM dbo.Ilanlar AS i
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
WHERE i.Silindi = 0
GROUP BY u.KullaniciID, u.Ad, u.Soyad
ORDER BY IlanSayisi DESC;
GO

/* 5) Kategoriye gore urun sayilari */
CREATE OR ALTER VIEW dbo.vw_KategoriyeGoreUrunSayilari
AS
SELECT  k.KategoriID,
        k.KategoriAdi,
        COUNT(i.IlanID) AS ToplamIlanSayisi,
        SUM(CASE WHEN i.Silindi = 0 AND i.Durum <> N'Satildi' THEN 1 ELSE 0 END) AS AktifIlanSayisi,
        SUM(CASE WHEN i.Durum = N'Satildi' THEN 1 ELSE 0 END) AS SatilanIlanSayisi
FROM dbo.Kategoriler AS k
LEFT JOIN dbo.Ilanlar AS i ON i.KategoriID = k.KategoriID
GROUP BY k.KategoriID, k.KategoriAdi;
GO

/* 6) Siparis detaylari */
CREATE OR ALTER VIEW dbo.vw_SiparisDetaylari
AS
SELECT  s.SiparisID,
        s.SiparisTarihi,
        s.SiparisTutari,
        s.OdemeDurumu,
        s.SiparisDurumu,
        s.KargoTakipNo,
        i.IlanID,
        i.Baslik AS IlanBasligi,
        al.KullaniciID AS AliciID,
        al.Ad + N' ' + al.Soyad AS AliciAdi,
        sa.KullaniciID AS SaticiID,
        sa.Ad + N' ' + sa.Soyad AS SaticiAdi,
        t.TeklifID,
        t.TeklifFiyati
FROM dbo.Siparisler AS s
JOIN dbo.Ilanlar AS i ON i.IlanID = s.IlanID
JOIN dbo.Kullanicilar AS al ON al.KullaniciID = s.AliciID
JOIN dbo.Kullanicilar AS sa ON sa.KullaniciID = i.KullaniciID
LEFT JOIN dbo.Teklifler AS t ON t.TeklifID = s.TeklifID;
GO

/* 7) Teklif detaylari */
CREATE OR ALTER VIEW dbo.vw_TeklifDetaylari
AS
SELECT  t.TeklifID,
        t.TeklifFiyati,
        t.TeklifTarihi,
        t.Durum,
        t.TeklifNotu,
        i.IlanID,
        i.Baslik AS IlanBasligi,
        i.Fiyat AS IlanFiyati,
        u.KullaniciID AS TeklifVerenID,
        u.Ad + N' ' + u.Soyad AS TeklifVerenAdi
FROM dbo.Teklifler AS t
JOIN dbo.Ilanlar AS i ON i.IlanID = t.IlanID
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = t.KullaniciID;
GO

/* 8) Satici degerlendirme ozeti */
CREATE OR ALTER VIEW dbo.vw_SaticiDegerlendirmeOzeti
AS
SELECT  sa.KullaniciID AS SaticiID,
        sa.Ad + N' ' + sa.Soyad AS SaticiAdi,
        COUNT(d.DegerlendirmeID) AS DegerlendirmeSayisi,
        CAST(AVG(CAST(d.Puan AS DECIMAL(3,2))) AS DECIMAL(3,2)) AS OrtalamaPuan
FROM dbo.Ilanlar AS i
JOIN dbo.Kullanicilar AS sa ON sa.KullaniciID = i.KullaniciID
JOIN dbo.Siparisler AS s ON s.IlanID = i.IlanID
LEFT JOIN dbo.Degerlendirmeler AS d ON d.SiparisID = s.SiparisID
GROUP BY sa.KullaniciID, sa.Ad, sa.Soyad;
GO

/* 9) Aylik satis ozeti */
CREATE OR ALTER VIEW dbo.vw_AylikSatisOzeti
AS
SELECT  YEAR(s.SiparisTarihi) AS Yil,
        MONTH(s.SiparisTarihi) AS Ay,
        COUNT(*) AS SiparisSayisi,
        SUM(s.SiparisTutari) AS Ciro
FROM dbo.Siparisler AS s
WHERE s.OdemeDurumu = N'Odendi'
GROUP BY YEAR(s.SiparisTarihi), MONTH(s.SiparisTarihi);
GO

/* 10) Ilan fiyatinin altinda bekleyen teklifler */
CREATE OR ALTER VIEW dbo.vw_FiyatAltindaTeklifler
AS
SELECT  t.TeklifID,
        i.IlanID,
        i.Baslik AS IlanBasligi,
        i.Fiyat AS IlanFiyati,
        t.TeklifFiyati,
        i.Fiyat - t.TeklifFiyati AS Fark,
        u.Ad + N' ' + u.Soyad AS TeklifVeren
FROM dbo.Teklifler AS t
JOIN dbo.Ilanlar AS i ON i.IlanID = t.IlanID
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = t.KullaniciID
WHERE t.Durum = N'Bekliyor'
  AND t.TeklifFiyati < i.Fiyat;
GO

/*------------------------------------------------------------------------------
  KONTROL: 10 view olmali
------------------------------------------------------------------------------*/
SELECT v.name AS ViewAdi
FROM sys.views AS v
WHERE v.name LIKE N'vw\_%' ESCAPE N'\'
ORDER BY v.name;
GO

PRINT N'Aşama 4/2 tamam: 10 VIEW oluşturuldu.';
GO
