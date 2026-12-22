namespace IkinciElSatisOtomasyonu.Arayuz
{
    partial class FavorilerForm
    {
        private System.ComponentModel.IContainer components = null;
        protected override void Dispose(bool disposing) { if (disposing && components != null) components.Dispose(); base.Dispose(disposing); }

        private void InitializeComponent()
        {
            this.ustPanel = new System.Windows.Forms.Panel();
            this.lblBaslik = new System.Windows.Forms.Label();
            this.lblAlt = new System.Windows.Forms.Label();
            this.icerik = new System.Windows.Forms.Panel();
            this.ustKart = new System.Windows.Forms.Panel();
            this.lblKullanici = new System.Windows.Forms.Label();
            this.txtKullaniciID = new System.Windows.Forms.TextBox();
            this.lblIlan = new System.Windows.Forms.Label();
            this.txtIlanID = new System.Windows.Forms.TextBox();
            this.btnFavoriEkle = new System.Windows.Forms.Button();
            this.btnFavorileriListele = new System.Windows.Forms.Button();
            this.btnFavoriSil = new System.Windows.Forms.Button();
            this.btnBildirimleriListele = new System.Windows.Forms.Button();
            this.btnOkundu = new System.Windows.Forms.Button();
            this.chkSadeceOkunmamis = new System.Windows.Forms.CheckBox();
            this.solKart = new System.Windows.Forms.Panel();
            this.lblFav = new System.Windows.Forms.Label();
            this.dgvFavoriler = new System.Windows.Forms.DataGridView();
            this.sagKart = new System.Windows.Forms.Panel();
            this.lblBildirim = new System.Windows.Forms.Label();
            this.dgvBildirimler = new System.Windows.Forms.DataGridView();
            this.altPanel = new System.Windows.Forms.Panel();
            this.lblDurum = new System.Windows.Forms.Label();
            this.ustPanel.SuspendLayout();
            this.icerik.SuspendLayout();
            this.ustKart.SuspendLayout();
            this.solKart.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvFavoriler)).BeginInit();
            this.sagKart.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvBildirimler)).BeginInit();
            this.altPanel.SuspendLayout();
            this.SuspendLayout();
            // ustPanel
            this.ustPanel.BackColor = Tema.Lacivert;
            this.ustPanel.Controls.Add(this.lblBaslik);
            this.ustPanel.Controls.Add(this.lblAlt);
            this.ustPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.ustPanel.Size = new System.Drawing.Size(1320, 84);
            // lblBaslik
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = Tema.Baslik;
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(24, 14);
            this.lblBaslik.Text = "Favori İlanlar";
            // lblAlt
            this.lblAlt.AutoSize = true;
            this.lblAlt.Font = new System.Drawing.Font("Segoe UI", 9.5F);
            this.lblAlt.ForeColor = System.Drawing.Color.FromArgb(180, 200, 220);
            this.lblAlt.Location = new System.Drawing.Point(26, 52);
            this.lblAlt.Text = "Kullanıcılar ilanları favoriler. Favori ilanın fiyatı düşünce otomatik bildirim oluşur (trigger).";
            // icerik
            this.icerik.BackColor = Tema.Zemin;
            this.icerik.Controls.Add(this.ustKart);
            this.icerik.Controls.Add(this.solKart);
            this.icerik.Controls.Add(this.sagKart);
            this.icerik.Dock = System.Windows.Forms.DockStyle.Fill;
            this.icerik.Padding = new System.Windows.Forms.Padding(16);
            // ustKart
            this.ustKart.BackColor = System.Drawing.Color.White;
            this.ustKart.Controls.Add(this.lblKullanici);
            this.ustKart.Controls.Add(this.txtKullaniciID);
            this.ustKart.Controls.Add(this.lblIlan);
            this.ustKart.Controls.Add(this.txtIlanID);
            this.ustKart.Controls.Add(this.btnFavoriEkle);
            this.ustKart.Controls.Add(this.btnFavorileriListele);
            this.ustKart.Controls.Add(this.btnFavoriSil);
            this.ustKart.Controls.Add(this.btnBildirimleriListele);
            this.ustKart.Controls.Add(this.btnOkundu);
            this.ustKart.Controls.Add(this.chkSadeceOkunmamis);
            this.ustKart.Location = new System.Drawing.Point(16, 16);
            this.ustKart.Size = new System.Drawing.Size(1288, 72);
            this.ustKart.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            // lblKullanici
            this.lblKullanici.AutoSize = true;
            this.lblKullanici.Font = Tema.Yazi;
            this.lblKullanici.ForeColor = Tema.Soluk;
            this.lblKullanici.Location = new System.Drawing.Point(16, 24);
            this.lblKullanici.Text = "Kullanıcı ID";
            // txtKullaniciID
            this.txtKullaniciID.Font = Tema.Yazi;
            this.txtKullaniciID.Location = new System.Drawing.Point(98, 20);
            this.txtKullaniciID.Size = new System.Drawing.Size(90, 26);
            // lblIlan
            this.lblIlan.AutoSize = true;
            this.lblIlan.Font = Tema.Yazi;
            this.lblIlan.ForeColor = Tema.Soluk;
            this.lblIlan.Location = new System.Drawing.Point(206, 24);
            this.lblIlan.Text = "İlan ID";
            // txtIlanID
            this.txtIlanID.Font = Tema.Yazi;
            this.txtIlanID.Location = new System.Drawing.Point(258, 20);
            this.txtIlanID.Size = new System.Drawing.Size(90, 26);
            // buttons
            this.btnFavoriEkle.Location = new System.Drawing.Point(370, 16);
            this.btnFavoriEkle.Size = new System.Drawing.Size(130, 36);
            this.btnFavoriEkle.Text = "Favoriye Ekle";
            this.btnFavorileriListele.Location = new System.Drawing.Point(508, 16);
            this.btnFavorileriListele.Size = new System.Drawing.Size(130, 36);
            this.btnFavorileriListele.Text = "Favorileri Listele";
            this.btnFavoriSil.Location = new System.Drawing.Point(646, 16);
            this.btnFavoriSil.Size = new System.Drawing.Size(130, 36);
            this.btnFavoriSil.Text = "Favoriden Çıkar";
            this.btnBildirimleriListele.Location = new System.Drawing.Point(792, 16);
            this.btnBildirimleriListele.Size = new System.Drawing.Size(140, 36);
            this.btnBildirimleriListele.Text = "Bildirimleri Listele";
            this.btnOkundu.Location = new System.Drawing.Point(940, 16);
            this.btnOkundu.Size = new System.Drawing.Size(140, 36);
            this.btnOkundu.Text = "Okundu Yap";
            this.chkSadeceOkunmamis.AutoSize = true;
            this.chkSadeceOkunmamis.Font = Tema.Yazi;
            this.chkSadeceOkunmamis.ForeColor = Tema.Soluk;
            this.chkSadeceOkunmamis.Location = new System.Drawing.Point(1095, 24);
            this.chkSadeceOkunmamis.Text = "Sadece okunmamış";
            // solKart
            this.solKart.BackColor = System.Drawing.Color.White;
            this.solKart.Controls.Add(this.lblFav);
            this.solKart.Controls.Add(this.dgvFavoriler);
            this.solKart.Location = new System.Drawing.Point(16, 100);
            this.solKart.Size = new System.Drawing.Size(700, 520);
            this.solKart.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left)));
            // lblFav
            this.lblFav.AutoSize = true;
            this.lblFav.Font = Tema.AltBaslik;
            this.lblFav.ForeColor = Tema.Lacivert;
            this.lblFav.Location = new System.Drawing.Point(14, 14);
            this.lblFav.Text = "Favori İlanlar";
            // dgvFavoriler
            this.dgvFavoriler.Location = new System.Drawing.Point(14, 48);
            this.dgvFavoriler.Size = new System.Drawing.Size(670, 456);
            this.dgvFavoriler.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvFavoriler.ReadOnly = true;
            this.dgvFavoriler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            // sagKart
            this.sagKart.BackColor = System.Drawing.Color.White;
            this.sagKart.Controls.Add(this.lblBildirim);
            this.sagKart.Controls.Add(this.dgvBildirimler);
            this.sagKart.Location = new System.Drawing.Point(732, 100);
            this.sagKart.Size = new System.Drawing.Size(572, 520);
            this.sagKart.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            // lblBildirim
            this.lblBildirim.AutoSize = true;
            this.lblBildirim.Font = Tema.AltBaslik;
            this.lblBildirim.ForeColor = Tema.Lacivert;
            this.lblBildirim.Location = new System.Drawing.Point(14, 14);
            this.lblBildirim.Text = "Fiyat Düşüş Bildirimleri";
            // dgvBildirimler
            this.dgvBildirimler.Location = new System.Drawing.Point(14, 48);
            this.dgvBildirimler.Size = new System.Drawing.Size(542, 456);
            this.dgvBildirimler.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvBildirimler.ReadOnly = true;
            this.dgvBildirimler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            // altPanel
            this.altPanel.BackColor = System.Drawing.Color.White;
            this.altPanel.Controls.Add(this.lblDurum);
            this.altPanel.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.altPanel.Size = new System.Drawing.Size(1320, 40);
            // lblDurum
            this.lblDurum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lblDurum.Font = Tema.Yazi;
            this.lblDurum.ForeColor = Tema.Soluk;
            this.lblDurum.Padding = new System.Windows.Forms.Padding(18, 0, 0, 0);
            this.lblDurum.Text = "Hazır.";
            this.lblDurum.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            // form
            this.BackColor = Tema.Zemin;
            this.ClientSize = new System.Drawing.Size(1320, 760);
            this.Controls.Add(this.icerik);
            this.Controls.Add(this.altPanel);
            this.Controls.Add(this.ustPanel);
            this.MinimumSize = new System.Drawing.Size(1180, 680);
            this.Name = "FavorilerForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Favori İlanlar - 2. El Pazarı";
            this.ustPanel.ResumeLayout(false);
            this.ustPanel.PerformLayout();
            this.icerik.ResumeLayout(false);
            this.ustKart.ResumeLayout(false);
            this.ustKart.PerformLayout();
            this.solKart.ResumeLayout(false);
            this.solKart.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvFavoriler)).EndInit();
            this.sagKart.ResumeLayout(false);
            this.sagKart.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvBildirimler)).EndInit();
            this.altPanel.ResumeLayout(false);
            this.ResumeLayout(false);
        }

        private System.Windows.Forms.Panel ustPanel;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.Label lblAlt;
        private System.Windows.Forms.Panel icerik;
        private System.Windows.Forms.Panel ustKart;
        private System.Windows.Forms.Label lblKullanici;
        private System.Windows.Forms.TextBox txtKullaniciID;
        private System.Windows.Forms.Label lblIlan;
        private System.Windows.Forms.TextBox txtIlanID;
        private System.Windows.Forms.Button btnFavoriEkle;
        private System.Windows.Forms.Button btnFavorileriListele;
        private System.Windows.Forms.Button btnFavoriSil;
        private System.Windows.Forms.Button btnBildirimleriListele;
        private System.Windows.Forms.Button btnOkundu;
        private System.Windows.Forms.CheckBox chkSadeceOkunmamis;
        private System.Windows.Forms.Panel solKart;
        private System.Windows.Forms.Label lblFav;
        private System.Windows.Forms.DataGridView dgvFavoriler;
        private System.Windows.Forms.Panel sagKart;
        private System.Windows.Forms.Label lblBildirim;
        private System.Windows.Forms.DataGridView dgvBildirimler;
        private System.Windows.Forms.Panel altPanel;
        private System.Windows.Forms.Label lblDurum;
    }
}
