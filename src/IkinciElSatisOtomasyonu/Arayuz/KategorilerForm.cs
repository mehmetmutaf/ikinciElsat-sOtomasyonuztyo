using System;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    public class KategorilerForm : TabloForm
    {
        public KategorilerForm()
            : base(
                "Kategoriler",
                "Hiyerarşik kategori yönetimi — usp_Kategoriler_* procedure'leri",
                new[] { "Kategori ID", "Kategori Adı", "Üst Kategori ID", "Açıklama" },
                "Kategori adı",
                null)
        {
        }

        protected override void Ekle()
        {
            int id = DbHelper.Ekle("usp_Kategoriler_Ekle",
                DbHelper.Par("@KategoriAdi", A(1)),
                DbHelper.Par("@UstKategoriID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@Aciklama", A(3)));

            Bagla(DbHelper.Listele("usp_Kategoriler_Listele",
                DbHelper.Par("@KategoriAdi", Filtre)), "Eklendi · yeni KategoriID: " + id);
        }

        protected override void Listele()
        {
            Bagla(DbHelper.Listele("usp_Kategoriler_Listele",
                DbHelper.Par("@KategoriAdi", Filtre)));
        }

        protected override void Guncelle()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Güncellemek için Kategori ID girin.", true); return; }

            DbHelper.Calistir("usp_Kategoriler_Guncelle",
                DbHelper.Par("@KategoriID", id.Value),
                DbHelper.Par("@KategoriAdi", A(1)),
                DbHelper.Par("@UstKategoriID", DbHelper.Tamsayi(A(2))),
                DbHelper.Par("@Aciklama", A(3)));

            Listele();
            Durum("Kategori güncellendi · ID: " + id.Value);
        }

        protected override void Sil()
        {
            int? id = DbHelper.Tamsayi(A(0));
            if (!id.HasValue) { Durum("Silmek için Kategori ID girin.", true); return; }

            DbHelper.Calistir("usp_Kategoriler_Sil", DbHelper.Par("@KategoriID", id.Value));
            Listele();
            Durum("Kategori silindi · ID: " + id.Value);
        }
    }
}
