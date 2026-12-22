using System;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    public class KullanicilarForm : TabloForm
    {
        public KullanicilarForm()
            : base(
                "Kullanıcılar",
                "Alıcı ve satıcı kayıtları — usp_Kullanicilar_* procedure'leri",
                new[]
                {
                    "Kullanıcı ID", "Ad", "Soyad", "E-posta", "Telefon",
                    "Şifre Hash", "Şehir", "Silindi (0/1)"
                },
                "E-posta",
                null)
        {
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Kullanicilar_Ekle",
                DbHelper.Par("@Ad", A(1)),
                DbHelper.Par("@Soyad", A(2)),
                DbHelper.Par("@Eposta", A(3)),
                DbHelper.Par("@Telefon", A(4)),
                DbHelper.Par("@SifreHash", A(5)),
                DbHelper.Par("@Sehir", A(6)));

            Bagla(DbHelper.Listele("usp_Kullanicilar_Listele",
                DbHelper.Par("@Eposta", Filtre)), "Eklendi · yeni KullaniciID: " + id);
        }

        protected override void Listele()
        {
            Bagla(DbHelper.Listele("usp_Kullanicilar_Listele",
                DbHelper.Par("@Eposta", Filtre)));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için Kullanıcı ID girin.", true); return; }

            DbHelper.Calistir("usp_Kullanicilar_Guncelle",
                DbHelper.Par("@KullaniciID", id.Value),
                DbHelper.Par("@Ad", A(1)),
                DbHelper.Par("@Soyad", A(2)),
                DbHelper.Par("@Eposta", A(3)),
                DbHelper.Par("@Telefon", A(4)),
                DbHelper.Par("@SifreHash", A(5)),
                DbHelper.Par("@Sehir", A(6)),
                DbHelper.Par("@Silindi", DbHelper.Tamsayi(A(7))));

            Listele();
            Durum("Kullanıcı güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için Kullanıcı ID girin.", true); return; }

            DbHelper.Calistir("usp_Kullanicilar_Sil", DbHelper.Par("@KullaniciID", id.Value));
            Listele();
            Durum("Kullanıcı silindi · ID: " + id.Value);
        }
    }
}
