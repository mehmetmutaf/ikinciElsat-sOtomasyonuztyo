using System;
using System.Drawing;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Trigger'lı tablo: AFTER UPDATE (GuncellenmeTarihi) ve
    /// INSTEAD OF DELETE (soft delete) işlemleri için ekstra butonlar içerir.
    /// </summary>
    public class IlanlarForm : TabloForm
    {
        public IlanlarForm()
            : base(
                "İlanlar",
                "İlan yönetimi — TR_Ilanlar_AfterUpdate + TR_Ilanlar_InsteadOfDelete",
                new[]
                {
                    "İlan ID", "Satıcı ID", "Kategori ID", "Başlık",
                    "Açıklama", "Fiyat", "Durum"
                },
                "Başlık",
                "Trigger'lar: AFTER UPDATE → GuncellenmeTarihi otomatik yazılır. " +
                "INSTEAD OF DELETE → fiziksel silme yerine Silindi=1, Durum=Pasif.")
        {
        }

        protected override void EkstraButonlariKur()
        {
            EkstraEkle("Soft Delete", "delete", Tema.Mercan, (s, e) =>
                Guvenli("Soft Delete", () =>
                {
                    Sil();
                    TriggerSonuc("INSTEAD OF DELETE tetikleyicisi çalıştı: satır korundu, " +
                                 "Silindi=1 ve Durum=Pasif olarak işaretlendi.");
                }));

            EkstraEkle("Satışa Çıkar", "refresh", Tema.TurkuazKoyu, (s, e) =>
                Guvenli("Satışa Çıkar", () => DurumDegistir("Yayinda")));

            EkstraEkle("Trigger Bilgisi", "bolt", Tema.Lacivert2, (s, e) =>
                Guvenli("Trigger Bilgisi", TriggerBilgisiGoster));
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Ilanlar_Ekle",
                DbHelper.Par("@KullaniciID", DbHelper.Tamsayi(A(1))),
                DbHelper.Par("@KategoriID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@Baslik", A(3)),
                DbHelper.Par("@Aciklama", A(4)),
                DbHelper.Par("@Fiyat", DbHelper.Ondalik(A(5))),
                DbHelper.Par("@Durum", A(6) ?? "Yayinda"));

            Bagla(DbHelper.Listele("usp_Ilanlar_Listele",
                DbHelper.Par("@Baslik", Filtre),
                DbHelper.Par("@SadeceAktif", 0)), "Eklendi · yeni IlanID: " + id);
            TriggerSonuc("AFTER INSERT sonrası ilan durumu: " + (A(6) ?? "Yayinda"));
        }

        protected override void Listele()
        {
            Bagla(DbHelper.Listele("usp_Ilanlar_Listele",
                DbHelper.Par("@Baslik", Filtre),
                DbHelper.Par("@SadeceAktif", 0)));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için İlan ID girin.", true); return; }

            string durum = A(6);
            if (durum == null)
            {
                var mevcut = DbHelper.Listele("usp_Ilanlar_Listele",
                    DbHelper.Par("@IlanID", id.Value),
                    DbHelper.Par("@SadeceAktif", 0));
                durum = mevcut.Rows.Count > 0 ? mevcut.Rows[0]["Durum"].ToString() : "Yayinda";
            }

            DbHelper.Calistir("usp_Ilanlar_Guncelle",
                DbHelper.Par("@IlanID", id.Value),
                DbHelper.Par("@KategoriID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@Baslik", A(3)),
                DbHelper.Par("@Aciklama", A(4)),
                DbHelper.Par("@Fiyat", DbHelper.Ondalik(A(5))),
                DbHelper.Par("@Durum", durum));

            Listele();
            TriggerSonuc("AFTER UPDATE tetikleyicisi GuncellenmeTarihi alanını güncelledi.");
            Durum("İlan güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için İlan ID girin.", true); return; }

            DbHelper.Calistir("usp_Ilanlar_Sil", DbHelper.Par("@IlanID", id.Value));
            Listele();
            Durum("İlan soft delete ile kapatıldı · ID: " + id.Value);
        }

        private void DurumDegistir(string yeniDurum)
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("İlan ID girin.", true); return; }

            // usp_Ilanlar_Listele Aciklama döndürmez; detay için VIEW procedure kullanılır.
            var mevcut = DbHelper.Listele("usp_vw_IlanDetaylari_Listele",
                DbHelper.Par("@IlanID", id.Value));
            if (mevcut.Rows.Count == 0) { Durum("İlan bulunamadı.", true); return; }
            var satir = mevcut.Rows[0];

            DbHelper.Calistir("usp_Ilanlar_Guncelle",
                DbHelper.Par("@IlanID", id.Value),
                DbHelper.Par("@KategoriID", satir["KategoriID"]),
                DbHelper.Par("@Baslik", satir["Baslik"]),
                DbHelper.Par("@Aciklama", satir["Aciklama"]),
                DbHelper.Par("@Fiyat", satir["Fiyat"]),
                DbHelper.Par("@Durum", yeniDurum));

            Listele();
            TriggerSonuc("İlan durumu '" + yeniDurum + "' yapıldı; AFTER UPDATE tetikleyicisi " +
                         "GuncellenmeTarihi'ni güncelledi.");
        }

        private void TriggerBilgisiGoster()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("İlan ID girin.", true); return; }

            var tablo = DbHelper.Listele("usp_Ilanlar_Listele",
                DbHelper.Par("@IlanID", id.Value),
                DbHelper.Par("@SadeceAktif", 0));
            if (tablo.Rows.Count == 0) { Durum("İlan bulunamadı.", true); return; }

            var satir = tablo.Rows[0];
            string guncelleme = satir["GuncellenmeTarihi"] == DBNull.Value
                ? "-"
                : Convert.ToDateTime(satir["GuncellenmeTarihi"]).ToString("dd.MM.yyyy HH:mm");

            TriggerSonuc("Durum: " + satir["Durum"] + "  ·  Silindi: " + satir["Silindi"] +
                         "  ·  Son güncelleme: " + guncelleme);
        }
    }
}
