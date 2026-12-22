SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRANSACTION;

DECLARE @havuz TABLE
(
    Puan  INT,
    Sira  INT,
    Yorum NVARCHAR(1000)
);

INSERT INTO @havuz (Puan, Sira, Yorum) VALUES

(5, 0,  N'Ürün açıklamayla birebir aynıydı, satıcı çok ilgiliydi.'),
(5, 1,  N'Çok memnun kaldım, gözü kapalı tavsiye ederim.'),
(5, 2,  N'Kargo çok hızlı geldi, paketleme özenliydi.'),
(5, 3,  N'Ürün sıfır gibiydi, iletişim çok rahattı.'),
(5, 4,  N'Beklentimin üzerinde bir alışveriş oldu, teşekkürler.'),
(5, 5,  N'Satıcı hemen dönüş yaptı, her şey kusursuzdu.'),
(5, 6,  N'Fiyatına göre gerçekten çok iyi bir ürün, memnunum.'),
(5, 7,  N'İlan açıklaması doğruydu, sorunsuz teslim aldım.'),
(5, 8,  N'Kalitesi fotoğraflarda göründüğünden bile iyi çıktı.'),
(5, 9,  N'Alışveriş boyunca hiçbir sorun yaşamadım, tavsiye ederim.'),
(5, 10, N'Ürün temiz ve bakımlıydı, satıcıya teşekkür ederim.'),
(5, 11, N'Aynı gün teslim aldım, her şey anlatıldığı gibiydi.'),
(5, 12, N'Paketleme çok sağlamdı, üründe tek bir çizik bile yoktu.'),
(5, 13, N'Satıcı çok nazik ve yardımseverdi, tekrar alışveriş yaparım.'),
(5, 14, N'Ürün eksiksiz geldi, fiyatı da çok uygundu.'),
(5, 15, N'Gerçekten güvenilir bir satıcı, gönül rahatlığıyla alabilirsiniz.'),

(4, 0,  N'Ürün güzel, ufak bir kullanım izi vardı ama sorun değil.'),
(4, 1,  N'Kargo birkaç gün gecikti, yine de ürün beklendiği gibi.'),
(4, 2,  N'Genel olarak memnunum; paketleme biraz daha özenli olabilirdi.'),
(4, 3,  N'Fiyat/performans olarak iyi, satıcı ilgiliydi.'),
(4, 4,  N'Ürün açıklamasıyla uyumlu, ufak tefek çizikler dışında temiz.'),
(4, 5,  N'Teslimat biraz uzun sürdü ama ürün sağlam ulaştı.'),
(4, 6,  N'İletişim iyiydi, ürün de güzel; tavsiye ederim.'),
(4, 7,  N'Beklediğimden biraz küçük çıktı ama kalitesi iyi.'),
(4, 8,  N'Kullanılmış olmasına rağmen gayet iyi durumda, memnun kaldım.'),
(4, 9,  N'Satıcı yardımcı oldu, ürün de açıklamadaki gibiydi.'),
(4, 10, N'Ürün iyi durumda geldi, kargo biraz geç kaldı.'),
(4, 11, N'Fiyatına göre güzel bir alışverişti, teşekkürler.'),
(4, 12, N'Açıklamada olmayan küçük bir kusur vardı ama rahatsız etmedi.'),
(4, 13, N'Ürün çalışıyor ve temiz, sadece teslimat biraz gecikti.'),
(4, 14, N'Satıcıyla iletişim rahattı, ürün beklentimi büyük ölçüde karşıladı.'),
(4, 15, N'Göründüğü gibi geldi, ufak bir iz var ama fiyatına değer.'),

(3, 0,  N'Ürün ortalama, idare eder seviyede.'),
(3, 1,  N'Fiyatına göre kabul edilebilir ama daha iyisini beklerdim.'),
(3, 2,  N'Kargo geç geldi, ürünün kozmetik durumu biraz yıpranmıştı.'),
(3, 3,  N'İş görür ama açıklamada daha net olunabilirdi.'),
(3, 4,  N'Satıcıyla iletişim biraz yavaştı, ürün yine de elimde.'),
(3, 5,  N'Beklediğim kadar iyi değil ama kullanılabilir durumda.'),
(3, 6,  N'Eksikleri var, yine de fiyatı uygun olduğu için kabul.'),
(3, 7,  N'Paketleme özensizdi, üründe hafif hasar vardı.'),
(3, 8,  N'İdare eder, acil ihtiyaç için tercih edilebilir.'),
(3, 9,  N'Ürün çalışıyor ama kozmetik olarak yorulmuş.');

DECLARE @harita TABLE
(
    DegerlendirmeID INT PRIMARY KEY,
    YeniYorum       NVARCHAR(1000) NOT NULL
);

;WITH Demo AS
(
    SELECT d.DegerlendirmeID, d.Puan,
           ROW_NUMBER() OVER (PARTITION BY d.Puan ORDER BY d.DegerlendirmeID) - 1 AS Sira
    FROM dbo.Degerlendirmeler AS d
    WHERE d.Yorum LIKE N'%Demo%'
),
Havuz AS
(
    SELECT Puan, Sira, Yorum,
           COUNT(*) OVER (PARTITION BY Puan) AS Adet
    FROM @havuz
)
INSERT INTO @harita (DegerlendirmeID, YeniYorum)
SELECT d.DegerlendirmeID,
       COALESCE(h.Yorum, N'Ürün açıklamasındaki gibiydi, alışverişten memnun kaldım.')
FROM Demo AS d
LEFT JOIN Havuz AS h
       ON h.Puan = d.Puan
      AND h.Sira = d.Sira % h.Adet;

DECLARE @did INT, @puan INT, @yorum NVARCHAR(1000);
DECLARE d_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT h.DegerlendirmeID, d.Puan, h.YeniYorum
    FROM @harita AS h
    JOIN dbo.Degerlendirmeler AS d ON d.DegerlendirmeID = h.DegerlendirmeID
    ORDER BY h.DegerlendirmeID;

OPEN d_cursor;
FETCH NEXT FROM d_cursor INTO @did, @puan, @yorum;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC dbo.usp_Degerlendirmeler_Guncelle
         @DegerlendirmeID = @did,
         @Puan = @puan,
         @Yorum = @yorum;

    FETCH NEXT FROM d_cursor INTO @did, @puan, @yorum;
END
CLOSE d_cursor;
DEALLOCATE d_cursor;

COMMIT TRANSACTION;

SELECT COUNT(*) AS KalanDemoYorumu
FROM dbo.Degerlendirmeler
WHERE Yorum LIKE N'%Demo%';

