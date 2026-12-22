/*
================================================================================
  DOSYA   : 06_sample_data_and_tests.sql
  AMAC    : Tum ornek veriler SADECE stored procedure'lerle eklenir.
            Ardindan trigger zinciri, soft delete ve view'lar dogrulanir.
  NOT     : 01-05 scriptleri calistirilmis olmalidir. Script tekrar calistirilabilir.
================================================================================
*/
USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/*------------------------------------------------------------------------------
  0) TEMIZLIK (tekrar calistirma icin) - FK siralamasina gore siler
------------------------------------------------------------------------------*/
DELETE FROM dbo.Degerlendirmeler;
DELETE FROM dbo.Siparisler;
DELETE FROM dbo.Teklifler;

-- Ilanlar'da INSTEAD OF trigger soft delete yaptigi icin fiziksel temizlik icin devre disi birakilir
DISABLE TRIGGER dbo.TR_Ilanlar_InsteadOfDelete ON dbo.Ilanlar;
DELETE FROM dbo.Ilanlar;
ENABLE TRIGGER dbo.TR_Ilanlar_InsteadOfDelete ON dbo.Ilanlar;

DELETE FROM dbo.Kategoriler;
DELETE FROM dbo.Kullanicilar;

DBCC CHECKIDENT ('dbo.Kategoriler', RESEED, 1);
DBCC CHECKIDENT ('dbo.Kullanicilar', RESEED, 1);
DBCC CHECKIDENT ('dbo.Ilanlar', RESEED, 1);
DBCC CHECKIDENT ('dbo.Teklifler', RESEED, 1);
DBCC CHECKIDENT ('dbo.Siparisler', RESEED, 1);
DBCC CHECKIDENT ('dbo.Degerlendirmeler', RESEED, 1);
GO

/*------------------------------------------------------------------------------
  1) KATEGORILER (procedure ile)
------------------------------------------------------------------------------*/
DECLARE @Elektronik INT, @Telefon INT, @Bilgisayar INT,
        @EvYasam INT, @Moda INT, @Kitap INT;

EXEC dbo.usp_Kategoriler_Ekle N'Elektronik', NULL, N'Elektronik urunler', @Elektronik OUTPUT;
EXEC dbo.usp_Kategoriler_Ekle N'Telefon',    @Elektronik, N'Cep telefonlari', @Telefon OUTPUT;
EXEC dbo.usp_Kategoriler_Ekle N'Bilgisayar',@Elektronik, N'Dizustu ve masaustu', @Bilgisayar OUTPUT;
EXEC dbo.usp_Kategoriler_Ekle N'Ev ve Yasam',NULL, N'Ev esyalari', @EvYasam OUTPUT;
EXEC dbo.usp_Kategoriler_Ekle N'Moda',       NULL, N'Giyim ve aksesuar', @Moda OUTPUT;
EXEC dbo.usp_Kategoriler_Ekle N'Kitap',      NULL, N'Kitaplar', @Kitap OUTPUT;

/*------------------------------------------------------------------------------
  2) KULLANICILAR (procedure ile)
------------------------------------------------------------------------------*/
DECLARE @Ali INT, @Zeynep INT, @Mehmet INT, @Elif INT;

EXEC dbo.usp_Kullanicilar_Ekle @Ad=N'Ali',    @Soyad=N'Yilmaz', @Eposta=N'ali@ornek.com',    @Telefon=N'0532-000-00-01', @SifreHash=N'ornek-hash-1', @Sehir=N'İstanbul', @YeniID=@Ali OUTPUT;
EXEC dbo.usp_Kullanicilar_Ekle @Ad=N'Zeynep', @Soyad=N'Kaya',   @Eposta=N'zeynep@ornek.com', @Telefon=N'0532-000-00-02', @SifreHash=N'ornek-hash-2', @Sehir=N'Ankara',   @YeniID=@Zeynep OUTPUT;
EXEC dbo.usp_Kullanicilar_Ekle @Ad=N'Mehmet', @Soyad=N'Demir',  @Eposta=N'mehmet@ornek.com', @Telefon=N'0532-000-00-03', @SifreHash=N'ornek-hash-3', @Sehir=N'İzmir',    @YeniID=@Mehmet OUTPUT;
EXEC dbo.usp_Kullanicilar_Ekle @Ad=N'Elif',   @Soyad=N'Sahin',  @Eposta=N'elif@ornek.com',   @Telefon=N'0532-000-00-04', @SifreHash=N'ornek-hash-4', @Sehir=N'Bursa',    @YeniID=@Elif OUTPUT;

/*------------------------------------------------------------------------------
  3) ILANLAR (procedure ile) -> TR_Ilanlar_AfterUpdate calisir
------------------------------------------------------------------------------*/
DECLARE @Ilan1 INT, @Ilan2 INT, @Ilan3 INT, @Ilan4 INT, @Ilan5 INT, @Ilan6 INT;

EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Ali,    @KategoriID=@Telefon,    @Baslik=N'iPhone 12 64GB',        @Aciklama=N'Az kullanildi, kutusu var.', @Fiyat=18000, @Durum=N'Yayinda', @YeniID=@Ilan1 OUTPUT;
EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Zeynep, @KategoriID=@Bilgisayar, @Baslik=N'MacBook Air M1',        @Aciklama=N'Garantisi devam ediyor.',   @Fiyat=32000, @Durum=N'Yayinda', @YeniID=@Ilan2 OUTPUT;
EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Ali,    @KategoriID=@Kitap,      @Baslik=N'Yazilim Kitaplari Seti', @Aciklama=N'5 kitap birlikte.',        @Fiyat=450,   @Durum=N'Yayinda', @YeniID=@Ilan3 OUTPUT;
EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Zeynep, @KategoriID=@Moda,      @Baslik=N'Deri Ceket',             @Aciklama=N'M beden.',                  @Fiyat=1200,  @Durum=N'Yayinda', @YeniID=@Ilan4 OUTPUT;
EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Mehmet, @KategoriID=@Telefon,   @Baslik=N'Samsung Galaxy S21',    @Aciklama=N'Ekranda cizik yok.',        @Fiyat=15000, @Durum=N'Yayinda', @YeniID=@Ilan5 OUTPUT;
EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=@Elif,   @KategoriID=@EvYasam,   @Baslik=N'Kahve Makinesi',        @Aciklama=N'Filtreli, calisiyor.',      @Fiyat=2500,  @Durum=N'Yayinda', @YeniID=@Ilan6 OUTPUT;

/*------------------------------------------------------------------------------
  4) TEKLIFLER (procedure ile) -> TR_Teklifler_AfterInsert ilani 'Teklifli' yapar
------------------------------------------------------------------------------*/
DECLARE @Teklif1 INT, @Teklif2 INT, @Teklif3 INT, @Teklif4 INT;

EXEC dbo.usp_Teklifler_Ekle @IlanID=@Ilan1, @KullaniciID=@Mehmet, @TeklifFiyati=17000, @TeklifNotu=N'Nakit odeme.',        @YeniID=@Teklif1 OUTPUT;
EXEC dbo.usp_Teklifler_Ekle @IlanID=@Ilan1, @KullaniciID=@Elif,   @TeklifFiyati=16500, @TeklifNotu=N'Biraz pazarlik.',     @YeniID=@Teklif2 OUTPUT;
EXEC dbo.usp_Teklifler_Ekle @IlanID=@Ilan2, @KullaniciID=@Mehmet, @TeklifFiyati=30000, @TeklifNotu=N'Bu fiyata alirim.',   @YeniID=@Teklif3 OUTPUT;
EXEC dbo.usp_Teklifler_Ekle @IlanID=@Ilan5, @KullaniciID=@Ali,    @TeklifFiyati=14000, @TeklifNotu=NULL,                  @YeniID=@Teklif4 OUTPUT;

SELECT 'Teklif sonrasi ilan durumlari' AS Test;
SELECT IlanID, Baslik, Durum FROM dbo.Ilanlar WHERE IlanID IN (@Ilan1, @Ilan2) ORDER BY IlanID;

/*------------------------------------------------------------------------------
  5) TEKLIF KABUL -> TR_Teklifler_AfterUpdate SIPARIS ACAR
     -> TR_Siparisler_AfterInsert ilani 'Satildi' yapar, diger teklifi reddeder
------------------------------------------------------------------------------*/
EXEC dbo.usp_Teklifler_Guncelle @TeklifID=@Teklif1, @Durum=N'KabulEdildi', @TeklifNotu=N'Anlastik, yarim saat icinde ode.';

SELECT 'Trigger zinciri sonrasi' AS Test;
SELECT IlanID, Baslik, Durum FROM dbo.Ilanlar WHERE IlanID = @Ilan1;
SELECT TeklifID, Durum FROM dbo.Teklifler WHERE IlanID = @Ilan1 ORDER BY TeklifID;
SELECT SiparisID, IlanID, TeklifID, AliciID, SiparisTutari FROM dbo.Siparisler WHERE IlanID = @Ilan1;

/*------------------------------------------------------------------------------
  6) DOGRUDAN SIPARIS (procedure ile) -> ilan 'Satildi' olur
------------------------------------------------------------------------------*/
DECLARE @Siparis2 INT;
EXEC dbo.usp_Siparisler_Ekle
     @IlanID=@Ilan4, @TeklifID=NULL, @AliciID=@Ali,
     @SiparisTutari=1100, @OdemeDurumu=N'Odendi', @SiparisDurumu=N'TeslimEdildi',
     @KargoTakipNo=N'TK-2026-000123', @YeniID=@Siparis2 OUTPUT;

-- Guncelle procedure ornegi
EXEC dbo.usp_Siparisler_Guncelle @SiparisID=@Siparis2, @OdemeDurumu=N'Odendi', @SiparisDurumu=N'TeslimEdildi';

/*------------------------------------------------------------------------------
  7) DEGERLENDIRMELER (procedure ile)
------------------------------------------------------------------------------*/
DECLARE @Degerlendirme1 INT, @Degerlendirme2 INT, @Siparis1 INT;
SELECT @Siparis1 = SiparisID FROM dbo.Siparisler WHERE IlanID = @Ilan1;

EXEC dbo.usp_Degerlendirmeler_Ekle @SiparisID=@Siparis1, @Puan=5, @Yorum=N'Urun anlatildigi gibi, sorunsuz.', @YeniID=@Degerlendirme1 OUTPUT;
EXEC dbo.usp_Degerlendirmeler_Ekle @SiparisID=@Siparis2, @Puan=4, @Yorum=N'Kargo biraz gecikti ama urun iyi.', @YeniID=@Degerlendirme2 OUTPUT;

/*------------------------------------------------------------------------------
  8) GUNCELLEME TRIGGER'I TESTI -> GuncellenmeTarihi otomatik dolar
------------------------------------------------------------------------------*/
EXEC dbo.usp_Ilanlar_Guncelle @IlanID=@Ilan6, @KategoriID=@EvYasam,
     @Baslik=N'Kahve Makinesi (guncellendi)', @Aciklama=N'Fiyat dusuruldu.',
     @Fiyat=2350, @Durum=N'Yayinda';

SELECT 'Guncelleme trigger testi' AS Test;
SELECT IlanID, Baslik, Fiyat, GuncellenmeTarihi FROM dbo.Ilanlar WHERE IlanID = @Ilan6;

/*------------------------------------------------------------------------------
  9) SOFT DELETE TESTI -> TR_Ilanlar_InsteadOfDelete
------------------------------------------------------------------------------*/
EXEC dbo.usp_Ilanlar_Sil @IlanID=@Ilan3;

SELECT 'Soft delete testi (satir fiziksel olarak duruyor)' AS Test;
SELECT IlanID, Baslik, Durum, Silindi FROM dbo.Ilanlar WHERE IlanID = @Ilan3;
GO

/*------------------------------------------------------------------------------
  10) LISTELEME PROCEDURE'LARI ORNEKLERI
------------------------------------------------------------------------------*/
EXEC dbo.usp_Kategoriler_Listele @UstKategoriID = 1;
EXEC dbo.usp_Kullanicilar_Listele @Sehir = N'İstanbul';
EXEC dbo.usp_Ilanlar_Listele @KategoriID = 2, @Durum = N'Yayinda';
EXEC dbo.usp_Teklifler_Listele @Durum = N'Bekliyor';
EXEC dbo.usp_Siparisler_Listele;
EXEC dbo.usp_Degerlendirmeler_Listele @MinPuan = 4;
GO

/*------------------------------------------------------------------------------
  11) OZEL SORGU / VIEW DOGRULAMA
------------------------------------------------------------------------------*/
SELECT 'vw_EnPahaliIlanlar' AS Kaynak, * FROM dbo.vw_EnPahaliIlanlar;
SELECT 'vw_EnCokUrunSatinAlanMusteriler' AS Kaynak, * FROM dbo.vw_EnCokUrunSatinAlanMusteriler;
SELECT 'vw_EnCokIlanVerenSaticilar' AS Kaynak, * FROM dbo.vw_EnCokIlanVerenSaticilar;
SELECT 'vw_KategoriyeGoreUrunSayilari' AS Kaynak, * FROM dbo.vw_KategoriyeGoreUrunSayilari;
SELECT 'vw_SiparisDetaylari' AS Kaynak, * FROM dbo.vw_SiparisDetaylari;
SELECT 'vw_TeklifDetaylari' AS Kaynak, * FROM dbo.vw_TeklifDetaylari;
SELECT 'vw_SaticiDegerlendirmeOzeti' AS Kaynak, * FROM dbo.vw_SaticiDegerlendirmeOzeti;
SELECT 'vw_AylikSatisOzeti' AS Kaynak, * FROM dbo.vw_AylikSatisOzeti;
SELECT 'vw_FiyatAltindaTeklifler' AS Kaynak, * FROM dbo.vw_FiyatAltindaTeklifler;
GO

/*------------------------------------------------------------------------------
  12) ISTEGE BAGLI: SIPARIS SILME -> ilan 'Yayinda' geri doner (yorum cascade silinir)
      Asagidaki satiri yorumdan cikarip calistirabilirsin.
------------------------------------------------------------------------------*/
-- EXEC dbo.usp_Siparisler_Sil @SiparisID = 1;
-- SELECT IlanID, Durum FROM dbo.Ilanlar WHERE IlanID = 1;

PRINT N'Aşama 5 tamam: örnek veri ve testler çalıştırıldı.';
GO
