/*
================================================================================
  DOSYA   : 04_custom_queries.sql
  AMAC    : Projeye ozgu 10 adet ozel SELECT sorgusu
  NOT     : Bu sorgularin HER BIRI 05_views.sql icinde ayri bir VIEW olarak
            veri tabanina kaydedilmistir. Sorgulari tek tek secip F5 ile calistirabilirsin.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/*------------------------------------------------------------------------------
  SORGU 1 - Ilan detaylari (ilan + kategori + satıcı)
  Kullanim: satis listeleme ekrani
------------------------------------------------------------------------------*/
SELECT  i.IlanID,
        i.Baslik,
        i.Fiyat,
        i.Durum,
        i.IlanTarihi,
        k.KategoriAdi,
        u.KullaniciID AS SaticiID,
        u.Ad + N' ' + u.Soyad AS SaticiAdi,
        u.Sehir AS SaticiSehri,
        i.Silindi
FROM dbo.Ilanlar AS i
JOIN dbo.Kategoriler AS k ON k.KategoriID = i.KategoriID
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = i.KullaniciID
ORDER BY i.IlanTarihi DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 2 - En pahali 2. el urun (en pahali 2 aktif ilan)
------------------------------------------------------------------------------*/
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

/*------------------------------------------------------------------------------
  SORGU 3 - En cok urun satin alan musteriler (siparis sayisi + toplam harcama)
------------------------------------------------------------------------------*/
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

/*------------------------------------------------------------------------------
  SORGU 4 - En cok ilan veren saticilar
------------------------------------------------------------------------------*/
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

/*------------------------------------------------------------------------------
  SORGU 5 - Kategoriye gore urun sayilari (0 ilanli kategoriler de gorunur)
------------------------------------------------------------------------------*/
SELECT  k.KategoriID,
        k.KategoriAdi,
        COUNT(i.IlanID) AS ToplamIlanSayisi,
        SUM(CASE WHEN i.Silindi = 0 AND i.Durum <> N'Satildi' THEN 1 ELSE 0 END) AS AktifIlanSayisi,
        SUM(CASE WHEN i.Durum = N'Satildi' THEN 1 ELSE 0 END) AS SatilanIlanSayisi
FROM dbo.Kategoriler AS k
LEFT JOIN dbo.Ilanlar AS i ON i.KategoriID = k.KategoriID
GROUP BY k.KategoriID, k.KategoriAdi
ORDER BY ToplamIlanSayisi DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 6 - Siparis detaylari (alıcı, satıcı, ilan, teklif)
------------------------------------------------------------------------------*/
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
LEFT JOIN dbo.Teklifler AS t ON t.TeklifID = s.TeklifID
ORDER BY s.SiparisTarihi DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 7 - Teklif detaylari
------------------------------------------------------------------------------*/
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
JOIN dbo.Kullanicilar AS u ON u.KullaniciID = t.KullaniciID
ORDER BY t.TeklifTarihi DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 8 - Satıcıların ortalama puanı (değerlendirme özeti)
------------------------------------------------------------------------------*/
SELECT  sa.KullaniciID AS SaticiID,
        sa.Ad + N' ' + sa.Soyad AS SaticiAdi,
        COUNT(d.DegerlendirmeID) AS DegerlendirmeSayisi,
        CAST(AVG(CAST(d.Puan AS DECIMAL(3,2))) AS DECIMAL(3,2)) AS OrtalamaPuan
FROM dbo.Ilanlar AS i
JOIN dbo.Kullanicilar AS sa ON sa.KullaniciID = i.KullaniciID
JOIN dbo.Siparisler AS s ON s.IlanID = i.IlanID
LEFT JOIN dbo.Degerlendirmeler AS d ON d.SiparisID = s.SiparisID
GROUP BY sa.KullaniciID, sa.Ad, sa.Soyad
ORDER BY OrtalamaPuan DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 9 - Aylik satis ozeti (odenmis siparislerin ciro'su)
------------------------------------------------------------------------------*/
SELECT  YEAR(s.SiparisTarihi) AS Yil,
        MONTH(s.SiparisTarihi) AS Ay,
        COUNT(*) AS SiparisSayisi,
        SUM(s.SiparisTutari) AS Ciro
FROM dbo.Siparisler AS s
WHERE s.OdemeDurumu = N'Odendi'
GROUP BY YEAR(s.SiparisTarihi), MONTH(s.SiparisTarihi)
ORDER BY Yil DESC, Ay DESC;
GO

/*------------------------------------------------------------------------------
  SORGU 10 - Ilan fiyatinin altinda kalan bekleyen teklifler (pazarlik listesi)
------------------------------------------------------------------------------*/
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
  AND t.TeklifFiyati < i.Fiyat
ORDER BY Fark DESC;
GO

PRINT N'Aşama 4/1 tamam: 10 özel SELECT sorgusu yazıldı.';
GO
