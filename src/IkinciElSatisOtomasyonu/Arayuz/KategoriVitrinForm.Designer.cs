namespace IkinciElSatisOtomasyonu.Arayuz
{
    partial class KategoriVitrinForm
    {
        private System.ComponentModel.IContainer components = null;
        protected override void Dispose(bool disposing) { if (disposing && components != null) components.Dispose(); base.Dispose(disposing); }

        private void InitializeComponent()
        {
            this.ustPanel = new System.Windows.Forms.Panel();
            this.lblBaslik = new System.Windows.Forms.Label();
            this.lblAlt = new System.Windows.Forms.Label();
            this.icerik = new System.Windows.Forms.Panel();
            this.solKart = new System.Windows.Forms.Panel();
            this.lblKatBaslik = new System.Windows.Forms.Label();
            this.dgvKategoriler = new System.Windows.Forms.DataGridView();
            this.sagKart = new System.Windows.Forms.Panel();
            this.lblSeciliKategori = new System.Windows.Forms.Label();
            this.lblArama = new System.Windows.Forms.Label();
            this.txtArama = new System.Windows.Forms.TextBox();
            this.lblSehir = new System.Windows.Forms.Label();
            this.txtSehir = new System.Windows.Forms.TextBox();
            this.btnListele = new System.Windows.Forms.Button();
            this.btnTumunuGoster = new System.Windows.Forms.Button();
            this.btnYenile = new System.Windows.Forms.Button();
            this.dgvIlanlar = new System.Windows.Forms.DataGridView();
            this.altPanel = new System.Windows.Forms.Panel();
            this.lblDurum = new System.Windows.Forms.Label();
            this.ustPanel.SuspendLayout();
            this.icerik.SuspendLayout();
            this.solKart.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvKategoriler)).BeginInit();
            this.sagKart.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvIlanlar)).BeginInit();
            this.altPanel.SuspendLayout();
            this.SuspendLayout();
            // ustPanel
            this.ustPanel.BackColor = Tema.Lacivert;
            this.ustPanel.Controls.Add(this.lblBaslik);
            this.ustPanel.Controls.Add(this.lblAlt);
            this.ustPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.ustPanel.Size = new System.Drawing.Size(1280, 84);
            // lblBaslik
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = Tema.Baslik;
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(24, 14);
            this.lblBaslik.Text = "İlanları Keşfet";
            // lblAlt
            this.lblAlt.AutoSize = true;
            this.lblAlt.Font = new System.Drawing.Font("Segoe UI", 9.5F);
            this.lblAlt.ForeColor = System.Drawing.Color.FromArgb(180, 200, 220);
            this.lblAlt.Location = new System.Drawing.Point(26, 52);
            this.lblAlt.Text = "Kategori seçin, farklı şehirlerden ilanları inceleyin.";
            // icerik
            this.icerik.BackColor = Tema.Zemin;
            this.icerik.Controls.Add(this.solKart);
            this.icerik.Controls.Add(this.sagKart);
            this.icerik.Dock = System.Windows.Forms.DockStyle.Fill;
            this.icerik.Padding = new System.Windows.Forms.Padding(16);
            // solKart
            this.solKart.BackColor = System.Drawing.Color.White;
            this.solKart.Controls.Add(this.lblKatBaslik);
            this.solKart.Controls.Add(this.dgvKategoriler);
            this.solKart.Location = new System.Drawing.Point(16, 16);
            this.solKart.Size = new System.Drawing.Size(320, 600);
            this.solKart.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left)));
            // lblKatBaslik
            this.lblKatBaslik.AutoSize = true;
            this.lblKatBaslik.Font = Tema.AltBaslik;
            this.lblKatBaslik.ForeColor = Tema.Lacivert;
            this.lblKatBaslik.Location = new System.Drawing.Point(14, 14);
            this.lblKatBaslik.Text = "Kategoriler";
            // dgvKategoriler
            this.dgvKategoriler.Location = new System.Drawing.Point(14, 48);
            this.dgvKategoriler.Size = new System.Drawing.Size(290, 536);
            this.dgvKategoriler.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvKategoriler.ReadOnly = true;
            this.dgvKategoriler.MultiSelect = false;
            this.dgvKategoriler.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            // sagKart
            this.sagKart.BackColor = System.Drawing.Color.White;
            this.sagKart.Controls.Add(this.lblSeciliKategori);
            this.sagKart.Controls.Add(this.lblArama);
            this.sagKart.Controls.Add(this.txtArama);
            this.sagKart.Controls.Add(this.lblSehir);
            this.sagKart.Controls.Add(this.txtSehir);
            this.sagKart.Controls.Add(this.btnListele);
            this.sagKart.Controls.Add(this.btnTumunuGoster);
            this.sagKart.Controls.Add(this.btnYenile);
            this.sagKart.Controls.Add(this.dgvIlanlar);
            this.sagKart.Location = new System.Drawing.Point(352, 16);
            this.sagKart.Size = new System.Drawing.Size(912, 600);
            this.sagKart.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            // lblSeciliKategori
            this.lblSeciliKategori.AutoSize = true;
            this.lblSeciliKategori.Font = Tema.AltBaslik;
            this.lblSeciliKategori.ForeColor = Tema.Lacivert;
            this.lblSeciliKategori.Location = new System.Drawing.Point(14, 14);
            this.lblSeciliKategori.Text = "Tüm Kategoriler";
            // lblArama
            this.lblArama.AutoSize = true;
            this.lblArama.Font = Tema.Yazi;
            this.lblArama.ForeColor = Tema.Soluk;
            this.lblArama.Location = new System.Drawing.Point(16, 54);
            this.lblArama.Text = "İlan ara";
            // txtArama
            this.txtArama.Font = Tema.Yazi;
            this.txtArama.Location = new System.Drawing.Point(76, 50);
            this.txtArama.Size = new System.Drawing.Size(220, 26);
            // lblSehir
            this.lblSehir.AutoSize = true;
            this.lblSehir.Font = Tema.Yazi;
            this.lblSehir.ForeColor = Tema.Soluk;
            this.lblSehir.Location = new System.Drawing.Point(314, 54);
            this.lblSehir.Text = "Şehir";
            // txtSehir
            this.txtSehir.Font = Tema.Yazi;
            this.txtSehir.Location = new System.Drawing.Point(360, 50);
            this.txtSehir.Size = new System.Drawing.Size(160, 26);
            // btnListele
            this.btnListele.Location = new System.Drawing.Point(536, 46);
            this.btnListele.Size = new System.Drawing.Size(120, 34);
            this.btnListele.Text = "Ara / Filtrele";
            // btnTumunuGoster
            this.btnTumunuGoster.Location = new System.Drawing.Point(664, 46);
            this.btnTumunuGoster.Size = new System.Drawing.Size(120, 34);
            this.btnTumunuGoster.Text = "Tümünü Göster";
            // btnYenile
            this.btnYenile.Location = new System.Drawing.Point(792, 46);
            this.btnYenile.Size = new System.Drawing.Size(100, 34);
            this.btnYenile.Text = "Yenile";
            // dgvIlanlar
            this.dgvIlanlar.Location = new System.Drawing.Point(14, 92);
            this.dgvIlanlar.Size = new System.Drawing.Size(882, 492);
            this.dgvIlanlar.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvIlanlar.ReadOnly = true;
            this.dgvIlanlar.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgvIlanlar.MultiSelect = false;
            // altPanel
            this.altPanel.BackColor = System.Drawing.Color.White;
            this.altPanel.Controls.Add(this.lblDurum);
            this.altPanel.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.altPanel.Size = new System.Drawing.Size(1280, 40);
            // lblDurum
            this.lblDurum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lblDurum.Font = Tema.Yazi;
            this.lblDurum.ForeColor = Tema.Soluk;
            this.lblDurum.Padding = new System.Windows.Forms.Padding(18, 0, 0, 0);
            this.lblDurum.Text = "Hazır.";
            this.lblDurum.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            // form
            this.BackColor = Tema.Zemin;
            this.ClientSize = new System.Drawing.Size(1280, 724);
            this.Controls.Add(this.icerik);
            this.Controls.Add(this.altPanel);
            this.Controls.Add(this.ustPanel);
            this.MinimumSize = new System.Drawing.Size(1100, 650);
            this.Name = "KategoriVitrinForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "İlanları Keşfet - 2. El Pazarı";
            this.ustPanel.ResumeLayout(false);
            this.ustPanel.PerformLayout();
            this.icerik.ResumeLayout(false);
            this.solKart.ResumeLayout(false);
            this.solKart.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvKategoriler)).EndInit();
            this.sagKart.ResumeLayout(false);
            this.sagKart.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgvIlanlar)).EndInit();
            this.altPanel.ResumeLayout(false);
            this.ResumeLayout(false);
        }

        private System.Windows.Forms.Panel ustPanel;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.Label lblAlt;
        private System.Windows.Forms.Panel icerik;
        private System.Windows.Forms.Panel solKart;
        private System.Windows.Forms.Label lblKatBaslik;
        private System.Windows.Forms.DataGridView dgvKategoriler;
        private System.Windows.Forms.Panel sagKart;
        private System.Windows.Forms.Label lblSeciliKategori;
        private System.Windows.Forms.Label lblArama;
        private System.Windows.Forms.TextBox txtArama;
        private System.Windows.Forms.Label lblSehir;
        private System.Windows.Forms.TextBox txtSehir;
        private System.Windows.Forms.Button btnListele;
        private System.Windows.Forms.Button btnTumunuGoster;
        private System.Windows.Forms.Button btnYenile;
        private System.Windows.Forms.DataGridView dgvIlanlar;
        private System.Windows.Forms.Panel altPanel;
        private System.Windows.Forms.Label lblDurum;
    }
}
