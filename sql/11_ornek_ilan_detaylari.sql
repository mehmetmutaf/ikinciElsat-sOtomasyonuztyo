USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO
-- Güvenli güncelleme: sadece silinmemiş ilanlar
-- Telefonlar
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=6  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=6,  @KategoriID=3, @Baslik=N'Samsung Galaxy S23 Ultra 256GB', @Aciklama=N'Siyah, kutulu, faturali. Pil %92, çiziksiz.', @Fiyat=34500, @Durum=N'Teklifli', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=2  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=2,  @KategoriID=3, @Baslik=N'iPhone 12 64GB', @Aciklama=N'Mavi, kutusu var. Batarya %86.', @Fiyat=18000, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=16 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=16, @KategoriID=3, @Baslik=N'iPhone 17 Pro Max 256GB', @Aciklama=N'Sıfır ayarında, garantili. Kozmik turuncu.', @Fiyat=92000, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=21 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=21, @KategoriID=3, @Baslik=N'iPhone X 64GB', @Aciklama=N'Gümüş, ekran değişmedi. Günlük kullanım için ideal.', @Fiyat=7200, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=28 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=28, @KategoriID=3, @Baslik=N'Xiaomi Redmi Note 13 Pro 256GB', @Aciklama=N'Siyah, 2 aylık. Kutu fatura tam.', @Fiyat=13500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=33 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=33, @KategoriID=3, @Baslik=N'Samsung Galaxy A54 128GB', @Aciklama=N'Beyaz, temiz cihaz. Kılıf + şarj aleti verilecek.', @Fiyat=11800, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=40 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=40, @KategoriID=3, @Baslik=N'iPhone 13 128GB', @Aciklama=N'Yıldız ışığı, pil %89. Yurtiçi.', @Fiyat=24500, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=46 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=46, @KategoriID=3, @Baslik=N'Xiaomi 14 512GB', @Aciklama=N'Siyah, Leica kameralı. Çok temiz.', @Fiyat=39000, @Durum=N'Teklifli', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=51 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=51, @KategoriID=3, @Baslik=N'Redmi 12 128GB', @Aciklama=N'Mavi, az kullanıldı. Öğrenci için uygun.', @Fiyat=6500, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=58 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=58, @KategoriID=3, @Baslik=N'Samsung Galaxy S24 256GB', @Aciklama=N'Oniks siyah, garantisi devam ediyor.', @Fiyat=42000, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=63 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=63, @KategoriID=3, @Baslik=N'iPhone 15 Pro 128GB', @Aciklama=N'Natural titanium, çiziksiz.', @Fiyat=56000, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=70 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=70, @KategoriID=3, @Baslik=N'Poco X6 Pro 512GB', @Aciklama=N'Sarı, oyun performansı çok iyi. Kutu tam.', @Fiyat=16500, @Durum=N'Yayinda', @FirsatMi=0;

-- Laptoplar
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=3  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=3,  @KategoriID=4, @Baslik=N'MacBook Air M1 8/256', @Aciklama=N'Uzay grisi, batarya döngüsü düşük.', @Fiyat=32000, @Durum=N'Teklifli', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=11 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=11, @KategoriID=4, @Baslik=N'Lenovo IdeaPad 3 i5 11. Nesil', @Aciklama=N'8GB RAM 512GB SSD. Ofis/okul için uygun.', @Fiyat=18500, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=18 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=18, @KategoriID=4, @Baslik=N'HP Pavilion 15 Ryzen 5', @Aciklama=N'16GB RAM, 512GB SSD. Temiz.', @Fiyat=21000, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=23 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=23, @KategoriID=4, @Baslik=N'Asus TUF Gaming RTX 3050', @Aciklama=N'i5 12. Nesil, 16GB RAM. Oyun bilgisayarı.', @Fiyat=34500, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=30 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=30, @KategoriID=4, @Baslik=N'Dell Inspiron 14 i7', @Aciklama=N'İnce kasa, taşınabilir. 16GB RAM.', @Fiyat=27500, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=35 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=35, @KategoriID=4, @Baslik=N'MacBook Pro 14 M2 Pro', @Aciklama=N'16GB/512GB. Çok az kullanıldı.', @Fiyat=62000, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=41 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=41, @KategoriID=4, @Baslik=N'Acer Aspire 5 i5', @Aciklama=N'8GB RAM 256GB SSD. Günlük kullanım.', @Fiyat=15900, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=48 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=48, @KategoriID=4, @Baslik=N'MSI Modern 15 i7', @Aciklama=N'16GB RAM, iş ve okul için uygun.', @Fiyat=28900, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=53 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=53, @KategoriID=4, @Baslik=N'Lenovo LOQ Gaming RTX 4050', @Aciklama=N'Ryzen 5, 16GB RAM. Garantili.', @Fiyat=36500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=60 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=60, @KategoriID=4, @Baslik=N'HP Victus 16 RTX 4060', @Aciklama=N'Oyun ve tasarım için güçlü makine.', @Fiyat=44500, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=65 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=65, @KategoriID=4, @Baslik=N'Asus ZenBook 14 OLED', @Aciklama=N'Hafif, OLED ekran. Taşınabilir.', @Fiyat=33500, @Durum=N'Yayinda', @FirsatMi=0;

-- Beyaz eşyalar (kategori 13)
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=14 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=14, @KategoriID=13, @Baslik=N'Beko No Frost Buzdolabı 540L', @Aciklama=N'Çift kapılı, temiz. Taşınma nedeniyle satılık.', @Fiyat=14500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=19 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=19, @KategoriID=13, @Baslik=N'Bosch 9 kg Çamaşır Makinesi', @Aciklama=N'Sessiz çalışır, 3 yıllık.', @Fiyat=12800, @Durum=N'Teklifli', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=26 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=26, @KategoriID=13, @Baslik=N'Arçelik 4 Programlı Bulaşık Makinesi', @Aciklama=N'Gümüş gri, sorunsuz.', @Fiyat=9800, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=31 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=31, @KategoriID=13, @Baslik=N'Vestel Ankastre Fırın', @Aciklama=N'Dijital ekran, az kullanıldı.', @Fiyat=7600, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=56 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=56, @KategoriID=13, @Baslik=N'Samsung Çift Kapılı Buzdolabı', @Aciklama=N'Gri, no-frost. Sorunsuz.', @Fiyat=17800, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=61 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=61, @KategoriID=13, @Baslik=N'LG Inverter Klima 18000 BTU', @Aciklama=N'A++ enerji, 1 sezon kullanıldı.', @Fiyat=23500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=68 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=68, @KategoriID=13, @Baslik=N'Regal 5 Programlı Bulaşık Makinesi', @Aciklama=N'Beyaz, dar alan için uygun.', @Fiyat=7200, @Durum=N'Yayinda', @FirsatMi=0;

-- Televizyon (kategori 12)
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=38 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=38, @KategoriID=12, @Baslik=N'LG 55 inç 4K Smart TV', @Aciklama=N'WebOS, sihirli kumanda dahil.', @Fiyat=19500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=44 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=44, @KategoriID=12, @Baslik=N'Samsung 50 inç Crystal UHD TV', @Aciklama=N'4K, kutusu yok ama temiz.', @Fiyat=16800, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=49 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=49, @KategoriID=12, @Baslik=N'Philips 43 inç Android TV', @Aciklama=N'Full HD, yatak odası için ideal.', @Fiyat=8200, @Durum=N'Yayinda', @FirsatMi=0;

-- Ev eşyaları / Mobilya
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=7  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=7,  @KategoriID=5, @Baslik=N'Philips Airfryer XXL', @Aciklama=N'Az kullanıldı, tüm aparatları var.', @Fiyat=5200, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=12 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=12, @KategoriID=14, @Baslik=N'IKEA 3 Kapaklı Gardırop (Dolap)', @Aciklama=N'Beyaz, temiz. Sökülmüş halde.', @Fiyat=6500, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=17 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=17, @KategoriID=14, @Baslik=N'Çalışma Masası + Sandalye Seti', @Aciklama=N'Ceviz kaplama, ev ofisi için.', @Fiyat=4200, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=24 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=24, @KategoriID=5, @Baslik=N'Dyson V11 Şarjlı Süpürge', @Aciklama=N'Şarjlı dikey süpürge, batarya iyi.', @Fiyat=11800, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=29 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=29, @KategoriID=14, @Baslik=N'2 Kapaklı Sürgülü Dolap', @Aciklama=N'Meşe rengi, aynalı.', @Fiyat=8900, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=36 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=36, @KategoriID=5, @Baslik=N'Tefal Tost Makinesi', @Aciklama=N'Izgara özellikli, az kullanıldı.', @Fiyat=1800, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=42 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=42, @KategoriID=14, @Baslik=N'TV Ünitesi (Ahşap)', @Aciklama=N'120 cm, sağlam durumda.', @Fiyat=3200, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=47 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=47, @KategoriID=14, @Baslik=N'Kitaplık / Raf Ünitesi', @Aciklama=N'5 raflı, beyaz.', @Fiyat=2100, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=54 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=54, @KategoriID=14, @Baslik=N'Çekyat Kanepe', @Aciklama=N'Gri kumaş, yatak olur.', @Fiyat=7500, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=59 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=59, @KategoriID=5, @Baslik=N'Vestel Mikrodalga Fırın', @Aciklama=N'Dijital, 20 litre.', @Fiyat=2600, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=66 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=66, @KategoriID=14, @Baslik=N'Tek Kişilik Baza + Başlık', @Aciklama=N'Temiz, depolama alanlı.', @Fiyat=5800, @Durum=N'Yayinda', @FirsatMi=0;

-- Kitap setleri
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=4  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=4,  @KategoriID=7, @Baslik=N'Yazılım Geliştirme Kitap Seti (5 kitap)', @Aciklama=N'Clean Code, Design Patterns vb. temiz.', @Fiyat=850, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=13 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=13, @KategoriID=7, @Baslik=N'Tarih Kitap Seti (Osmanlı / Cumhuriyet)', @Aciklama=N'10 kitaplık set, iyi durumda.', @Fiyat=900, @Durum=N'Teklifli', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=20 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=20, @KategoriID=7, @Baslik=N'YKS Matematik Soru Bankası Seti', @Aciklama=N'3 kaynak, az karalanmış.', @Fiyat=550, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=25 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=25, @KategoriID=7, @Baslik=N'KPSS Coğrafya + Tarih Seti', @Aciklama=N'Güncel baskı, notlar temiz.', @Fiyat=700, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=32 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=32, @KategoriID=7, @Baslik=N'İngilizce Eğitim Seti (Oxford A1-B2)', @Aciklama=N'Seviye kitapları + çalışma kitabı.', @Fiyat=950, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=37 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=37, @KategoriID=7, @Baslik=N'Roman Seti (Dünya Klasikleri 12 kitap)', @Aciklama=N'Dostoyevski, Kafka, Orwell vb.', @Fiyat=1200, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=43 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=43, @KategoriID=7, @Baslik=N'TYT Türkçe Paragraf Soru Bankası Seti', @Aciklama=N'2 farklı yayın, yeni baskı.', @Fiyat=400, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=50 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=50, @KategoriID=7, @Baslik=N'Üniversite Matematik (Kalkülüs) Seti', @Aciklama=N'Mühendislik öğrencileri için.', @Fiyat=650, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=55 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=55, @KategoriID=7, @Baslik=N'Çocuk Eğitici Hikaye Seti (15 kitap)', @Aciklama=N'Renkli, 6-10 yaş.', @Fiyat=500, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=62 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=62, @KategoriID=7, @Baslik=N'KPSS Genel Kültür Seti', @Aciklama=N'Tarih, coğrafya, vatandaşlık.', @Fiyat=800, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=67 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=67, @KategoriID=7, @Baslik=N'İngilizce Roman Seti (Intermediate)', @Aciklama=N'5 kitap, dil pratiği için.', @Fiyat=600, @Durum=N'Yayinda', @FirsatMi=0;

-- Kıyafet
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=5  AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=5,  @KategoriID=6, @Baslik=N'Zara Deri Ceket (M beden)', @Aciklama=N'Siyah, 1 sezon giyildi.', @Fiyat=1200, @Durum=N'Satildi', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=15 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=15, @KategoriID=6, @Baslik=N'Nike Air Force 1 Ayakkabı (42)', @Aciklama=N'Orijinal, kutulu.', @Fiyat=2800, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=22 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=22, @KategoriID=6, @Baslik=N'Mavi Jean Mont (L beden)', @Aciklama=N'Erkek, çok az kullanıldı.', @Fiyat=950, @Durum=N'Teklifli', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=27 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=27, @KategoriID=6, @Baslik=N'Polo Ralph Lauren Sweatshirt (M)', @Aciklama=N'Gri, orijinal.', @Fiyat=1950, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=34 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=34, @KategoriID=6, @Baslik=N'Adidas Eşofman Takımı (L)', @Aciklama=N'Siyah, spor kullanımına uygun.', @Fiyat=1100, @Durum=N'Yayinda', @FirsatMi=1;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=39 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=39, @KategoriID=6, @Baslik=N'Bershka Kaban (S beden)', @Aciklama=N'Krem renk, sezonluk.', @Fiyat=850, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=45 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=45, @KategoriID=6, @Baslik=N'LC Waikiki Erkek Gömlek Seti (3 adet)', @Aciklama=N'M beden, temiz.', @Fiyat=700, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=52 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=52, @KategoriID=6, @Baslik=N'Puma Spor Ayakkabı (41)', @Aciklama=N'Beyaz, az giyildi.', @Fiyat=1600, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=57 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=57, @KategoriID=6, @Baslik=N'Koton Kadın Trençkot (M)', @Aciklama=N'Bej, çok temiz.', @Fiyat=1350, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=64 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=64, @KategoriID=6, @Baslik=N'New Balance 530 Ayakkabı (43)', @Aciklama=N'Gri-beyaz, orijinal kutulu.', @Fiyat=3200, @Durum=N'Yayinda', @FirsatMi=0;
IF EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE IlanID=69 AND Silindi=0)  EXEC dbo.usp_Ilanlar_Guncelle @IlanID=69, @KategoriID=6, @Baslik=N'Defacto Basic Tişört Paketi (5 adet)', @Aciklama=N'L beden, yeni gibi.', @Fiyat=450, @Durum=N'Yayinda', @FirsatMi=0;
GO

-- Yeni ilanlar (sadece yoksa)
DECLARE @y INT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'iPhone 16 Pro 256GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=2,  @KategoriID=3, @Baslik=N'iPhone 16 Pro 256GB', @Aciklama=N'Çöl titanyum, 6 aylık. Fatura kutu tam.', @Fiyat=68500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Samsung Galaxy S22 128GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=10, @KategoriID=3, @Baslik=N'Samsung Galaxy S22 128GB', @Aciklama=N'Yeşil, iyi durumda. Ankara içi elden.', @Fiyat=16500, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Xiaomi Redmi Note 12 128GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=11, @KategoriID=3, @Baslik=N'Xiaomi Redmi Note 12 128GB', @Aciklama=N'Gri, kutulu. Uygun fiyatlı.', @Fiyat=7800, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'iPhone 11 128GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=4,  @KategoriID=3, @Baslik=N'iPhone 11 128GB', @Aciklama=N'Siyah, pil %84. İzmir.', @Fiyat=13500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Redmi Note 13 256GB')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=13, @KategoriID=3, @Baslik=N'Redmi Note 13 256GB', @Aciklama=N'Mavi, sıfır ayarında. Antalya.', @Fiyat=11200, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

-- Beyaz eşya
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Arçelik Inverter Klima 12000 BTU')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=4,  @KategoriID=13, @Baslik=N'Arçelik Inverter Klima 12000 BTU', @Aciklama=N'Isıtma/soğutma, montaj hariç. İzmir.', @Fiyat=18500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Siemens Solo Ankastre Fırın')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=5,  @KategoriID=13, @Baslik=N'Siemens Solo Ankastre Fırın', @Aciklama=N'Inox, az kullanıldı. Bursa.', @Fiyat=11200, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Profilo 7 kg Çamaşır Makinesi')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=12, @KategoriID=13, @Baslik=N'Profilo 7 kg Çamaşır Makinesi', @Aciklama=N'Çalışır durumda, taşınmadan dolayı satılık.', @Fiyat=6900, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Altus Derin Dondurucu 6 Çekmeceli')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=13, @KategoriID=13, @Baslik=N'Altus Derin Dondurucu 6 Çekmeceli', @Aciklama=N'Az kullanıldı, Antalya.', @Fiyat=8400, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Beko 3 Programlı Bulaşık Makinesi')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=2,  @KategoriID=13, @Baslik=N'Beko 3 Programlı Bulaşık Makinesi', @Aciklama=N'Beyaz, 2 yıllık. İstanbul.', @Fiyat=7900, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Bosch Solo Buzdolabı')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=3,  @KategoriID=13, @Baslik=N'Bosch Solo Buzdolabı', @Aciklama=N'Geniş hacim, sessiz motor. Ankara.', @Fiyat=13200, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

-- Televizyon
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Sony Bravia 65 inç 4K Google TV')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=14, @KategoriID=12, @Baslik=N'Sony Bravia 65 inç 4K Google TV', @Aciklama=N'Mükemmel görüntü, ses sistemi güçlü.', @Fiyat=34500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'TCL 55 inç QLED 4K TV')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=3,  @KategoriID=12, @Baslik=N'TCL 55 inç QLED 4K TV', @Aciklama=N'2 yaşında, sorunsuz. Ankara.', @Fiyat=15900, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Vestel 32 inç LED TV')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=15, @KategoriID=12, @Baslik=N'Vestel 32 inç LED TV', @Aciklama=N'Mutfak/oda için uygun. İstanbul.', @Fiyat=3900, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'LG 43 inç Full HD Smart TV')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=5,  @KategoriID=12, @Baslik=N'LG 43 inç Full HD Smart TV', @Aciklama=N'Temiz, kumandası var. Bursa.', @Fiyat=7400, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

-- Mobilya / Ev eşyaları
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'L Koltuk Takımı (Gri)')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=16, @KategoriID=14, @Baslik=N'L Koltuk Takımı (Gri)', @Aciklama=N'Yıkanabilir kılıf, 2 yıllık. Ankara.', @Fiyat=22500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Yemek Masası 6 Kişilik')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=17, @KategoriID=14, @Baslik=N'Yemek Masası 6 Kişilik', @Aciklama=N'Masa + 6 sandalye. İzmir.', @Fiyat=9800, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Karaca Kahve Makinesi')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=2,  @KategoriID=5, @Baslik=N'Karaca Kahve Makinesi', @Aciklama=N'Türk kahvesi makinesi, kutulu.', @Fiyat=2400, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Fakir Dik Süpürge')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=5,  @KategoriID=5, @Baslik=N'Fakir Dik Süpürge', @Aciklama=N'Kablolu, güçlü çekim. Bursa.', @Fiyat=1800, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

-- Laptop
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Casper Excalibur G770 RTX 4060')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=13, @KategoriID=4, @Baslik=N'Casper Excalibur G770 RTX 4060', @Aciklama=N'Oyun laptopu, 16GB RAM 1TB SSD.', @Fiyat=48500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Huawei MateBook D15 i5')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=14, @KategoriID=4, @Baslik=N'Huawei MateBook D15 i5', @Aciklama=N'İnce ve hafif, ofis için ideal. Antalya.', @Fiyat=16900, @Durum=N'Yayinda', @FirsatMi=1, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'MacBook Air M2 8/256')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=2,  @KategoriID=4, @Baslik=N'MacBook Air M2 8/256', @Aciklama=N'Gece yarısı, 12 döngü. İstanbul.', @Fiyat=39500, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;

-- Kitap
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'TYT-AYT Geometri Soru Bankası Seti')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=10, @KategoriID=7, @Baslik=N'TYT-AYT Geometri Soru Bankası Seti', @Aciklama=N'2 kitap, temiz.', @Fiyat=450, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Çocuk Hikaye Seti (20 kitap)')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=11, @KategoriID=7, @Baslik=N'Çocuk Hikaye Seti (20 kitap)', @Aciklama=N'İlkokul seviyesi, renkli baskı.', @Fiyat=600, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
IF NOT EXISTS (SELECT 1 FROM dbo.Ilanlar WHERE Baslik=N'Felsefe Kitap Seti (8 kitap)')
    EXEC dbo.usp_Ilanlar_Ekle @KullaniciID=12, @KategoriID=7, @Baslik=N'Felsefe Kitap Seti (8 kitap)', @Aciklama=N'Platon, Nietzsche, Kant seçkiler.', @Fiyat=750, @Durum=N'Yayinda', @FirsatMi=0, @YeniID=@y OUTPUT;
GO

PRINT N'Ornek ilanlar guncellendi/eklendi.';
GO
