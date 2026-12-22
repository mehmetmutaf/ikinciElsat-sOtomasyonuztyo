using System;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    public class DegerlendirmelerForm : TabloForm
    {
        public DegerlendirmelerForm()
            : base(
                "Değerlendirmeler",
                "Satıcı puanları ve yorumlar — usp_Degerlendirmeler_* procedure'leri",
                new[] { "Değerlendirme ID", "Sipariş ID", "Puan (1-5)", "Yorum" },
                "Sipariş ID",
                null)
        {
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Degerlendirmeler_Ekle",
                DbHelper.Par("@SiparisID", DbHelper.Tamsayi(A(1))),
                DbHelper.Par("@Puan", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@Yorum", A(3)));

            Bagla(DbHelper.Listele("usp_Degerlendirmeler_Listele",
                DbHelper.Par("@SiparisID", DbHelper.Tamsayi(Filtre))),
                "Eklendi · yeni DegerlendirmeID: " + id);
        }

        protected override void Listele()
        {
            Bagla(DbHelper.Listele("usp_Degerlendirmeler_Listele",
                DbHelper.Par("@SiparisID", DbHelper.Tamsayi(Filtre))));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için Değerlendirme ID girin.", true); return; }

            int? puan = DbHelper.Tamsayi(A(2));
            if (!puan.HasValue)
            {
                var mevcut = DbHelper.Listele("usp_Degerlendirmeler_Listele",
                    DbHelper.Par("@DegerlendirmeID", id.Value));
                if (mevcut.Rows.Count > 0)
                    puan = Convert.ToInt32(mevcut.Rows[0]["Puan"]);
            }
            if (!puan.HasValue) { Durum("Puan girin (1-5).", true); return; }

            DbHelper.Calistir("usp_Degerlendirmeler_Guncelle",
                DbHelper.Par("@DegerlendirmeID", id.Value),
                DbHelper.Par("@Puan", puan.Value),
                DbHelper.Par("@Yorum", A(3)));

            Listele();
            Durum("Değerlendirme güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için Değerlendirme ID girin.", true); return; }

            DbHelper.Calistir("usp_Degerlendirmeler_Sil",
                DbHelper.Par("@DegerlendirmeID", id.Value));
            Listele();
            Durum("Değerlendirme silindi · ID: " + id.Value);
        }
    }
}
