USE [IkinciElSatisDB];
GO
SET NOCOUNT ON;
GO

UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/buzdolabi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%buzdolab%' );
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/ankastre-firin.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%ankastre%' OR Baslik LIKE N'%fırın%' OR Baslik LIKE N'%firin%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/camasir-makinesi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%çamaşır%' OR Baslik LIKE N'%camasir%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/bulasik-makinesi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%bulaşık%' OR Baslik LIKE N'%bulasik%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/klima.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%klima%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/supurge.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%süpürge%' OR Baslik LIKE N'%supurge%' OR Baslik LIKE N'%dyson%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/derin-dondurucu.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%dondurucu%' OR Baslik LIKE N'%derin don%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/airfryer.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%airfryer%' OR Baslik LIKE N'%air fryer%' OR Baslik LIKE N'%fritöz%' OR Baslik LIKE N'%fritoz%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/gardrop.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%gardrop%' OR Baslik LIKE N'%gardırop%' OR Baslik LIKE N'%gardrop%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/dolap.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%dolap%' AND Baslik NOT LIKE N'%gardrop%' AND Baslik NOT LIKE N'%gardırop%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/calisma-masasi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%çalışma mas%' OR Baslik LIKE N'%calisma mas%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/yemek-masasi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%yemek mas%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/koltuk.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%koltuk%');
UPDATE dbo.Ilanlar SET GorselYolu = N'Assets/tv-unitesi.jpg' WHERE Silindi=0 AND (Baslik LIKE N'%tv ünitesi%' OR Baslik LIKE N'%tv unitesi%' OR Baslik LIKE N'%tv sehpa%');
GO

PRINT N'Urun adina gore gorsel eslestirme guncellendi.';
GO

