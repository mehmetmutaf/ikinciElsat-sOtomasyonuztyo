namespace IkinciElSatisOtomasyonu.Arayuz
{
    partial class AnaMenuForm
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && components != null)
                components.Dispose();
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.ustPanel = new System.Windows.Forms.Panel();
            this.lblMarka = new System.Windows.Forms.Label();
            this.lblAltBaslik = new System.Windows.Forms.Label();
            this.icerikPanel = new System.Windows.Forms.Panel();
            this.tablolarKart = new System.Windows.Forms.Panel();
            this.lblTablolar = new System.Windows.Forms.Label();
            this.tabloFlow = new System.Windows.Forms.FlowLayoutPanel();
            this.btnKategoriler = new System.Windows.Forms.Button();
            this.btnKullanicilar = new System.Windows.Forms.Button();
            this.btnIlanlar = new System.Windows.Forms.Button();
            this.btnTeklifler = new System.Windows.Forms.Button();
            this.btnSiparisler = new System.Windows.Forms.Button();
            this.btnDegerlendirmeler = new System.Windows.Forms.Button();
            this.viewlarKart = new System.Windows.Forms.Panel();
            this.lblViewlar = new System.Windows.Forms.Label();
            this.viewFlow = new System.Windows.Forms.FlowLayoutPanel();
            this.btnVwIlanDetaylari = new System.Windows.Forms.Button();
            this.btnVwEnPahali = new System.Windows.Forms.Button();
            this.btnVwSatinAlan = new System.Windows.Forms.Button();
            this.btnVwIlanVeren = new System.Windows.Forms.Button();
            this.btnVwKategoriSayilari = new System.Windows.Forms.Button();
            this.btnVwSiparisDetaylari = new System.Windows.Forms.Button();
            this.btnVwTeklifDetaylari = new System.Windows.Forms.Button();
            this.btnVwSaticiPuan = new System.Windows.Forms.Button();
            this.btnVwAylikCiro = new System.Windows.Forms.Button();
            this.btnVwFiyatFarki = new System.Windows.Forms.Button();
            this.altPanel = new System.Windows.Forms.Panel();
            this.lblDurum = new System.Windows.Forms.Label();
            this.btnCikis = new System.Windows.Forms.Button();
            this.ustPanel.SuspendLayout();
            this.icerikPanel.SuspendLayout();
            this.tablolarKart.SuspendLayout();
            this.tabloFlow.SuspendLayout();
            this.viewlarKart.SuspendLayout();
            this.viewFlow.SuspendLayout();
            this.altPanel.SuspendLayout();
            this.SuspendLayout();
            // 
            // ustPanel
            // 
            this.ustPanel.BackColor = Tema.Lacivert;
            this.ustPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.ustPanel.Location = new System.Drawing.Point(0, 0);
            this.ustPanel.Name = "ustPanel";
            this.ustPanel.Size = new System.Drawing.Size(1180, 112);
            // 
            // lblMarka
            // 
            this.lblMarka.AutoSize = true;
            this.lblMarka.Font = Tema.Baslik;
            this.lblMarka.ForeColor = System.Drawing.Color.White;
            this.lblMarka.Location = new System.Drawing.Point(30, 18);
            this.lblMarka.Name = "lblMarka";
            this.lblMarka.Text = "2. EL PAZARI";
            // 
            // lblAltBaslik
            // 
            this.lblAltBaslik.AutoSize = true;
            this.lblAltBaslik.Font = new System.Drawing.Font("Segoe UI", 10F);
            this.lblAltBaslik.ForeColor = System.Drawing.Color.FromArgb(148, 163, 184);
            this.lblAltBaslik.Location = new System.Drawing.Point(32, 66);
            this.lblAltBaslik.Name = "lblAltBaslik";
            this.lblAltBaslik.Text = "Alım-satım otomasyonu  ·  Stored Procedure tabanlı yönetim paneli";
            // 
            // icerikPanel
            // 
            this.icerikPanel.AutoScroll = true;
            this.icerikPanel.BackColor = Tema.Zemin;
            this.icerikPanel.Controls.Add(this.tablolarKart);
            this.icerikPanel.Controls.Add(this.viewlarKart);
            this.icerikPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.icerikPanel.Location = new System.Drawing.Point(0, 112);
            this.icerikPanel.Name = "icerikPanel";
            this.icerikPanel.Padding = new System.Windows.Forms.Padding(24);
            // 
            // tablolarKart
            // 
            this.tablolarKart.BackColor = System.Drawing.Color.White;
            this.tablolarKart.Controls.Add(this.lblTablolar);
            this.tablolarKart.Controls.Add(this.tabloFlow);
            this.tablolarKart.Location = new System.Drawing.Point(24, 24);
            this.tablolarKart.Name = "tablolarKart";
            this.tablolarKart.Size = new System.Drawing.Size(520, 590);
            // 
            // lblTablolar
            // 
            this.lblTablolar.AutoSize = true;
            this.lblTablolar.Font = Tema.AltBaslik;
            this.lblTablolar.ForeColor = Tema.Lacivert;
            this.lblTablolar.Location = new System.Drawing.Point(20, 16);
            this.lblTablolar.Text = "Tablolar  —  CRUD işlemleri";
            // 
            // tabloFlow
            // 
            this.tabloFlow.Controls.Add(this.btnKategoriler);
            this.tabloFlow.Controls.Add(this.btnKullanicilar);
            this.tabloFlow.Controls.Add(this.btnIlanlar);
            this.tabloFlow.Controls.Add(this.btnTeklifler);
            this.tabloFlow.Controls.Add(this.btnSiparisler);
            this.tabloFlow.Controls.Add(this.btnDegerlendirmeler);
            this.tabloFlow.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.tabloFlow.Location = new System.Drawing.Point(20, 56);
            this.tabloFlow.Margin = new System.Windows.Forms.Padding(0);
            this.tabloFlow.Name = "tabloFlow";
            this.tabloFlow.Size = new System.Drawing.Size(480, 515);
            this.tabloFlow.WrapContents = false;
            // 
            // tablo butonları
            // 
            this.btnKategoriler.Size = new System.Drawing.Size(455, 54);
            this.btnKategoriler.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnKategoriler.Text = "Kategoriler";
            this.btnKullanicilar.Size = new System.Drawing.Size(455, 54);
            this.btnKullanicilar.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnKullanicilar.Text = "Kullanıcılar";
            this.btnIlanlar.Size = new System.Drawing.Size(455, 54);
            this.btnIlanlar.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnIlanlar.Text = "İlanlar  (trigger'lar)";
            this.btnTeklifler.Size = new System.Drawing.Size(455, 54);
            this.btnTeklifler.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnTeklifler.Text = "Teklifler  (trigger'lar)";
            this.btnSiparisler.Size = new System.Drawing.Size(455, 54);
            this.btnSiparisler.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnSiparisler.Text = "Siparişler  (trigger'lar)";
            this.btnDegerlendirmeler.Size = new System.Drawing.Size(455, 54);
            this.btnDegerlendirmeler.Margin = new System.Windows.Forms.Padding(0, 0, 0, 12);
            this.btnDegerlendirmeler.Text = "Değerlendirmeler";
            // 
            // viewlarKart
            // 
            this.viewlarKart.BackColor = System.Drawing.Color.White;
            this.viewlarKart.Controls.Add(this.lblViewlar);
            this.viewlarKart.Controls.Add(this.viewFlow);
            this.viewlarKart.Location = new System.Drawing.Point(568, 24);
            this.viewlarKart.Name = "viewlarKart";
            this.viewlarKart.Size = new System.Drawing.Size(560, 590);
            // 
            // lblViewlar
            // 
            this.lblViewlar.AutoSize = true;
            this.lblViewlar.Font = Tema.AltBaslik;
            this.lblViewlar.ForeColor = Tema.Lacivert;
            this.lblViewlar.Location = new System.Drawing.Point(20, 16);
            this.lblViewlar.Text = "Raporlar  —  VIEW ekranları";
            // 
            // viewFlow
            // 
            this.viewFlow.Controls.Add(this.btnVwIlanDetaylari);
            this.viewFlow.Controls.Add(this.btnVwEnPahali);
            this.viewFlow.Controls.Add(this.btnVwSatinAlan);
            this.viewFlow.Controls.Add(this.btnVwIlanVeren);
            this.viewFlow.Controls.Add(this.btnVwKategoriSayilari);
            this.viewFlow.Controls.Add(this.btnVwSiparisDetaylari);
            this.viewFlow.Controls.Add(this.btnVwTeklifDetaylari);
            this.viewFlow.Controls.Add(this.btnVwSaticiPuan);
            this.viewFlow.Controls.Add(this.btnVwAylikCiro);
            this.viewFlow.Controls.Add(this.btnVwFiyatFarki);
            this.viewFlow.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.viewFlow.Location = new System.Drawing.Point(20, 56);
            this.viewFlow.Margin = new System.Windows.Forms.Padding(0);
            this.viewFlow.Name = "viewFlow";
            this.viewFlow.Size = new System.Drawing.Size(520, 515);
            this.viewFlow.WrapContents = false;
            // 
            // view butonları
            // 
            this.btnVwIlanDetaylari.Size = new System.Drawing.Size(495, 42);
            this.btnVwEnPahali.Size = new System.Drawing.Size(495, 42);
            this.btnVwSatinAlan.Size = new System.Drawing.Size(495, 42);
            this.btnVwIlanVeren.Size = new System.Drawing.Size(495, 42);
            this.btnVwKategoriSayilari.Size = new System.Drawing.Size(495, 42);
            this.btnVwSiparisDetaylari.Size = new System.Drawing.Size(495, 42);
            this.btnVwTeklifDetaylari.Size = new System.Drawing.Size(495, 42);
            this.btnVwSaticiPuan.Size = new System.Drawing.Size(495, 42);
            this.btnVwAylikCiro.Size = new System.Drawing.Size(495, 42);
            this.btnVwFiyatFarki.Size = new System.Drawing.Size(495, 42);
            this.btnVwIlanDetaylari.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwEnPahali.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwSatinAlan.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwIlanVeren.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwKategoriSayilari.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwSiparisDetaylari.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwTeklifDetaylari.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwSaticiPuan.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwAylikCiro.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwFiyatFarki.Margin = new System.Windows.Forms.Padding(0, 0, 0, 8);
            this.btnVwIlanDetaylari.Text = "İlan Detayları";
            this.btnVwEnPahali.Text = "En Pahalı 2 Ürün";
            this.btnVwSatinAlan.Text = "En Çok Ürün Satın Alan Müşteriler";
            this.btnVwIlanVeren.Text = "En Çok İlan Veren Satıcılar";
            this.btnVwKategoriSayilari.Text = "Kategoriye Göre Ürün Sayıları";
            this.btnVwSiparisDetaylari.Text = "Sipariş Detayları";
            this.btnVwTeklifDetaylari.Text = "Teklif Detayları";
            this.btnVwSaticiPuan.Text = "Satıcı Değerlendirme Özeti";
            this.btnVwAylikCiro.Text = "Aylık Satış Özeti";
            this.btnVwFiyatFarki.Text = "Fiyat Altında Bekleyen Teklifler";
            // 
            // altPanel
            // 
            this.altPanel.BackColor = System.Drawing.Color.White;
            this.altPanel.Controls.Add(this.lblDurum);
            this.altPanel.Controls.Add(this.btnCikis);
            this.altPanel.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.altPanel.Location = new System.Drawing.Point(0, 702);
            this.altPanel.Name = "altPanel";
            this.altPanel.Size = new System.Drawing.Size(1180, 44);
            // 
            // lblDurum
            // 
            this.lblDurum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lblDurum.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.lblDurum.ForeColor = Tema.Soluk;
            this.lblDurum.Location = new System.Drawing.Point(0, 0);
            this.lblDurum.Name = "lblDurum";
            this.lblDurum.Padding = new System.Windows.Forms.Padding(24, 0, 0, 0);
            this.lblDurum.Text = "Veri tabanı bağlantısı kontrol ediliyor...";
            this.lblDurum.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            // 
            // btnCikis
            // 
            this.btnCikis.Dock = System.Windows.Forms.DockStyle.Right;
            this.btnCikis.Location = new System.Drawing.Point(1070, 0);
            this.btnCikis.Name = "btnCikis";
            this.btnCikis.Size = new System.Drawing.Size(110, 44);
            this.btnCikis.Text = "Çıkış";
            // 
            // AnaMenuForm
            // 
            this.BackColor = Tema.Zemin;
            this.ClientSize = new System.Drawing.Size(1180, 746);
            this.Controls.Add(this.icerikPanel);
            this.Controls.Add(this.altPanel);
            this.Controls.Add(this.ustPanel);
            this.MinimumSize = new System.Drawing.Size(1020, 660);
            this.Name = "AnaMenuForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "2. El Pazarı — Yönetim Paneli";
            this.ustPanel.ResumeLayout(false);
            this.ustPanel.PerformLayout();
            this.icerikPanel.ResumeLayout(false);
            this.tablolarKart.ResumeLayout(false);
            this.tablolarKart.PerformLayout();
            this.tabloFlow.ResumeLayout(false);
            this.viewlarKart.ResumeLayout(false);
            this.viewlarKart.PerformLayout();
            this.viewFlow.ResumeLayout(false);
            this.altPanel.ResumeLayout(false);
            this.ResumeLayout(false);
        }

        private System.Windows.Forms.Panel ustPanel;
        private System.Windows.Forms.Label lblMarka;
        private System.Windows.Forms.Label lblAltBaslik;
        private System.Windows.Forms.Panel icerikPanel;
        private System.Windows.Forms.Panel tablolarKart;
        private System.Windows.Forms.Label lblTablolar;
        private System.Windows.Forms.FlowLayoutPanel tabloFlow;
        private System.Windows.Forms.Button btnKategoriler;
        private System.Windows.Forms.Button btnKullanicilar;
        private System.Windows.Forms.Button btnIlanlar;
        private System.Windows.Forms.Button btnTeklifler;
        private System.Windows.Forms.Button btnSiparisler;
        private System.Windows.Forms.Button btnDegerlendirmeler;
        private System.Windows.Forms.Panel viewlarKart;
        private System.Windows.Forms.Label lblViewlar;
        private System.Windows.Forms.FlowLayoutPanel viewFlow;
        private System.Windows.Forms.Button btnVwIlanDetaylari;
        private System.Windows.Forms.Button btnVwEnPahali;
        private System.Windows.Forms.Button btnVwSatinAlan;
        private System.Windows.Forms.Button btnVwIlanVeren;
        private System.Windows.Forms.Button btnVwKategoriSayilari;
        private System.Windows.Forms.Button btnVwSiparisDetaylari;
        private System.Windows.Forms.Button btnVwTeklifDetaylari;
        private System.Windows.Forms.Button btnVwSaticiPuan;
        private System.Windows.Forms.Button btnVwAylikCiro;
        private System.Windows.Forms.Button btnVwFiyatFarki;
        private System.Windows.Forms.Panel altPanel;
        private System.Windows.Forms.Label lblDurum;
        private System.Windows.Forms.Button btnCikis;
    }
}
