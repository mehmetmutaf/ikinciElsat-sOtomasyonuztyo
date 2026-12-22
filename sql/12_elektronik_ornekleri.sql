USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

/* Elektronik kategorisi (KategoriID=2) için farklı markalardan örnek ilanlar */
DECLARE @y INT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Sony WH-1000XM5 Kablosuz Kulaklık')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=2,  @KategoriID=2, @Baslik=N'Sony WH-1000XM5 Kablosuz Kulaklık', @Aciklama=N'Gürültü engelleme çok iyi, kutulu. Siyah.', @Fiyat=12500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Apple Watch Series 9 45mm')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=15, @KategoriID=2, @Baslik=N'Apple Watch Series 9 45mm', @Aciklama=N'Gece yarısı renk, kayış + şarj kablosu var.', @Fiyat=14800, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'JBL Flip 6 Bluetooth Hoparlör')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=4,  @KategoriID=2, @Baslik=N'JBL Flip 6 Bluetooth Hoparlör', @Aciklama=N'Su geçirmez, temiz ses. Mavi.', @Fiyat=4200, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Canon EOS M50 Mirrorless Fotoğraf Makinesi')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=10, @KategoriID=2, @Baslik=N'Canon EOS M50 Mirrorless Fotoğraf Makinesi', @Aciklama=N'18-45mm lens dahil, az çekim yapılmış.', @Fiyat=23500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Logitech MX Master 3S Mouse')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=11, @KategoriID=2, @Baslik=N'Logitech MX Master 3S Mouse', @Aciklama=N'Sessiz tıklama, ergonomik. Kutusu var.', @Fiyat=3900, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Anker 20000mAh Powerbank')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=12, @KategoriID=2, @Baslik=N'Anker 20000mAh Powerbank', @Aciklama=N'Hızlı şarj destekli, 2 kez kullanıldı.', @Fiyat=1650, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'PlayStation 5 Slim 1TB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=5,  @KategoriID=2, @Baslik=N'PlayStation 5 Slim 1TB', @Aciklama=N'2 kol + 3 oyun hediye. Bursa.', @Fiyat=28500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Xiaomi Mi Band 8 Akıllı Bileklik')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=13, @KategoriID=2, @Baslik=N'Xiaomi Mi Band 8 Akıllı Bileklik', @Aciklama=N'Siyah, kutulu. Pil durumu çok iyi.', @Fiyat=1400, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'GoPro Hero 12 Black Aksiyon Kamera')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=14, @KategoriID=2, @Baslik=N'GoPro Hero 12 Black Aksiyon Kamera', @Aciklama=N'Aksesuarlarıyla birlikte. Az kullanıldı.', @Fiyat=16900, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Samsung Galaxy Tab S9 FE 128GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=3,  @KategoriID=2, @Baslik=N'Samsung Galaxy Tab S9 FE 128GB', @Aciklama=N'Gri, S-Pen dahil. Ankara.', @Fiyat=15800, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Huawei Watch GT 4 46mm')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=16, @KategoriID=2, @Baslik=N'Huawei Watch GT 4 46mm', @Aciklama=N'Yeşil kayış, garantisi devam ediyor.', @Fiyat=7200, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Epson EcoTank L3250 Yazıcı-Tarayıcı')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=17, @KategoriID=2, @Baslik=N'Epson EcoTank L3250 Yazıcı-Tarayıcı', @Aciklama=N'Wi-Fi, tanklı sistem. Ev/ofis için.', @Fiyat=6900, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
GO

PRINT N'Elektronik ornek ilanlar eklendi.';
GO
