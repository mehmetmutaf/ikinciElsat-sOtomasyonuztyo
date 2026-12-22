using System;
using System.Drawing;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    public partial class AnaMenuForm : Form
    {
        public AnaMenuForm()
        {
            InitializeComponent();

            Tema.KartYap(tablolarKart);
            Tema.KartYap(viewlarKart);

            Tema.ButonuDekore(btnKategoriler, "category");
            Tema.ButonuDekore(btnKullanicilar, "user");
            Tema.ButonuDekore(btnIlanlar, "tag", Tema.TurkuazKoyu);
            Tema.ButonuDekore(btnTeklifler, "offer", Tema.TurkuazKoyu);
            Tema.ButonuDekore(btnSiparisler, "order", Tema.TurkuazKoyu);
            Tema.ButonuDekore(btnDegerlendirmeler, "star");

            Tema.ButonuDekore(btnVwIlanDetaylari, "eye", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwEnPahali, "chart", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwSatinAlan, "user", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwIlanVeren, "tag", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwKategoriSayilari, "category", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwSiparisDetaylari, "order", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwTeklifDetaylari, "offer", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwSaticiPuan, "star", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwAylikCiro, "chart", Tema.Lacivert2);
            Tema.ButonuDekore(btnVwFiyatFarki, "filter", Tema.Lacivert2);

            foreach (Control c in viewFlow.Controls)
            {
                var b = c as Button;
                if (b != null)
                    b.Font = new Font("Segoe UI", 8.5F, FontStyle.Bold);
            }

            Tema.ButonuDekore(btnCikis, "exit", Tema.Mercan);
            btnCikis.TextImageRelation = TextImageRelation.ImageBeforeText;

            btnKategoriler.Click += (s, e) => TabloAc<KategorilerForm>();
            btnKullanicilar.Click += (s, e) => TabloAc<KullanicilarForm>();
            btnIlanlar.Click += (s, e) => TabloAc<IlanlarForm>();
            btnTeklifler.Click += (s, e) => TabloAc<TekliflerForm>();
            btnSiparisler.Click += (s, e) => TabloAc<SiparislerForm>();
            btnDegerlendirmeler.Click += (s, e) => TabloAc<DegerlendirmelerForm>();

            btnVwIlanDetaylari.Click += (s, e) => RaporAc(
                "İlan Detayları", "usp_vw_IlanDetaylari_Listele", "@Baslik", "Başlık ara",
                "Tüm ilanlar; kategori ve satıcı bilgileriyle birlikte.");
            btnVwEnPahali.Click += (s, e) => RaporAc(
                "En Pahalı 2 Ürün", "usp_vw_EnPahaliIlanlar_Listele", null, null,
                "Satılmamış ve silinmemiş ilanlar içindeki en pahalı iki ürün.");
            btnVwSatinAlan.Click += (s, e) => RaporAc(
                "En Çok Ürün Satın Alan Müşteriler", "usp_vw_EnCokUrunSatinAlanMusteriler_Listele",
                "@MusteriAdi", "Müşteri adı", "Sipariş sayısı ve toplam harcamaya göre ilk 10 müşteri.");
            btnVwIlanVeren.Click += (s, e) => RaporAc(
                "En Çok İlan Veren Satıcılar", "usp_vw_EnCokIlanVerenSaticilar_Listele",
                "@SaticiAdi", "Satıcı adı", "En fazla ilan açan ilk 10 satıcı.");
            btnVwKategoriSayilari.Click += (s, e) => RaporAc(
                "Kategoriye Göre Ürün Sayıları", "usp_vw_KategoriyeGoreUrunSayilari_Listele",
                "@KategoriAdi", "Kategori adı", "Kategori bazında toplam, aktif ve satılan ilan sayıları.");
            btnVwSiparisDetaylari.Click += (s, e) => RaporAc(
                "Sipariş Detayları", "usp_vw_SiparisDetaylari_Listele", "@IlanID", "İlan ID",
                "Sipariş; alıcı, satıcı, ilan ve teklif bilgileriyle birlikte.");
            btnVwTeklifDetaylari.Click += (s, e) => RaporAc(
                "Teklif Detayları", "usp_vw_TeklifDetaylari_Listele", "@IlanID", "İlan ID",
                "Tüm teklifler ve ilan fiyatıyla karşılaştırması.");
            btnVwSaticiPuan.Click += (s, e) => RaporAc(
                "Satıcı Değerlendirme Özeti", "usp_vw_SaticiDegerlendirmeOzeti_Listele",
                "@SaticiAdi", "Satıcı adı", "Satıcıların ortalama puanı ve değerlendirme sayısı.");
            btnVwAylikCiro.Click += (s, e) => RaporAc(
                "Aylık Satış Özeti", "usp_vw_AylikSatisOzeti_Listele", "@Yil", "Yıl",
                "Ödenmiş siparişlerin aylık ciro özeti.");
            btnVwFiyatFarki.Click += (s, e) => RaporAc(
                "Fiyat Altında Bekleyen Teklifler", "usp_vw_FiyatAltindaTeklifler_Listele",
                "@IlanID", "İlan ID", "İlan fiyatının altında kalan bekleyen teklifler.");

            btnCikis.Click += (s, e) => Close();

            DurumuGuncelle();
        }

        private static void TabloAc<T>() where T : Form, new()
        {
            using (var form = new T())
                form.ShowDialog();
        }

        private static void RaporAc(string baslik, string spAdi, string filtreParametresi,
                                    string filtreEtiketi, string aciklama)
        {
            using (var form = new ViewForm(baslik, spAdi, filtreParametresi, filtreEtiketi, aciklama))
                form.ShowDialog();
        }

        private void DurumuGuncelle()
        {
            try
            {
                var ozet = DbHelper.Listele("usp_Sistem_Ozet");
                int toplam = 0;
                foreach (System.Data.DataRow satir in ozet.Rows)
                    toplam += Convert.ToInt32(satir["Adet"]);

                lblDurum.Text = "● Bağlantı başarılı  ·  " + toplam + " kayıt yüklendi  ·  Tüm işlemler Stored Procedure ile yapılır";
                lblDurum.ForeColor = Tema.TurkuazKoyu;
            }
            catch (Exception ex)
            {
                lblDurum.Text = "● Bağlantı hatası: " + ex.Message;
                lblDurum.ForeColor = Tema.Mercan;
            }
        }
    }
}
