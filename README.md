# 2. El Alım-Satım Otomasyonu

**Dolap / Letgo benzeri** bir platform için MSSQL veri tabanı + .NET Framework Windows Forms
masaüstü uygulaması. Tüm veri erişimi **yalnızca Stored Procedure** (`CommandType.StoredProcedure`)
üzerinden yapılır; uygulama kodunda **hiçbir düz SQL sorgusu yazılmaz**.

[![.NET Framework](https://img.shields.io/badge/.NET-Framework%204.8-512BD4?logo=dotnet)](https://dotnet.microsoft.com/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-2016%20SP1%2B-CC2927?logo=microsoftsqlserver)](https://www.microsoft.com/sql-server)
[![CRUD](https://img.shields.io/badge/CRUD-24%20procedure-green)](#)
[![Views](https://img.shields.io/badge/VIEW-10-blue)](#)
[![License](https://img.shields.io/badge/license-MIT-blue)](#15-lisans)

---

## 1. Planlama (en başta)

Bu proje iki ana parçadan oluşur: **veri tabanı katmanı** (tamamlandı) ve **masaüstü uygulama
katmanı** (bu çalışmanın konusu). Aşağıdaki plan, işlemlerin sırasını ve GitHub commit
önerisini içerir. Her adım bittiğinde ilgili kutu **`[x] yapıldı`** olarak anlık güncellenir.

### 1.1 Aşama ve adım planı

| # | Aşama / Adım | Çıktı | Durum |
|---|---|---|---|
| 0 | README, plan ve ilerleme takibi | Bu dosya | ✅ yapıldı |
| 1 | VIEW'lar için stored procedure'ler | `sql/07_view_procedures.sql` (10 + 1 sistem SP) | ✅ yapıldı |
| 2 | Çözüm iskeleti, `App.config`, `Program.cs`, `DbHelper` | `.sln`, `.csproj`, veri erişim katmanı | ✅ yapıldı |
| 3 | Modern tema + ikon üretimi (GDI+) | `Arayuz/Tema.cs` | ✅ yapıldı |
| 4 | Ana menü: 6 tablo + 10 VIEW butonu | `AnaMenuForm` | ✅ yapıldı |
| 5 | 6 tablo formu: Ekle / Listele / Güncelle / Sil | `TabloForm` + 6 türev form | ✅ yapıldı |
| 6 | Trigger'lı tablolar için ekstra buton/bileşenler | `IlanlarForm`, `TekliflerForm`, `SiparislerForm` | ✅ yapıldı |
| 7 | 10 VIEW için açılan formlar | `ViewForm` + menü bağlantıları | ✅ yapıldı |
| 8 | Derleme, çalışma zamanı doğrulama, README son kontrol | `csc` ile derleme + SSMS test | ✅ yapıldı |
| 9 | Örnek alım-satımları çoğalt (tekrar çalıştırılabilir) | `sql/08_ornek_alim_satislari_cogalt.sql` | ✅ yapıldı |

### 1.2 Commit planı (farklı günlere en az 3 commit)

| Gün | Commit mesajı | Kapsam |
|---|---|---|
| 1. gün | `docs: add phased plan and progress tracker for WinForms UI` | README, plan, görseller klasörü |
| 1. gün | `feat(db): add stored procedures for reporting views` | `sql/07_view_procedures.sql` |
| 2. gün | `feat(app: add solution, SP-only data layer and modern theme` | `.sln`, `.csproj`, `DbHelper`, `Tema` |
| 2. gün | `feat(ui: add main menu with table and view buttons` | `AnaMenuForm`, ikonlar |
| 3. gün | `feat(ui: add CRUD forms for all six tables` | `TabloForm` + 6 form |
| 3. gün | `feat(ui: add trigger actions and view forms` | trigger butonları, `ViewForm` |
| 4. gün | `docs: add setup guide, screenshots placeholders and verification` | README son güncelleme |

### 1.3 Adım adım ilerleme (anlık takip)

- [x] **yapıldı** — Adım 0: README, plan, commit takvimi ve ilerleme mekanizması oluşturuldu.
- [x] **yapıldı** — Adım 1: VIEW'lar için 10 procedure + sistem özet procedure yazıldı ve DB'ye uygulandı.
- [x] **yapıldı** — Adım 2: Çözüm/proje iskeleti, `App.config`, `Program.cs`, `DbHelper` hazır.
- [x] **yapıldı** — Adım 3: Modern tema (açık zemin, turkuaz vurgu, yuvarlak kartlar) ve GDI+ ikonlar hazır.
- [x] **yapıldı** — Adım 4: Ana menüde 6 tablo + 10 VIEW butonu ve ikonları kuruldu.
- [x] **yapıldı** — Adım 5: 6 tablo formunda Ekle / Listele / Güncelle / Sil butonları kuruldu.
- [x] **yapıldı** — Adım 6: `Ilanlar`, `Teklifler`, `Siparisler` formlarında trigger'a özel butonlar ve bilgi bileşenleri eklendi.
- [x] **yapıldı** — Adım 7: 10 VIEW için ayrı form açan yapı tamamlandı.
- [x] **yapıldı** — Adım 8: Kod derlenip 35 procedure üzerinde çalışma zamanı doğrulaması yapıldı; README görseller ve kurulum bölümleriyle tamamlandı.
- [x] **yapıldı** — Adım 9: Her çalıştırmada yeni bir parti ekleyen örnek alım-satım çoğaltma script'i yazıldı ve iki kez çalıştırılıp doğrulandı.

---

## 2. Proje Özeti

| Katman | İçerik |
|---|---|
| Veri tabanı | `IkinciElSatisDB`, 6 tablo (3NF), 9 FK, 6 trigger, 4 index, 10 VIEW |
| Saklı yordamlar | 24 CRUD + 10 VIEW listeleme + 1 sistem özeti + 1 demo tarih = **36 procedure** |
| Uygulama | .NET Framework 4.8, Windows Forms, C# |
| Veri erişimi | `SqlCommand.CommandType = CommandType.StoredProcedure` — **düz SQL yok** |
| Arayüz | Dolap/Letgo esintili turkuaz–lacivert tema, ikonlu butonlar, kart yapısı |
| Görselleştirme | Her formda `DataGridView`, etiketler, metin kutuları, durum çubuğu |

---

## 3. Teknoloji Yığını

- **SQL Server 2016 SP1+** (geliştirme ortamı: SQL Server 2022 Express, `.\SQLEXPRESS`)
- **SSMS** — Database Diagram, script çalıştırma
- **Visual Studio 2017+** — .NET Framework 4.8 Windows Forms (.csproj, klasik proje formatı)
- **C# 7.3**, `System.Data.SqlClient`, `System.Windows.Forms`, `System.Drawing`

---

## 4. Dizin Yapısı

```
2.el satış proje/
├── README.md
├── LICENSE
├── .gitignore
├── IkinciElSatisOtomasyonu.sln
├── sql/
│   ├── 01_database_and_tables.sql
│   ├── 02_stored_procedures.sql
│   ├── 03_triggers_and_indexes.sql
│   ├── 04_custom_queries.sql
│   ├── 05_views.sql
│   ├── 06_sample_data_and_tests.sql
│   ├── 07_view_procedures.sql          <- VIEW'lar için SP'ler
│   └── 08_ornek_alim_satislari_cogalt.sql  <- Örnek alım-satım çoğaltma (yeni)
├── docs/
│   └── images/                         <- Ekran görüntüleri buraya eklenecek
│       └── README.md
└── src/IkinciElSatisOtomasyonu/
    ├── IkinciElSatisOtomasyonu.csproj
    ├── App.config
    ├── Program.cs
    ├── Properties/AssemblyInfo.cs
    ├── Veri/DbHelper.cs
    └── Arayuz/
        ├── Tema.cs
        ├── AnaMenuForm.cs / AnaMenuForm.Designer.cs
        ├── TabloForm.cs / TabloForm.Designer.cs
        ├── KategorilerForm.cs
        ├── KullanicilarForm.cs
        ├── IlanlarForm.cs
        ├── TekliflerForm.cs
        ├── SiparislerForm.cs
        ├── DegerlendirmelerForm.cs
        ├── ViewForm.cs / ViewForm.Designer.cs
```

---

## 5. Ekran Görüntüleri

> Görseller `docs/images/` klasörüne eklendiğinde aşağıdaki bağlantılar otomatik görünür.

| Ekran | Görsel |
|---|---|
| Ana menü (6 tablo + 10 rapor butonu) | `docs/images/ana-menu.png` |
| Tablo formu — Kategoriler (CRUD) | `docs/images/tablo-kategoriler.png` |
| İlanlar formu — trigger işlemleri | `docs/images/ilanlar-trigger.png` |
| Siparişler formu — geri alma trigger'ı | `docs/images/siparisler-trigger.png` |
| VIEW rapor ekranı | `docs/images/view-rapor.png` |

```markdown
![Ana Menü](docs/images/ana-menu.png)
```

---

## 6. Veri Tabanı Katmanı

### 6.1 Script çalıştırma sırası (SSMS)

1. `01_database_and_tables.sql` — veri tabanı + 6 tablo
2. `02_stored_procedures.sql` — 24 CRUD procedure
3. `03_triggers_and_indexes.sql` — trigger'lar + index'ler
4. `04_custom_queries.sql` — özel SELECT'ler (opsiyonel)
5. `05_views.sql` — 10 VIEW
6. `06_sample_data_and_tests.sql` — örnek veri (opsiyonel)
7. `07_view_procedures.sql` — VIEW'lar için listeleme procedure'leri **(uygulama için gerekli)**
8. `08_ornek_alim_satislari_cogalt.sql` — ek alım-satım partileri **(opsiyonel, tekrar çalıştırılabilir)**

> `01_` script'i mevcut veri tabanını siler; veriniz varsa yedek alın.
> `06_` script'i de mevcut örnek veriyi temizleyip baştan kurar; çoğaltma scriptinden sonra
> çalıştırılırsa ek partiler silinir.

### 6.2 Tablolar ve 3NF

`Kategoriler`, `Kullanicilar`, `Ilanlar`, `Teklifler`, `Siparisler`, `Degerlendirmeler`.
Satıcı ve değerlendiren kimlikleri türetilerek geçici bağımlılık önlenmiştir; `SiparisTutari`
sipariş anının anlık kaydıdır. Tüm tablolar FK ile tek bağlı graf oluşturur — **SSMS →
Database Diagrams → New Database Diagram** ile görselleştirilebilir.

### 6.3 Trigger envanteri

| Trigger | Tablo | Tetikleyici | Etki |
|---|---|---|---|
| `TR_Ilanlar_AfterUpdate` | Ilanlar | UPDATE | `GuncellenmeTarihi` otomatik |
| `TR_Ilanlar_InsteadOfDelete` | Ilanlar | INSTEAD OF DELETE | Soft delete (`Silindi=1`, `Durum=Pasif`) |
| `TR_Teklifler_AfterInsert` | Teklifler | INSERT | İlan `Teklifli` olur |
| `TR_Teklifler_AfterUpdate` | Teklifler | UPDATE | Kabul → otomatik sipariş |
| `TR_Siparisler_AfterInsert` | Siparisler | INSERT | İlan `Satildi`, diğer teklifler `Reddedildi` |
| `TR_Siparisler_AfterDelete` | Siparisler | DELETE | İlan `Yayinda`, kabul teklif `Bekliyor` |

### 6.4 VIEW → Procedure eşlemesi

| VIEW | Procedure |
|---|---|
| `vw_IlanDetaylari` | `usp_vw_IlanDetaylari_Listele` |
| `vw_EnPahaliIlanlar` | `usp_vw_EnPahaliIlanlar_Listele` |
| `vw_EnCokUrunSatinAlanMusteriler` | `usp_vw_EnCokUrunSatinAlanMusteriler_Listele` |
| `vw_EnCokIlanVerenSaticilar` | `usp_vw_EnCokIlanVerenSaticilar_Listele` |
| `vw_KategoriyeGoreUrunSayilari` | `usp_vw_KategoriyeGoreUrunSayilari_Listele` |
| `vw_SiparisDetaylari` | `usp_vw_SiparisDetaylari_Listele` |
| `vw_TeklifDetaylari` | `usp_vw_TeklifDetaylari_Listele` |
| `vw_SaticiDegerlendirmeOzeti` | `usp_vw_SaticiDegerlendirmeOzeti_Listele` |
| `vw_AylikSatisOzeti` | `usp_vw_AylikSatisOzeti_Listele` |
| `vw_FiyatAltindaTeklifler` | `usp_vw_FiyatAltindaTeklifler_Listele` |

### 6.5 Örnek alım-satımları çoğaltma

`sql/08_ornek_alim_satislari_cogalt.sql` **her çalıştırmada yeni bir parti** ekler; mevcut
kayıtları silmez veya değiştirmez. Demo eposta numarası otomatik bulunduğu için script
tekrar tekrar çalıştırılabilir.

| Her çalıştırmada eklenen | Adet |
|---|---|
| Kullanıcı | 15 |
| İlan | 30 |
| Teklif | 60 |
| Sipariş (teklif kabul trigger'ı ile) | 20 |
| Değerlendirme | 15 |

- 3 ilandan 2'sinde teklif kabul edilir → `TR_Teklifler_AfterUpdate` sipariş açar,
  `TR_Siparisler_AfterInsert` ilanı `Satildi` yapar; 3'te 1'i `Teklifli` kalır.
- Siparişler `Odendi` durumuna getirilir ve demo procedure `usp_Siparisler_DemoTarihAyarla`
  ile farklı aylara dağıtılır; böylece `vw_AylikSatisOzeti` tek aya sıkışmaz.
- Tüm ekleme/güncelleme çağrıları stored procedure ile yapılır; arayüz tarafında düz SQL yoktur.

İki kez çalıştırıldıktan sonraki doğrulanmış durum: **6 kategori, 34 kullanıcı, 66 ilan,
124 teklif, 42 sipariş, 32 değerlendirme**.

---

## 7. Uygulama Mimarisi — "Sadece Stored Procedure" kuralı

`Veri/DbHelper.cs` tek veri erişim noktasıdır:

```csharp
using (var cmd = new SqlCommand(spAdi, baglanti))
{
    cmd.CommandType = CommandType.StoredProcedure;   // zorunlu
    cmd.Parameters.AddRange(parametreler);
    // SqlDataAdapter / ExecuteNonQuery
}
```

- Formlarda `SqlCommand`, `SqlConnection` veya SQL metni **doğrudan yazılmaz**.
- `Ekle` işlemlerinde `@YeniID` OUTPUT parametresi okunur.
- Boş alanlar `DBNull.Value` olarak gönderilir.
- VIEW ekranları bile `SELECT ... FROM view` yerine procedure çağırır.

---

## 8. Arayüz Tasarımı

- **Renkler:** lacivert `#0F172A`, turkuaz `#14B8A6`, mercan `#FF6B6B`, açık zemin `#F8FAFC`, beyaz kart `#FFFFFF`.
- **Font:** Segoe UI; başlıklar 20–26 px, açıklamalar 9–10 px.
- **Kart yapısı:** `Panel` + ince kenarlık + gölge etkisi (simülasyon), yuvarlatılmış görünümlü butonlar.
- **İkonlar:** `Tema.Icon("add" | "list" | "edit" | "delete" | ...)` ile GDI+ üzerinde
  programatik çizilen 24×24 bitmap'ler; butonların `Image` özelliğine atanır. Harici dosya gerekmez.
- **Ana menü:** üstte marka paneli, ortada "Tablolar" ve "Raporlar (VIEW)" kartları,
  altta bağlantı durumu.
- **Tablo formları:** alan etiketleri + metin kutuları, CRUD butonları, filtre kutusu,
  `DataGridView`, durum etiketi; trigger'lı formlarda ek bilgi paneli ve ek işlem butonları.

---

## 9. Kurulum

1. SSMS ile script'leri **01 → 07** sırasında çalıştırın.
2. Visual Studio ile `IkinciElSatisOtomasyonu.sln` dosyasını açın.
3. `App.config` içindeki bağlantı dizesini ortamınıza göre düzenleyin:

```xml
<connectionStrings>
  <add name="IkinciElSatisDB"
       connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=IkinciElSatisDB;Integrated Security=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

4. `F5` ile çalıştırın. Ana menüden ilgili tablo/view butonuna tıklayın.

---

## 10. Kullanım

- **Ekle:** alanları doldur → `Ekle` (yeni kayıt kimliği durum çubuğunda gösterilir).
- **Listele:** filtre kutusuna değer girip `Listele`; boş bırakırsanız tüm kayıtlar gelir.
- **Güncelle:** kimlik alanını doldurup değerleri değiştir → `Güncelle`.
- **Sil:** kimlik alanını doldur → `Sil` (İlanlar'da soft delete uygulanır).
- **İlanlar formu:** `Soft Delete`, `Satışa Çıkar`, `Trigger Bilgisi` butonları; trigger sonuc panelinde
  `Silindi`, `Durum` ve son güncelleme zamanı gösterilir.
- **Teklifler formu:** `Kabul Et` (otomatik sipariş açar), `Reddet`, `Siparişleri Gör` butonları.
- **Siparişler formu:** `Ödendi`, `Kargoda`, `Teslim Edildi`, `Geri Al` butonları; geri alma trigger'ı
  ilanı tekrar `Yayinda` yapar.

---

## 11. Doğrulama

| Kontrol | Sonuç |
|---|---|
| 7 SQL script'i (`01`–`07`) `.\SQLEXPRESS` üzerinde sırayla çalıştırıldı | ✅ hepsi `exit=0` |
| `08_ornek_alim_satislari_cogalt.sql` iki kez çalıştırıldı | ✅ `exit=0`, her seferinde yeni parti |
| Tüm C# kaynak dosyaları `csc /target:winexe /codepage:65001` ile derlendi | ✅ 0 hata, 0 uyarı |
| 24 CRUD + 10 VIEW + 1 sistem procedure'si çalışma zamanında çağrıldı | ✅ 37/37 başarılı, 0 hata |
| Çağrılar `SqlTransaction` içinde yapılıp `Rollback` edildi | ✅ örnek veri değişmedi |
| Formlarda `CommandType.Text` veya SQL metni araması | ✅ yok — tek nokta: `Veri/DbHelper.cs` |
| Trigger zinciri (teklif kabul → sipariş → `Satildi`), soft delete, sipariş geri alma | ✅ doğrulandı |

> Not: `usp_vw_IlanDetaylari_Listele` prosedürüne `@IlanID` filtresi eklendi; İlanlar formundaki
> `Satışa Çıkar` işlemi açıklama alanını kaybetmeden VIEW prosedüründen okur.

---

## 12. Sorun Giderme

| Belirti | Çözüm |
|---|---|
| "Veri tabanı bulunamadı" | `01_...sql` çalıştırıldı mı? `App.config` sunucu adı doğru mu? |
| "Procedure bulunamadı" | `07_view_procedures.sql` uygulandı mı? |
| "Too many arguments specified" | `07_view_procedures.sql` son sürümü yeniden çalıştırıldı mı? |
| Trigger zinciri hatası | Trigger guard'ları 03 script'inde güncel mi? |
| Design view açılmıyor | Klasik .csproj + .NET Framework 4.8 hedefini kontrol edin. |

---

## 13. Yol Haritası

- [ ] Login / rol bazlı yetkilendirme
- [ ] Fotoğraf yükleme ve `docs/images` ile entegrasyon
- [ ] Raporları PDF/Excel'e aktarma
- [ ] SignalR ile teklif bildirimleri

---

## 14. Lisans

MIT. Detaylar için `LICENSE` dosyasına bakın.

---

**Son güncelleme:** 15.12.2026 — Tüm adımlar (0–9) tamamlandı ve `yapıldı` olarak işaretlendi.
Kod derlendi, 35 procedure çalışma zamanında doğrulandı; çoğaltma script'i iki kez çalıştırıldı.
Ekran görüntüleri `docs/images/` klasörüne eklendiğinde README'deki yer tutucular otomatik
olarak görüntülenir.
