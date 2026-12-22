using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Tüm tablo formlarının ortak kabuğu: alanlar, CRUD butonları, DataGridView,
    /// filtre ve trigger bilgi paneli. Türev formlar yalnızca procedure çağrılarını yazar.
    /// </summary>
    public abstract partial class TabloForm : Form
    {
        private readonly string[] _alanEtiketleri;
        private readonly Dictionary<int, TextBox> _alanlar = new Dictionary<int, TextBox>();

        protected TabloForm(string baslik, string aciklama, string[] alanEtiketleri,
                            string filtreEtiketi, string triggerBilgisi)
        {
            InitializeComponent();
            _alanEtiketleri = alanEtiketleri ?? new string[0];

            lblBaslik.Text = baslik;
            lblAciklama.Text = aciklama;
            Text = baslik + " — 2. El Pazarı";

            if (string.IsNullOrEmpty(filtreEtiketi))
            {
                txtFiltre.Visible = false;
                lblFiltre.Visible = false;
            }
            else
            {
                lblFiltre.Text = filtreEtiketi;
            }

            if (!string.IsNullOrEmpty(triggerBilgisi))
            {
                triggerKart.Visible = true;
                lblTriggerSonuc.Text = triggerBilgisi;
                Tema.KartYap(triggerKart);
            }

            Tema.KartYap(solKart);
            Tema.KartYap(sagKart);
            Tema.DgvStil(dgv);
            Tema.ButonuDekore(btnEkle, "add", Tema.Turkuaz);
            Tema.ButonuDekore(btnListele, "list", Tema.Lacivert2);
            Tema.ButonuDekore(btnGuncelle, "edit", Tema.TurkuazKoyu);
            Tema.ButonuDekore(btnSil, "delete", Tema.Mercan);

            AlanlariKur();
            EkstraButonlariKur();

            btnEkle.Click += (s, e) => Guvenli("Ekle", Ekle);
            btnListele.Click += (s, e) => Guvenli("Listele", Listele);
            btnGuncelle.Click += (s, e) => Guvenli("Güncelle", Guncelle);
            btnSil.Click += (s, e) => Guvenli("Sil", Sil);
            Shown += (s, e) => Guvenli("Listele", Listele);
        }

        // ---- Türev formların uygulaması gereken CRUD işlemleri ----
        protected abstract void Ekle();
        protected abstract void Listele();
        protected abstract void Guncelle();
        protected abstract void Sil();

        /// <summary>Trigger'lı formlar ek işlem butonlarını buraya ekler.</summary>
        protected virtual void EkstraButonlariKur()
        {
        }

        // ---- Ortak yardımcılar ----

        /// <summary>Sıra numarasıyla alan metnini döndürür (0 = ilk alan).</summary>
        protected string A(int index)
        {
            TextBox kutu;
            return _alanlar.TryGetValue(index, out kutu) ? DbHelper.Metin(kutu.Text) : null;
        }

        protected string Filtre
        {
            get { return DbHelper.Metin(txtFiltre.Text); }
        }

        protected void Bagla(DataTable tablo, string mesaj = null)
        {
            dgv.DataSource = tablo;
            Durum(mesaj ?? (tablo.Rows.Count + " kayıt listelendi."));
        }

        protected void Durum(string mesaj, bool hata = false)
        {
            lblDurum.Text = mesaj;
            lblDurum.ForeColor = hata ? Tema.Mercan : Tema.TurkuazKoyu;
        }

        protected void TriggerSonuc(string mesaj)
        {
            lblTriggerSonuc.Text = mesaj;
            triggerKart.Visible = true;
        }

        protected void Guvenli(string islemAdi, Action islem)
        {
            try
            {
                islem();
            }
            catch (Exception ex)
            {
                Durum(islemAdi + " hatası: " + ex.Message, true);
                MessageBox.Show(this, islemAdi + " işlemi başarısız:\n" + ex.Message,
                    "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        protected Button EkstraEkle(string metin, string ikonAdi, Color renk, EventHandler tik)
        {
            var b = new Button
            {
                Text = metin,
                Size = new Size(148, 38),
                Margin = new Padding(0, 0, 6, 0)
            };
            Tema.ButonuDekore(b, ikonAdi, renk);
            b.Font = new Font("Segoe UI", 8F, FontStyle.Bold);
            b.Click += tik;
            ekstraFlow.Controls.Add(b);
            return b;
        }

        private void AlanlariKur()
        {
            for (int i = 0; i < _alanEtiketleri.Length; i++)
            {
                var satir = new Panel { Size = new Size(348, 44), Margin = new Padding(0, 0, 0, 6) };
                var etiket = new Label
                {
                    Text = _alanEtiketleri[i],
                    Font = Tema.Yazi,
                    ForeColor = Tema.Soluk,
                    Location = new Point(0, 12),
                    Size = new Size(160, 22)
                };
                var kutu = new TextBox
                {
                    Font = Tema.Yazi,
                    Location = new Point(162, 8),
                    Size = new Size(184, 26),
                    BorderStyle = BorderStyle.FixedSingle
                };
                satir.Controls.Add(etiket);
                satir.Controls.Add(kutu);
                alanFlow.Controls.Add(satir);
                _alanlar[i] = kutu;
            }
        }
    }
}
