SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

DECLARE @kull TABLE (KullaniciID int, Ad nvarchar(100), Soyad nvarchar(100), Sehir nvarchar(160));
INSERT INTO @kull (KullaniciID, Ad, Soyad, Sehir) VALUES
 (41, N'Burak',  N'Çetin',   N'Antalya / Kepez'),
 (42, N'Selin',  N'Yıldız',  N'Antalya / Muratpaşa'),
 (43, N'Mert',   N'Aksoy',   N'İstanbul / Kadıköy'),
 (44, N'Ece',    N'Demir',   N'İzmir / Karşıyaka'),
 (45, N'Kaan',   N'Arslan',  N'Ankara / Çankaya'),
 (46, N'Deniz',  N'Koç',     N'Bursa / Nilüfer'),
 (47, N'Gizem',  N'Şahin',   N'Antalya / Alanya'),
 (48, N'Onur',   N'Yılmaz',  N'Konya / Selçuklu'),
 (49, N'Ayşe',   N'Yılmaz',  N'Antalya / Serik'),
 (50, N'Hakan',  N'Çelik',   N'Mersin / Yenişehir');

DECLARE @kid int, @ad nvarchar(100), @soyad nvarchar(100), @sehir nvarchar(160);
DECLARE @eposta nvarchar(256), @tel nvarchar(20), @hash nvarchar(256), @sil bit;

DECLARE k_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT KullaniciID, Ad, Soyad, Sehir FROM @kull ORDER BY KullaniciID;
OPEN k_cursor;
FETCH NEXT FROM k_cursor INTO @kid, @ad, @soyad, @sehir;
WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @eposta = Eposta, @tel = Telefon, @hash = SifreHash, @sil = Silindi
      FROM dbo.Kullanicilar
     WHERE KullaniciID = @kid;

    IF @@ROWCOUNT = 1
        EXEC dbo.usp_Kullanicilar_Guncelle
             @KullaniciID = @kid,
             @Ad = @ad, @Soyad = @soyad,
             @Eposta = @eposta, @Telefon = @tel,
             @SifreHash = @hash, @Sehir = @sehir,
             @Silindi = @sil;

    FETCH NEXT FROM k_cursor INTO @kid, @ad, @soyad, @sehir;
END
CLOSE k_cursor;
DEALLOCATE k_cursor;

DECLARE @tek TABLE (TeklifID int, TeklifNotu nvarchar(500));
INSERT INTO @tek (TeklifID, TeklifNotu) VALUES
 (127, N'Nakit alırım, bugün teslim alabilirim.'),
 (128, N'Kargo ile alabilir miyim?'),
 (129, N'Son fiyat nedir?'),
 (130, N'Yarın elden alabilirim.'),
 (131, N'Öğrenci için alıyorum, biraz indirim olur mu?'),
 (132, N'Hemen almak istiyorum.'),
 (133, N'Kitaplar temiz mi?'),
 (134, N'Kutusu var mı?'),
 (135, N'Çocuklarım için alacağım.'),
 (136, N'Ölçüleri uygun, alabilirim.'),
 (137, N'Anlaşabilir miyiz?'),
 (138, N'Elden teslim olur mu?'),
 (139, N'Az kullanılmış mı?'),
 (140, N'Beden tam M mi?'),
 (141, N'Taşınma için yardım gerekiyor mu?'),
 (142, N'Uygun fiyata alırım.'),
 (143, N'Hemen karar verebilirim.'),
 (144, N'Kargo dahil düşünür müsünüz?'),
 (145, N'Bugün ödeme yapabilirim.'),
 (146, N'Kargo ücreti dahil mi?'),
 (147, N'Kutusu ve faturası var mı?'),
 (148, N'Yarın alabilirim.'),
 (149, N'Ses durumu nasıl?');

DECLARE @tid int, @not nvarchar(500);
DECLARE t_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT TeklifID, TeklifNotu FROM @tek ORDER BY TeklifID;
OPEN t_cursor;
FETCH NEXT FROM t_cursor INTO @tid, @not;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC dbo.usp_Teklifler_Guncelle
         @TeklifID = @tid, @TeklifNotu = @not;
    FETCH NEXT FROM t_cursor INTO @tid, @not;
END
CLOSE t_cursor;
DEALLOCATE t_cursor;

IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE TeklifID = 128)
   EXEC dbo.usp_Teklifler_Guncelle @TeklifID = 128, @Durum = N'KabulEdildi';
IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE TeklifID = 132)
   EXEC dbo.usp_Teklifler_Guncelle @TeklifID = 132, @Durum = N'KabulEdildi';
IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE TeklifID = 134)
   EXEC dbo.usp_Teklifler_Guncelle @TeklifID = 134, @Durum = N'KabulEdildi';
IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE TeklifID = 136)
   EXEC dbo.usp_Teklifler_Guncelle @TeklifID = 136, @Durum = N'KabulEdildi';

COMMIT TRANSACTION;

SELECT KullaniciID, Ad, Soyad, Eposta, Sehir
  FROM dbo.Kullanicilar
 WHERE KullaniciID BETWEEN 41 AND 50
 ORDER BY KullaniciID;

SELECT TeklifID, IlanID, KullaniciID, TeklifFiyati, Durum, TeklifNotu
  FROM dbo.Teklifler
 WHERE TeklifID BETWEEN 127 AND 149
 ORDER BY TeklifID;

SELECT SiparisID, IlanID, TeklifID, AliciID, SiparisTutari, OdemeDurumu, SiparisDurumu, KargoTakipNo
  FROM dbo.Siparisler
 WHERE SiparisID >= 406
 ORDER BY SiparisID;

