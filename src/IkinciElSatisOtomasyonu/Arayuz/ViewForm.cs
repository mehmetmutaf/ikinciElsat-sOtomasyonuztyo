using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Her VIEW için ayrı bir ekran. Doğrudan SELECT yazılmaz;
    /// ilgili usp_vw_*_Listele procedure'si çağrılır.
    /// </summary>
    public partial class ViewForm : Form
    {
        private readonly string _spAdi;
        private readonly string _filtreParametresi;

        public ViewForm(string baslik, string spAdi, string filtreParametresi,
                        string filtreEtiketi, string aciklama)
        {
            InitializeComponent();
            _spAdi = spAdi;
            _filtreParametresi = filtreParametresi;

            lblBaslik.Text = baslik;
            lblAciklama.Text = aciklama;
            lblBilgi.Text = "Kaynak: " + spAdi + "  ·  SELECT tarafında düz SQL yok";
            Text = baslik + " — VIEW Raporu";

            if (string.IsNullOrEmpty(filtreParametresi))
            {
                filtrePanel.Visible = false;
                lblBilgi.Location = new Point(18, 20);
            }
            else
            {
                lblFiltre.Text = filtreEtiketi;
            }

            Tema.KartYap(raporKart);
            Tema.DgvStil(dgv);
            Tema.ButonuDekore(btnListele, "search", Tema.Lacivert2);
            Tema.ButonuDekore(btnKapat, "exit", Tema.Mercan);

            btnListele.Click += (s, e) => GuvenliListele();
            btnKapat.Click += (s, e) => Close();
            Shown += (s, e) => GuvenliListele();
        }

        private void GuvenliListele()
        {
            try
            {
                DataTable tablo;
                if (string.IsNullOrEmpty(_filtreParametresi))
                {
                    tablo = DbHelper.Listele(_spAdi);
                }
                else
                {
                    tablo = DbHelper.Listele(_spAdi,
                        DbHelper.Par(_filtreParametresi, DbHelper.Metin(txtFiltre.Text)));
                }

                dgv.DataSource = tablo;
                lblDurum.Text = tablo.Rows.Count + " satır  ·  " + _spAdi;
                lblDurum.ForeColor = Tema.TurkuazKoyu;
            }
            catch (Exception ex)
            {
                lblDurum.Text = "Hata: " + ex.Message;
                lblDurum.ForeColor = Tema.Mercan;
                MessageBox.Show(this, "Rapor yüklenemedi:\n" + ex.Message,
                    "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}
