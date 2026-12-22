using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using IkinciElSatisOtomasyonu.Veri;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Kategori vitrin ekranı. Kategori seçilince o kategoriye ait ilanlar
    /// şehir/satıcı bilgisiyle listelenir. Tüm veriler SP üzerinden okunur.
    /// </summary>
    public partial class KategoriVitrinForm : Form
    {
        private int? _seciliKategoriId;
        private string _seciliKategoriAdi;

        public KategoriVitrinForm() : this(null, null) { }

        public KategoriVitrinForm(int? kategoriId, string kategoriAdi)
        {
            _seciliKategoriId = kategoriId;
            _seciliKategoriAdi = kategoriAdi;
            InitializeComponent();

            Tema.KartYap(solKart);
            Tema.KartYap(sagKart);
            Tema.DgvStil(dgvKategoriler);
            Tema.DgvStil(dgvIlanlar);
            Tema.ButonuDekore(btnListele, "search", Tema.TurkuazKoyu);
            Tema.ButonuDekore(btnTumunuGoster, "list", Tema.Lacivert2);
            Tema.ButonuDekore(btnYenile, "refresh", Tema.Lacivert2);

            dgvKategoriler.CellClick += (s, e) => KategoriSec();
            dgvKategoriler.CellDoubleClick += (s, e) => KategoriSec();
            dgvIlanlar.CellDoubleClick += (s, e) => IlanDetayGoster();
            btnListele.Click += (s, e) => IlanlariYukle();
            btnTumunuGoster.Click += (s, e) => { _seciliKategoriId = null; _seciliKategoriAdi = "Tüm Kategoriler"; lblSeciliKategori.Text = "Tüm Kategoriler"; IlanlariYukle(); };
            btnYenile.Click += (s, e) => { KategorileriYukle(); IlanlariYukle(); };
            txtArama.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; IlanlariYukle(); } };
            txtSehir.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; IlanlariYukle(); } };

            Shown += (s, e) =>
            {
                KategorileriYukle();
                if (_seciliKategoriId.HasValue)
                    lblSeciliKategori.Text = _seciliKategoriAdi ?? ("Kategori #" + _seciliKategoriId.Value);
                else
                    lblSeciliKategori.Text = "Tüm Kategoriler";
                IlanlariYukle();
            };
        }

        private void KategorileriYukle()
        {
            try
            {
                var dt = DbHelper.Listele("usp_Kategoriler_Listele");
                dgvKategoriler.DataSource = dt;
                if (dgvKategoriler.Columns.Contains("KategoriID")) dgvKategoriler.Columns["KategoriID"].HeaderText = "No";
                if (dgvKategoriler.Columns.Contains("KategoriAdi")) dgvKategoriler.Columns["KategoriAdi"].HeaderText = "Kategori";
                if (dgvKategoriler.Columns.Contains("UstKategoriID")) dgvKategoriler.Columns["UstKategoriID"].Visible = false;
                if (dgvKategoriler.Columns.Contains("Aciklama")) dgvKategoriler.Columns["Aciklama"].Visible = false;
                if (dgvKategoriler.Columns.Contains("OlusturmaTarihi")) dgvKategoriler.Columns["OlusturmaTarihi"].Visible = false;

                // önceden seçili kategori varsa satırı seç
                if (_seciliKategoriId.HasValue)
                {
                    foreach (DataGridViewRow row in dgvKategoriler.Rows)
                    {
                        if (row.Cells["KategoriID"].Value != null && Convert.ToInt32(row.Cells["KategoriID"].Value) == _seciliKategoriId.Value)
                        {
                            row.Selected = true;
                            dgvKategoriler.CurrentCell = row.Cells[0];
                            break;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblDurum.Text = "Kategoriler yüklenemedi: " + ex.Message;
                lblDurum.ForeColor = Tema.Mercan;
            }
        }

        private void KategoriSec()
        {
            if (dgvKategoriler.CurrentRow == null) return;
            var row = dgvKategoriler.CurrentRow;
            if (row.Cells["KategoriID"].Value == null) return;
            _seciliKategoriId = Convert.ToInt32(row.Cells["KategoriID"].Value);
            _seciliKategoriAdi = row.Cells["KategoriAdi"].Value == null ? "" : row.Cells["KategoriAdi"].Value.ToString();
            lblSeciliKategori.Text = _seciliKategoriAdi;
            IlanlariYukle();
        }

        private void IlanlariYukle()
        {
            try
            {
                var dt = DbHelper.Listele("usp_Ilanlar_VitrinListele",
                    DbHelper.Par("@KategoriID", _seciliKategoriId),
                    DbHelper.Par("@Sehir", DbHelper.Metin(txtSehir.Text)),
                    DbHelper.Par("@Baslik", DbHelper.Metin(txtArama.Text)),
                    DbHelper.Par("@SadeceAktif", 1));

                dgvIlanlar.DataSource = dt;
                if (dgvIlanlar.Columns.Contains("IlanID")) dgvIlanlar.Columns["IlanID"].HeaderText = "No";
                if (dgvIlanlar.Columns.Contains("Baslik")) { dgvIlanlar.Columns["Baslik"].HeaderText = "İlan"; dgvIlanlar.Columns["Baslik"].Width = 220; }
                if (dgvIlanlar.Columns.Contains("Fiyat")) { dgvIlanlar.Columns["Fiyat"].HeaderText = "Fiyat (TL)"; dgvIlanlar.Columns["Fiyat"].DefaultCellStyle.Format = "N2"; }
                if (dgvIlanlar.Columns.Contains("Durum")) dgvIlanlar.Columns["Durum"].HeaderText = "Durum";
                if (dgvIlanlar.Columns.Contains("FirsatMi")) dgvIlanlar.Columns["FirsatMi"].HeaderText = "Fırsat";
                if (dgvIlanlar.Columns.Contains("IlanTarihi")) { dgvIlanlar.Columns["IlanTarihi"].HeaderText = "Tarih"; dgvIlanlar.Columns["IlanTarihi"].DefaultCellStyle.Format = "dd.MM.yyyy"; }
                if (dgvIlanlar.Columns.Contains("KategoriAdi")) dgvIlanlar.Columns["KategoriAdi"].HeaderText = "Kategori";
                if (dgvIlanlar.Columns.Contains("SaticiAdi")) dgvIlanlar.Columns["SaticiAdi"].HeaderText = "Satıcı";
                if (dgvIlanlar.Columns.Contains("Sehir")) dgvIlanlar.Columns["Sehir"].HeaderText = "Şehir";
                if (dgvIlanlar.Columns.Contains("Aciklama")) { dgvIlanlar.Columns["Aciklama"].HeaderText = "Açıklama"; dgvIlanlar.Columns["Aciklama"].Width = 260; }

                string kat = _seciliKategoriAdi ?? "Tüm Kategoriler";
                lblDurum.Text = kat + " · " + dt.Rows.Count + " ilan bulundu. (İlan satırına çift tıklayınca detay açılır)";
                lblDurum.ForeColor = Tema.TurkuazKoyu;
                Text = kat + " - İlanlar | 2. El Pazarı";
            }
            catch (Exception ex)
            {
                lblDurum.Text = "İlanlar yüklenemedi: " + ex.Message;
                lblDurum.ForeColor = Tema.Mercan;
                MessageBox.Show(this, "İlanlar yüklenemedi:\n" + ex.Message, "Hata",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void IlanDetayGoster()
        {
            if (dgvIlanlar.CurrentRow == null) return;
            var row = dgvIlanlar.CurrentRow;
            if (row.Cells["IlanID"].Value == null) return;
            int ilanId = Convert.ToInt32(row.Cells["IlanID"].Value);
            try
            {
                var dt = DbHelper.Listele("usp_vw_IlanDetaylari_Listele", DbHelper.Par("@IlanID", ilanId));
                if (dt.Rows.Count == 0) { MessageBox.Show(this, "İlan detayı bulunamadı.", "Bilgi"); return; }
                var r = dt.Rows[0];
                string mesaj =
                    "İlan: " + r["Baslik"] + Environment.NewLine +
                    "Kategori: " + r["KategoriAdi"] + Environment.NewLine +
                    "Fiyat: " + Convert.ToDecimal(r["Fiyat"]).ToString("N2") + " TL" + Environment.NewLine +
                    "Durum: " + r["Durum"] + (Convert.ToInt32(r["FirsatMi"]) == 1 ? "  (FIRSAT)" : "") + Environment.NewLine +
                    "Satıcı: " + r["SaticiAdi"] + " (" + r["SaticiSehri"] + ")" + Environment.NewLine +
                    "Tarih: " + Convert.ToDateTime(r["IlanTarihi"]).ToString("dd.MM.yyyy HH:mm") + Environment.NewLine +
                    Environment.NewLine +
                    "Açıklama:" + Environment.NewLine + (r["Aciklama"] == DBNull.Value ? "-" : r["Aciklama"].ToString());

                MessageBox.Show(this, mesaj, "İlan Detayı", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex)
            {
                MessageBox.Show(this, "Detay yüklenemedi:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}
