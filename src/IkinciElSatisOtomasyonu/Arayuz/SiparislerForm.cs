using System;
using System.Data;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Trigger'lı tablo: INSERT → ilan 'Satildi' + diğer teklifler reddedildi;
    /// DELETE → ilan 'Yayinda' + kabul teklifi 'Bekliyor' + değerlendirmeler cascade silindi.
    /// </summary>
    public class SiparislerForm : TabloForm
    {
        public SiparislerForm()
            : base(
                "Siparişler",
                "Sipariş yaşam döngüsü — TR_Siparisler_AfterInsert + TR_Siparisler_AfterDelete",
                new[]
                {
                    "Sipariş ID", "İlan ID", "Teklif ID", "Alıcı ID", "Tutar",
                    "Ödeme Durumu", "Sipariş Durumu", "Kargo Takip No"
                },
                "İlan ID",
                "Trigger'lar: INSERT → ilan 'Satildi', diğer teklifler 'Reddedildi'. " +
                "DELETE → ilan 'Yayinda' geri döner, kabul teklifi 'Bekliyor' olur.")
        {
        }

        protected override void EkstraButonlariKur()
        {
            EkstraEkle("Ödendi", "check", Tema.Turkuaz, (s, e) =>
                Guvenli("Ödeme Onayı", () => DurumDegistir("@OdemeDurumu", "Odendi")));

            EkstraEkle("Kargoda", "order", Tema.Lacivert2, (s, e) =>
                Guvenli("Kargoya Ver", () => DurumDegistir("@SiparisDurumu", "Kargoda")));

            EkstraEkle("Teslim Edildi", "check", Tema.TurkuazKoyu, (s, e) =>
                Guvenli("Teslim Onayı", () => DurumDegistir("@SiparisDurumu", "TeslimEdildi")));

            EkstraEkle("Geri Al", "back", Tema.Mercan, (s, e) =>
                Guvenli("Siparişi Geri Al", SiparisiGeriAl));
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Siparisler_Ekle",
                DbHelper.Par("@IlanID", DbHelper.Tamsayi(A(1))),
                DbHelper.Par("@TeklifID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@AliciID", DbHelper.Tamsayi(A(3))),
                DbHelper.Par("@SiparisTutari", DbHelper.Ondalik(A(4))),
                DbHelper.Par("@OdemeDurumu", A(5) ?? "Bekliyor"),
                DbHelper.Par("@SiparisDurumu", A(6) ?? "Hazirlaniyor"),
                DbHelper.Par("@KargoTakipNo", A(7)));

            Listele();
            TriggerSonuc("TR_Siparisler_AfterInsert tetiklendi: ilan 'Satildi', diğer teklifler reddedildi.");
            Durum("Eklendi · yeni SiparisID: " + id);
        }

        protected override void Listele()
        {
            Bagla(DbHelper.Listele("usp_Siparisler_Listele",
                DbHelper.Par("@IlanID", DbHelper.Tamsayi(Filtre))));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için Sipariş ID girin.", true); return; }

            DbHelper.Calistir("usp_Siparisler_Guncelle",
                DbHelper.Par("@SiparisID", id.Value),
                DbHelper.Par("@SiparisTutari", DbHelper.Ondalik(A(4))),
                DbHelper.Par("@OdemeDurumu", A(5)),
                DbHelper.Par("@SiparisDurumu", A(6)),
                DbHelper.Par("@KargoTakipNo", A(7)));

            Listele();
            Durum("Sipariş güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için Sipariş ID girin.", true); return; }

            int? ilanId = DbHelper.Tamsayi(A(1));
            DbHelper.Calistir("usp_Siparisler_Sil", DbHelper.Par("@SiparisID", id.Value));

            Listele();
            TriggerSonuc("TR_Siparisler_AfterDelete tetiklendi: ilan 'Yayinda' geri döndü, " +
                         "kabul teklifi 'Bekliyor' oldu, bağlı değerlendirmeler silindi.");
            Durum("Sipariş geri alındı · ID: " + id.Value + (ilanId.HasValue ? " · İlan: " + ilanId.Value : ""));
        }

        private void DurumDegistir(string parametre, string yeniDurum)
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Sipariş ID girin.", true); return; }

            DbHelper.Calistir("usp_Siparisler_Guncelle",
                DbHelper.Par("@SiparisID", id.Value),
                DbHelper.Par(parametre, yeniDurum));

            Listele();
            Durum(parametre + " = '" + yeniDurum + "' · SiparişID: " + id.Value);
            TriggerSonuc("Sipariş durumu güncellendi. Satış özeti (vw_AylikSatisOzeti) 'Odendi' " +
                         " durumlu siparişleri ciroya ekler.");
        }

        private void SiparisiGeriAl()
        {
            Sil();
        }
    }
}
