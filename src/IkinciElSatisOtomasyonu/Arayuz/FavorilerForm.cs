using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    public partial class FavorilerForm : Form
    {
        public FavorilerForm()
        {
            InitializeComponent();
            Tema.KartYap(ustKart);
            Tema.KartYap(solKart);
            Tema.KartYap(sagKart);
            Tema.DgvStil(dgvFavoriler);
            Tema.DgvStil(dgvBildirimler);
            Tema.ButonuDekore(btnFavoriEkle, "add", Tema.Turkuaz);
            Tema.ButonuDekore(btnFavorileriListele, "list", Tema.Lacivert2);
            Tema.ButonuDekore(btnFavoriSil, "delete", Tema.Mercan);
            Tema.ButonuDekore(btnBildirimleriListele, "info", Tema.Lacivert2);
            Tema.ButonuDekore(btnOkundu, "refresh", Tema.TurkuazKoyu);

            btnFavoriEkle.Click += (s, e) => Guvenli(() =>
            {
                int? kid = DbHelper.Tamsayi(txtKullaniciID.Text);
                int? iid = DbHelper.Tamsayi(txtIlanID.Text);
                if (!kid.HasValue || !iid.HasValue) { Durum("Kullanıcı ID ve İlan ID girin.", true); return; }
                int id = DbHelper.Ekle("usp_FavoriIlanlar_Ekle",
                    DbHelper.Par("@KullaniciID", kid.Value),
                    DbHelper.Par("@IlanID", iid.Value));
                Durum("Favorilere eklendi. Kayıt No: " + id);
                FavorileriListele();
                BildirimleriListele();
            });

            btnFavorileriListele.Click += (s, e) => Guvenli(FavorileriListele);
            btnFavoriSil.Click += (s, e) => Guvenli(() =>
            {
                int? kid = DbHelper.Tamsayi(txtKullaniciID.Text);
                int? iid = DbHelper.Tamsayi(txtIlanID.Text);
                if (!kid.HasValue || !iid.HasValue) { Durum("Silmek için Kullanıcı ID ve İlan ID girin.", true); return; }
                DbHelper.Calistir("usp_FavoriIlanlar_Sil",
                    DbHelper.Par("@KullaniciID", kid.Value),
                    DbHelper.Par("@IlanID", iid.Value));
                Durum("Favoriden çıkarıldı.");
                FavorileriListele();
            });
            btnBildirimleriListele.Click += (s, e) => Guvenli(BildirimleriListele);
            btnOkundu.Click += (s, e) => Guvenli(() =>
            {
                int? kid = DbHelper.Tamsayi(txtKullaniciID.Text);
                if (!kid.HasValue) { Durum("Okundu yapmak için Kullanıcı ID girin.", true); return; }
                DbHelper.Calistir("usp_Bildirimler_OkunduYap",
                    DbHelper.Par("@KullaniciID", kid.Value));
                Durum("Bildirimler okundu işaretlendi.");
                BildirimleriListele();
            });

            dgvFavoriler.CellClick += (s, e) => SatirdanAl();
            Shown += (s, e) => Guvenli(() => { FavorileriListele(); BildirimleriListele(); });
        }

        private void SatirdanAl()
        {
            if (dgvFavoriler.CurrentRow == null) return;
            var r = dgvFavoriler.CurrentRow;
            if (r.Cells["KullaniciID"] != null && r.Cells["KullaniciID"].Value != null)
                txtKullaniciID.Text = r.Cells["KullaniciID"].Value.ToString();
            if (r.Cells["IlanID"] != null && r.Cells["IlanID"].Value != null)
                txtIlanID.Text = r.Cells["IlanID"].Value.ToString();
        }

        private void FavorileriListele()
        {
            int? kid = DbHelper.Tamsayi(txtKullaniciID.Text);
            DataTable dt = DbHelper.Listele("usp_FavoriIlanlar_Listele",
                DbHelper.Par("@KullaniciID", kid));
            dgvFavoriler.DataSource = dt;
            Durum("Favori sayısı: " + dt.Rows.Count + (kid.HasValue ? " (Kullanıcı " + kid.Value + ")" : " (tümü)"));
        }

        private void BildirimleriListele()
        {
            int? kid = DbHelper.Tamsayi(txtKullaniciID.Text);
            DataTable dt = DbHelper.Listele("usp_Bildirimler_Listele",
                DbHelper.Par("@KullaniciID", kid),
                DbHelper.Par("@SadeceOkunmamis", chkSadeceOkunmamis.Checked ? 1 : 0));
            dgvBildirimler.DataSource = dt;
            if (dgvBildirimler.Columns.Contains("Mesaj")) dgvBildirimler.Columns["Mesaj"].Width = 360;
            Durum("Bildirim sayısı: " + dt.Rows.Count + (chkSadeceOkunmamis.Checked ? " (okunmamış)" : ""));
        }

        private void Durum(string mesaj, bool hata = false)
        {
            lblDurum.Text = mesaj;
            lblDurum.ForeColor = hata ? Tema.Mercan : Tema.TurkuazKoyu;
        }

        private void Guvenli(Action islem)
        {
            try { islem(); }
            catch (Exception ex)
            {
                Durum("Hata: " + ex.Message, true);
                MessageBox.Show(this, ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}
