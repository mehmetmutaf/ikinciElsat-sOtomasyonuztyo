using System;
using System.Data;
using System.Drawing;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Trigger'lı tablo: INSERT → ilan 'Teklifli'; UPDATE (KabulEdildi) → otomatik sipariş.
    /// </summary>
    public class TekliflerForm : TabloForm
    {
        public TekliflerForm()
            : base(
                "Teklifler",
                "Pazarlık teklifleri — TR_Teklifler_AfterInsert + TR_Teklifler_AfterUpdate",
                new[] { "Teklif ID", "İlan ID", "Teklif Veren ID", "Teklif Fiyatı", "Durum", "Teklif Notu" },
                "İlan ID",
                "Trigger'lar: INSERT → ilan durumu 'Teklifli' olur. " +
                "UPDATE (KabulEdildi) → sipariş otomatik açılır ve ilan 'Satildi' olur.")
        {
        }

        protected override void EkstraButonlariKur()
        {
            EkstraEkle("Kabul Et", "check", Tema.Turkuaz, (s, e) =>
                Guvenli("Teklifi Kabul Et", () => DurumDegistir("KabulEdildi")));

            EkstraEkle("Reddet", "close", Tema.Mercan, (s, e) =>
                Guvenli("Teklifi Reddet", () => DurumDegistir("Reddedildi")));

            EkstraEkle("Siparişleri Gör", "order", Tema.Lacivert2, (s, e) =>
                Guvenli("Siparişleri Gör", SiparisleriGoster));
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Teklifler_Ekle",
                DbHelper.Par("@IlanID", DbHelper.Tamsayi(A(1))),
                DbHelper.Par("@KullaniciID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@TeklifFiyati", DbHelper.Ondalik(A(3))),
                DbHelper.Par("@TeklifNotu", A(5)));

            Listele();
            TriggerSonuc("INSERT trigger'ı çalıştı: ilan durumu 'Teklifli' olarak güncellendi.");
            Durum("Eklendi · yeni TeklifID: " + id);
        }

        protected override void Listele()
        {
            int? ilanId = DbHelper.Tamsayi(Filtre);
            Bagla(DbHelper.Listele("usp_Teklifler_Listele",
                DbHelper.Par("@IlanID", ilanId)));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için Teklif ID girin.", true); return; }

            DbHelper.Calistir("usp_Teklifler_Guncelle",
                DbHelper.Par("@TeklifID", id.Value),
                DbHelper.Par("@TeklifFiyati", DbHelper.Ondalik(A(3))),
                DbHelper.Par("@Durum", A(4)),
                DbHelper.Par("@TeklifNotu", A(5)));

            Listele();
            if (A(4) == "KabulEdildi")
                TriggerSonuc("UPDATE trigger'ı çalıştı: kabul edilen teklif için otomatik sipariş açıldı.");
            else
                TriggerSonuc("Teklif güncellendi; durum trigger kontrolünden geçti.");
            Durum("Teklif güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için Teklif ID girin.", true); return; }

            DbHelper.Calistir("usp_Teklifler_Sil", DbHelper.Par("@TeklifID", id.Value));
            Listele();
            Durum("Teklif silindi · ID: " + id.Value);
        }

        private void DurumDegistir(string yeniDurum)
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Teklif ID girin.", true); return; }

            DbHelper.Calistir("usp_Teklifler_Guncelle",
                DbHelper.Par("@TeklifID", id.Value),
                DbHelper.Par("@Durum", yeniDurum));

            Listele();
            if (yeniDurum == "KabulEdildi")
            {
                var siparisler = DbHelper.Listele("usp_Siparisler_Listele",
                    DbHelper.Par("@IlanID", DbHelper.Tamsayi(A(1))));
                TriggerSonuc("TR_Teklifler_AfterUpdate tetiklendi → " + siparisler.Rows.Count +
                             " sipariş açıldı; TR_Siparisler_AfterInsert ilanı 'Satildi' yaptı.");
            }
            else
            {
                TriggerSonuc("Teklif durumu '" + yeniDurum + "' yapıldı.");
            }
        }

        private void SiparisleriGoster()
        {
            int? ilanId = DbHelper.Tamsayi(A(1));
            if (!ilanId.HasValue) { Durum("İlan ID girin.", true); return; }

            DataTable tablo = DbHelper.Listele("usp_Siparisler_Listele",
                DbHelper.Par("@IlanID", ilanId.Value));
            Bagla(tablo, "İlan " + ilanId.Value + " için " + tablo.Rows.Count + " sipariş bulundu.");
            TriggerSonuc("Kabul edilen teklif → sipariş zinciri usp_Siparisler_Listele ile doğrulandı.");
        }
    }
}
