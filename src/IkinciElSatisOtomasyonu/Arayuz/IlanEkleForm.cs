using System;
using System.Data;
using System.Drawing;
using System.Globalization;
using System.IO;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{

    public class IlanEkleForm : Form
    {
        private ComboBox cmbSatici;
        private ComboBox cmbKategori;
        private TextBox txtBaslik;
        private TextBox txtAciklama;
        private NumericUpDown numFiyat;
        private ComboBox cmbDurum;
        private CheckBox chkFirsat;
        private TextBox txtGorsel;
        private Label lblHata;
        private PictureBox picOnizleme;
        private Label lblOnizlemeBaslik;
        private Label lblOnizlemeFiyat;
        private Label lblOnizlemeKategori;
        private Label lblOnizlemeSatici;
        private Label lblOnizlemeDurum;
        private Label lblOnizlemeFirsat;
        private Button btnKaydet;
        private Button btnIptal;
        private Button btnGorselSec;
        private string _seciliKaynakDosya;

        public int YeniIlanID { get; private set; }

        private class Secenek
        {
            public int Id { get; private set; }
            public string Ad { get; private set; }

            public Secenek(int id, string ad)
            {
                Id = id;
                Ad = ad;
            }

            public override string ToString()
            {
                return Ad;
            }
        }

        private class DurumSecenek
        {
            public string Deger { get; private set; }
            public string Etiket { get; private set; }

            public DurumSecenek(string deger, string etiket)
            {
                Deger = deger;
                Etiket = etiket;
            }

            public override string ToString()
            {
                return Etiket;
            }
        }

        public IlanEkleForm()
        {
            Kurulum();
            VerileriYukle();
        }

        private void Kurulum()
        {
            Text = "İlan Ekle - 2. El Pazarı";
            ClientSize = new Size(880, 636);
            StartPosition = FormStartPosition.CenterParent;
            FormBorderStyle = FormBorderStyle.FixedDialog;
            MaximizeBox = false;
            MinimizeBox = false;
            BackColor = Tema.Zemin;
            Font = Tema.Yazi;
            AutoScaleMode = AutoScaleMode.Font;

            var ustPanel = new Panel
            {
                Dock = DockStyle.Top,
                Height = 88,
                BackColor = Color.FromArgb(255, 90, 95)
            };
            var lblBaslik = new Label
            {
                Text = "Yeni İlan Ekle",
                Font = new Font("Segoe UI", 20F, FontStyle.Bold),
                ForeColor = Color.White,
                AutoSize = true,
                Location = new Point(28, 14)
            };
            var lblAlt = new Label
            {
                Text = "İlan bilgilerini doldurun; yayınlanan ilan ana menüdeki vitrine eklenir.",
                Font = new Font("Segoe UI", 9.5F),
                ForeColor = Color.FromArgb(255, 235, 235),
                AutoSize = true,
                Location = new Point(30, 52)
            };
            ustPanel.Controls.Add(lblBaslik);
            ustPanel.Controls.Add(lblAlt);
            Controls.Add(ustPanel);

            var formKart = new Panel { Location = new Point(24, 106), Size = new Size(540, 506) };
            Tema.KartYap(formKart);
            Controls.Add(formKart);

            var onizlemeKart = new Panel { Location = new Point(584, 106), Size = new Size(272, 506) };
            Tema.KartYap(onizlemeKart);
            Controls.Add(onizlemeKart);

            var inputFont = new Font("Segoe UI", 10F);

            formKart.Controls.Add(Etiket("Satıcı", 24, 25));
            cmbSatici = new ComboBox
            {
                Location = new Point(140, 21),
                Size = new Size(376, 30),
                DropDownStyle = ComboBoxStyle.DropDownList,
                Font = inputFont,
                DropDownHeight = 220
            };
            formKart.Controls.Add(cmbSatici);

            formKart.Controls.Add(Etiket("Kategori", 24, 69));
            cmbKategori = new ComboBox
            {
                Location = new Point(140, 65),
                Size = new Size(376, 30),
                DropDownStyle = ComboBoxStyle.DropDownList,
                Font = inputFont,
                DropDownHeight = 220
            };
            formKart.Controls.Add(cmbKategori);

            formKart.Controls.Add(Etiket("Başlık", 24, 113));
            txtBaslik = new TextBox
            {
                Location = new Point(140, 109),
                Size = new Size(376, 28),
                Font = inputFont,
                MaxLength = 200,
                BorderStyle = BorderStyle.FixedSingle
            };
            formKart.Controls.Add(txtBaslik);

            formKart.Controls.Add(Etiket("Açıklama", 24, 157));
            txtAciklama = new TextBox
            {
                Location = new Point(140, 153),
                Size = new Size(376, 94),
                Font = inputFont,
                Multiline = true,
                ScrollBars = ScrollBars.Vertical,
                MaxLength = 2000,
                BorderStyle = BorderStyle.FixedSingle
            };
            formKart.Controls.Add(txtAciklama);

            formKart.Controls.Add(Etiket("Fiyat (TL)", 24, 269));
            numFiyat = new NumericUpDown
            {
                Location = new Point(140, 265),
                Size = new Size(170, 28),
                Font = inputFont,
                DecimalPlaces = 2,
                Minimum = 0M,
                Maximum = 99999999.99M,
                Increment = 100M,
                ThousandsSeparator = true,
                BorderStyle = BorderStyle.FixedSingle,
                TextAlign = HorizontalAlignment.Right
            };
            formKart.Controls.Add(numFiyat);

            formKart.Controls.Add(Etiket("Durum", 24, 311));
            cmbDurum = new ComboBox
            {
                Location = new Point(140, 307),
                Size = new Size(160, 30),
                DropDownStyle = ComboBoxStyle.DropDownList,
                Font = inputFont
            };
            formKart.Controls.Add(cmbDurum);

            chkFirsat = new CheckBox
            {
                Text = "Fırsat ürünü",
                Location = new Point(326, 309),
                AutoSize = true,
                Font = new Font("Segoe UI", 9.5F),
                ForeColor = Tema.Metin
            };
            formKart.Controls.Add(chkFirsat);

            formKart.Controls.Add(Etiket("Görsel", 24, 355));
            txtGorsel = new TextBox
            {
                Location = new Point(140, 351),
                Size = new Size(238, 28),
                Font = new Font("Segoe UI", 9F),
                ReadOnly = true,
                BackColor = Color.White,
                BorderStyle = BorderStyle.FixedSingle,
                TabStop = false
            };
            formKart.Controls.Add(txtGorsel);

            btnGorselSec = new Button
            {
                Location = new Point(386, 348),
                Size = new Size(130, 34),
                Name = "btnGorselSec",
                Text = "Görsel Seç"
            };
            Tema.ButonuDekore(btnGorselSec, "search", Tema.Lacivert2);
            formKart.Controls.Add(btnGorselSec);

            var lblGorselNot = new Label
            {
                Text = "Görsel seçmezseniz başlığa göre otomatik görsel atanır.",
                Location = new Point(140, 388),
                Size = new Size(376, 26),
                Font = new Font("Segoe UI", 8.5F),
                ForeColor = Tema.Soluk
            };
            formKart.Controls.Add(lblGorselNot);

            lblHata = new Label
            {
                Text = "",
                Location = new Point(24, 420),
                Size = new Size(492, 30),
                Font = new Font("Segoe UI", 8.5F, FontStyle.Bold),
                ForeColor = Tema.Mercan,
                TextAlign = ContentAlignment.MiddleLeft
            };
            formKart.Controls.Add(lblHata);

            btnIptal = new Button
            {
                Location = new Point(256, 456),
                Size = new Size(90, 38),
                Text = "İptal",
                Name = "btnIptal"
            };
            Tema.ButonuDekore(btnIptal, "close", Tema.Lacivert2);
            formKart.Controls.Add(btnIptal);

            btnKaydet = new Button
            {
                Location = new Point(354, 456),
                Size = new Size(162, 38),
                Text = "İlanı Yayınla",
                Name = "btnKaydet"
            };
            Tema.ButonuDekore(btnKaydet, "add", Tema.Turkuaz);
            formKart.Controls.Add(btnKaydet);

            onizlemeKart.Controls.Add(new Label
            {
                Text = "Önizleme",
                Font = new Font("Segoe UI", 12F, FontStyle.Bold),
                ForeColor = Tema.Metin,
                AutoSize = true,
                Location = new Point(18, 16)
            });

            picOnizleme = new PictureBox
            {
                Location = new Point(18, 52),
                Size = new Size(236, 168),
                SizeMode = PictureBoxSizeMode.Zoom,
                BackColor = Color.FromArgb(248, 249, 251),
                BorderStyle = BorderStyle.FixedSingle
            };
            picOnizleme.Paint += (s, e) =>
            {
                if (picOnizleme.Image == null)
                {
                    TextRenderer.DrawText(e.Graphics, "Görsel seçilmedi\r\n(otomatik atanır)",
                        Tema.Yazi, picOnizleme.ClientRectangle, Tema.Soluk,
                        TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.WordBreak);
                }
            };
            onizlemeKart.Controls.Add(picOnizleme);

            lblOnizlemeBaslik = new Label
            {
                Text = "İlan başlığı burada görünecek",
                Location = new Point(18, 232),
                Size = new Size(236, 46),
                Font = new Font("Segoe UI", 11F, FontStyle.Bold),
                ForeColor = Tema.Metin
            };
            onizlemeKart.Controls.Add(lblOnizlemeBaslik);

            lblOnizlemeFiyat = new Label
            {
                Text = "0,00 TL",
                Location = new Point(18, 282),
                Size = new Size(236, 28),
                Font = new Font("Segoe UI", 14F, FontStyle.Bold),
                ForeColor = Tema.TurkuazKoyu
            };
            onizlemeKart.Controls.Add(lblOnizlemeFiyat);

            lblOnizlemeKategori = new Label
            {
                Text = "Kategori: -",
                Location = new Point(18, 318),
                Size = new Size(236, 22),
                Font = new Font("Segoe UI", 9F),
                ForeColor = Tema.Soluk
            };
            onizlemeKart.Controls.Add(lblOnizlemeKategori);

            lblOnizlemeSatici = new Label
            {
                Text = "Satıcı: -",
                Location = new Point(18, 342),
                Size = new Size(236, 22),
                Font = new Font("Segoe UI", 9F),
                ForeColor = Tema.Soluk
            };
            onizlemeKart.Controls.Add(lblOnizlemeSatici);

            lblOnizlemeDurum = new Label
            {
                Text = "Durum: Yayında",
                Location = new Point(18, 366),
                Size = new Size(236, 22),
                Font = new Font("Segoe UI", 9F),
                ForeColor = Tema.Soluk
            };
            onizlemeKart.Controls.Add(lblOnizlemeDurum);

            lblOnizlemeFirsat = new Label
            {
                Text = "",
                Location = new Point(18, 392),
                Size = new Size(236, 22),
                Font = new Font("Segoe UI", 9F, FontStyle.Bold),
                ForeColor = Tema.Mercan
            };
            onizlemeKart.Controls.Add(lblOnizlemeFirsat);

            onizlemeKart.Controls.Add(new Label
            {
                Text = "Yayınlanan ilan ana menü vitrinine düşer; sonradan İlanlar formundan düzenlenebilir veya kaldırılabilir.",
                Location = new Point(18, 430),
                Size = new Size(236, 56),
                Font = new Font("Segoe UI", 8.5F),
                ForeColor = Tema.Soluk
            });

            txtBaslik.TextChanged += (s, e) => OnizlemeyiGuncelle();
            cmbSatici.SelectedIndexChanged += (s, e) => OnizlemeyiGuncelle();
            cmbKategori.SelectedIndexChanged += (s, e) => OnizlemeyiGuncelle();
            numFiyat.ValueChanged += (s, e) => OnizlemeyiGuncelle();
            cmbDurum.SelectedIndexChanged += (s, e) => OnizlemeyiGuncelle();
            chkFirsat.CheckedChanged += (s, e) => OnizlemeyiGuncelle();
            btnGorselSec.Click += (s, e) => GorselSec();
            btnKaydet.Click += (s, e) => Kaydet();
            btnIptal.Click += (s, e) => { DialogResult = DialogResult.Cancel; Close(); };
            CancelButton = btnIptal;
        }

        private Label Etiket(string metin, int x, int y)
        {
            return new Label
            {
                Text = metin,
                Font = Tema.Yazi,
                ForeColor = Tema.Soluk,
                AutoSize = true,
                Location = new Point(x, y)
            };
        }

        private void VerileriYukle()
        {
            try
            {
                DataTable kullanicilar = DbHelper.Listele("usp_Kullanicilar_Listele",
                    DbHelper.Par("@SadeceAktif", 1));
                foreach (DataRow r in kullanicilar.Rows)
                {
                    int id = Convert.ToInt32(r["KullaniciID"]);
                    string ad = r["AdSoyad"] == DBNull.Value ? ("Kullanıcı #" + id) : r["AdSoyad"].ToString();
                    cmbSatici.Items.Add(new Secenek(id, ad + "  (#" + id + ")"));
                }

                DataTable kategoriler = DbHelper.Listele("usp_Kategoriler_Listele");
                foreach (DataRow r in kategoriler.Rows)
                {
                    int id = Convert.ToInt32(r["KategoriID"]);
                    string ad = r["KategoriAdi"] == DBNull.Value ? ("Kategori #" + id) : r["KategoriAdi"].ToString();
                    cmbKategori.Items.Add(new Secenek(id, ad));
                }
            }
            catch (Exception ex)
            {
                Hata("Seçim listeleri yüklenemedi: " + ex.Message);
            }

            cmbDurum.Items.Add(new DurumSecenek("Yayinda", "Yayında"));
            cmbDurum.Items.Add(new DurumSecenek("Teklifli", "Teklifli"));
            cmbDurum.Items.Add(new DurumSecenek("Rezerve", "Rezerve"));
            cmbDurum.Items.Add(new DurumSecenek("Satildi", "Satıldı"));
            cmbDurum.Items.Add(new DurumSecenek("Pasif", "Pasif"));
            cmbDurum.SelectedIndex = 0;
            OnizlemeyiGuncelle();
        }

        private void OnizlemeyiGuncelle()
        {
            if (lblOnizlemeBaslik == null || txtBaslik == null || numFiyat == null)
                return;

            string baslik = txtBaslik.Text.Trim();
            lblOnizlemeBaslik.Text = baslik.Length == 0 ? "İlan başlığı burada görünecek" : baslik;
            lblOnizlemeFiyat.Text = numFiyat.Value.ToString("N2", new CultureInfo("tr-TR")) + " TL";

            Secenek kategori = cmbKategori.SelectedItem as Secenek;
            Secenek satici = cmbSatici.SelectedItem as Secenek;
            DurumSecenek durum = cmbDurum.SelectedItem as DurumSecenek;

            lblOnizlemeKategori.Text = "Kategori: " + (kategori == null ? "-" : kategori.Ad);
            lblOnizlemeSatici.Text = "Satıcı: " + (satici == null ? "-" : satici.Ad);
            lblOnizlemeDurum.Text = "Durum: " + (durum == null ? "-" : durum.Etiket);
            lblOnizlemeFirsat.Text = chkFirsat.Checked ? "Fırsat ürünü olarak işaretlendi" : "";
        }

        private void GorselSec()
        {
            using (var ofd = new OpenFileDialog())
            {
                ofd.Title = "İlan Görseli Seç";
                ofd.Filter = "Resim Dosyaları|*.jpg;*.jpeg;*.png;*.bmp;*.gif|Tüm Dosyalar|*.*";
                if (ofd.ShowDialog(this) != DialogResult.OK)
                    return;

                Image img = ResimYukle(ofd.FileName);
                if (img == null)
                {
                    Hata("Seçilen dosya geçerli bir resim değil.");
                    return;
                }

                _seciliKaynakDosya = ofd.FileName;
                txtGorsel.Text = Path.GetFileName(ofd.FileName);
                picOnizleme.Image = img;
                picOnizleme.Invalidate();
                lblHata.Text = "";
            }
        }

        private static Image ResimYukle(string yol)
        {
            try
            {
                using (var fs = new FileStream(yol, FileMode.Open, FileAccess.Read))
                using (var ms = new MemoryStream())
                {
                    fs.CopyTo(ms);
                    ms.Position = 0;
                    using (var tmp = Image.FromStream(ms))
                    {
                        return new Bitmap(tmp);
                    }
                }
            }
            catch
            {
                return null;
            }
        }

        private void Hata(string mesaj, Control odak = null)
        {
            lblHata.Text = mesaj;
            if (odak != null)
                odak.Focus();
        }

        private void Kaydet()
        {
            lblHata.Text = "";

            Secenek satici = cmbSatici.SelectedItem as Secenek;
            if (satici == null)
            {
                Hata("Lütfen satıcı seçin.", cmbSatici);
                return;
            }

            Secenek kategori = cmbKategori.SelectedItem as Secenek;
            if (kategori == null)
            {
                Hata("Lütfen kategori seçin.", cmbKategori);
                return;
            }

            string baslik = DbHelper.Metin(txtBaslik.Text);
            if (baslik == null)
            {
                Hata("İlan başlığı boş olamaz.", txtBaslik);
                return;
            }

            if (numFiyat.Value <= 0M)
            {
                Hata("Fiyat 0'dan büyük olmalıdır.", numFiyat);
                return;
            }

            DurumSecenek durum = cmbDurum.SelectedItem as DurumSecenek;
            string durumDegeri = durum == null ? "Yayinda" : durum.Deger;
            bool firsat = chkFirsat.Checked;

            string gorselYolu = null;
            string kopyalananYol = null;

            try
            {
                if (!string.IsNullOrEmpty(_seciliKaynakDosya))
                {
                    string uzanti = Path.GetExtension(_seciliKaynakDosya);
                    if (string.IsNullOrEmpty(uzanti))
                        uzanti = ".jpg";

                    string dosyaAdi = "ilan_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + "_" +
                                      Guid.NewGuid().ToString("N").Substring(0, 4) + uzanti.ToLowerInvariant();
                    string assetsKlasoru = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Assets");
                    Directory.CreateDirectory(assetsKlasoru);
                    kopyalananYol = Path.Combine(assetsKlasoru, dosyaAdi);
                    File.Copy(_seciliKaynakDosya, kopyalananYol, true);
                    gorselYolu = "Assets/" + dosyaAdi;
                }

                int id = DbHelper.Ekle("usp_Ilanlar_Ekle",
                    DbHelper.Par("@KullaniciID", satici.Id),
                    DbHelper.Par("@KategoriID", kategori.Id),
                    DbHelper.Par("@Baslik", baslik),
                    DbHelper.Par("@Aciklama", DbHelper.Metin(txtAciklama.Text)),
                    DbHelper.Par("@Fiyat", numFiyat.Value),
                    DbHelper.Par("@Durum", durumDegeri),
                    DbHelper.Par("@FirsatMi", firsat ? 1 : 0),
                    DbHelper.Par("@GorselYolu", gorselYolu));

                YeniIlanID = id;
                DialogResult = DialogResult.OK;
                Close();
            }
            catch (Exception ex)
            {
                if (kopyalananYol != null)
                {
                    try
                    {
                        if (File.Exists(kopyalananYol))
                            File.Delete(kopyalananYol);
                    }
                    catch
                    {
                    }
                }
                Hata("İlan eklenemedi: " + ex.Message);
            }
        }
    }
}

