namespace IkinciElSatisOtomasyonu.Arayuz
{
    partial class TabloForm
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
            this.lblBaslik = new System.Windows.Forms.Label();
            this.lblAciklama = new System.Windows.Forms.Label();
            this.icerikPanel = new System.Windows.Forms.Panel();
            this.solKart = new System.Windows.Forms.Panel();
            this.lblFormBaslik = new System.Windows.Forms.Label();
            this.alanFlow = new System.Windows.Forms.FlowLayoutPanel();
            this.sagKart = new System.Windows.Forms.Panel();
            this.lblListeBaslik = new System.Windows.Forms.Label();
            this.lblFiltre = new System.Windows.Forms.Label();
            this.txtFiltre = new System.Windows.Forms.TextBox();
            this.btnListele = new System.Windows.Forms.Button();
            this.dgv = new System.Windows.Forms.DataGridView();
            this.triggerKart = new System.Windows.Forms.Panel();
            this.lblTriggerBaslik = new System.Windows.Forms.Label();
            this.lblTriggerSonuc = new System.Windows.Forms.Label();
            this.altPanel = new System.Windows.Forms.Panel();
            this.crudFlow = new System.Windows.Forms.FlowLayoutPanel();
            this.btnEkle = new System.Windows.Forms.Button();
            this.btnGuncelle = new System.Windows.Forms.Button();
            this.btnSil = new System.Windows.Forms.Button();
            this.ekstraFlow = new System.Windows.Forms.FlowLayoutPanel();
            this.lblDurum = new System.Windows.Forms.Label();
            this.ustPanel.SuspendLayout();
            this.icerikPanel.SuspendLayout();
            this.solKart.SuspendLayout();
            this.sagKart.SuspendLayout();
            this.triggerKart.SuspendLayout();
            this.altPanel.SuspendLayout();
            this.crudFlow.SuspendLayout();
            this.ekstraFlow.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).BeginInit();
            this.SuspendLayout();
            // 
            // ustPanel
            // 
            this.ustPanel.BackColor = Tema.Lacivert;
            this.ustPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.ustPanel.Location = new System.Drawing.Point(0, 0);
            this.ustPanel.Name = "ustPanel";
            this.ustPanel.Size = new System.Drawing.Size(1120, 96);
            // 
            // lblBaslik
            // 
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = Tema.Baslik;
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(26, 14);
            this.lblBaslik.Name = "lblBaslik";
            this.lblBaslik.Text = "Tablo";
            // 
            // lblAciklama
            // 
            this.lblAciklama.AutoSize = true;
            this.lblAciklama.Font = new System.Drawing.Font("Segoe UI", 9.5F);
            this.lblAciklama.ForeColor = System.Drawing.Color.FromArgb(148, 163, 184);
            this.lblAciklama.Location = new System.Drawing.Point(28, 60);
            this.lblAciklama.Name = "lblAciklama";
            this.lblAciklama.Text = "Açıklama";
            // 
            // icerikPanel
            // 
            this.icerikPanel.AutoScroll = true;
            this.icerikPanel.BackColor = Tema.Zemin;
            this.icerikPanel.Controls.Add(this.solKart);
            this.icerikPanel.Controls.Add(this.sagKart);
            this.icerikPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.icerikPanel.Location = new System.Drawing.Point(0, 96);
            this.icerikPanel.Name = "icerikPanel";
            this.icerikPanel.Padding = new System.Windows.Forms.Padding(20);
            // 
            // solKart
            // 
            this.solKart.BackColor = System.Drawing.Color.White;
            this.solKart.Controls.Add(this.lblFormBaslik);
            this.solKart.Controls.Add(this.alanFlow);
            this.solKart.Location = new System.Drawing.Point(20, 16);
            this.solKart.Name = "solKart";
            this.solKart.Size = new System.Drawing.Size(400, 568);
            // 
            // lblFormBaslik
            // 
            this.lblFormBaslik.AutoSize = true;
            this.lblFormBaslik.Font = Tema.AltBaslik;
            this.lblFormBaslik.ForeColor = Tema.Lacivert;
            this.lblFormBaslik.Location = new System.Drawing.Point(18, 16);
            this.lblFormBaslik.Text = "Kayıt bilgileri";
            // 
            // alanFlow
            // 
            this.alanFlow.AutoScroll = true;
            this.alanFlow.FlowDirection = System.Windows.Forms.FlowDirection.TopDown;
            this.alanFlow.Location = new System.Drawing.Point(18, 54);
            this.alanFlow.Margin = new System.Windows.Forms.Padding(0);
            this.alanFlow.Name = "alanFlow";
            this.alanFlow.Size = new System.Drawing.Size(364, 496);
            this.alanFlow.WrapContents = false;
            // 
            // sagKart
            // 
            this.sagKart.BackColor = System.Drawing.Color.White;
            this.sagKart.Controls.Add(this.lblListeBaslik);
            this.sagKart.Controls.Add(this.lblFiltre);
            this.sagKart.Controls.Add(this.txtFiltre);
            this.sagKart.Controls.Add(this.btnListele);
            this.sagKart.Controls.Add(this.dgv);
            this.sagKart.Controls.Add(this.triggerKart);
            this.sagKart.Location = new System.Drawing.Point(438, 16);
            this.sagKart.Name = "sagKart";
            this.sagKart.Size = new System.Drawing.Size(650, 568);
            // 
            // lblListeBaslik
            // 
            this.lblListeBaslik.AutoSize = true;
            this.lblListeBaslik.Font = Tema.AltBaslik;
            this.lblListeBaslik.ForeColor = Tema.Lacivert;
            this.lblListeBaslik.Location = new System.Drawing.Point(16, 14);
            this.lblListeBaslik.Text = "Kayıtlar";
            // 
            // lblFiltre
            // 
            this.lblFiltre.AutoSize = true;
            this.lblFiltre.Font = Tema.Yazi;
            this.lblFiltre.ForeColor = Tema.Soluk;
            this.lblFiltre.Location = new System.Drawing.Point(18, 52);
            this.lblFiltre.Text = "Filtre";
            // 
            // txtFiltre
            // 
            this.txtFiltre.Font = Tema.Yazi;
            this.txtFiltre.Location = new System.Drawing.Point(74, 48);
            this.txtFiltre.Name = "txtFiltre";
            this.txtFiltre.Size = new System.Drawing.Size(250, 26);
            // 
            // btnListele
            // 
            this.btnListele.Location = new System.Drawing.Point(338, 46);
            this.btnListele.Name = "btnListele";
            this.btnListele.Size = new System.Drawing.Size(130, 32);
            this.btnListele.Text = "Listele";
            // 
            // dgv
            // 
            this.dgv.Location = new System.Drawing.Point(16, 92);
            this.dgv.Name = "dgv";
            this.dgv.Size = new System.Drawing.Size(618, 370);
            // 
            // triggerKart
            // 
            this.triggerKart.BackColor = System.Drawing.Color.FromArgb(240, 253, 250);
            this.triggerKart.Controls.Add(this.lblTriggerBaslik);
            this.triggerKart.Controls.Add(this.lblTriggerSonuc);
            this.triggerKart.Location = new System.Drawing.Point(16, 476);
            this.triggerKart.Name = "triggerKart";
            this.triggerKart.Size = new System.Drawing.Size(618, 76);
            this.triggerKart.Visible = false;
            // 
            // lblTriggerBaslik
            // 
            this.lblTriggerBaslik.AutoSize = true;
            this.lblTriggerBaslik.Font = Tema.YaziKalın;
            this.lblTriggerBaslik.ForeColor = Tema.TurkuazKoyu;
            this.lblTriggerBaslik.Location = new System.Drawing.Point(12, 10);
            this.lblTriggerBaslik.Text = "Trigger işlemleri";
            // 
            // lblTriggerSonuc
            // 
            this.lblTriggerSonuc.Font = Tema.Yazi;
            this.lblTriggerSonuc.ForeColor = Tema.Metin;
            this.lblTriggerSonuc.Location = new System.Drawing.Point(12, 34);
            this.lblTriggerSonuc.Size = new System.Drawing.Size(590, 34);
            this.lblTriggerSonuc.Text = "";
            // 
            // altPanel
            // 
            this.altPanel.BackColor = System.Drawing.Color.White;
            this.altPanel.Controls.Add(this.lblDurum);
            this.altPanel.Controls.Add(this.ekstraFlow);
            this.altPanel.Controls.Add(this.crudFlow);
            this.altPanel.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.altPanel.Location = new System.Drawing.Point(0, 704);
            this.altPanel.Name = "altPanel";
            this.altPanel.Size = new System.Drawing.Size(1120, 56);
            // 
            // crudFlow
            // 
            this.crudFlow.Controls.Add(this.btnEkle);
            this.crudFlow.Controls.Add(this.btnGuncelle);
            this.crudFlow.Controls.Add(this.btnSil);
            this.crudFlow.Dock = System.Windows.Forms.DockStyle.Left;
            this.crudFlow.Location = new System.Drawing.Point(0, 0);
            this.crudFlow.Name = "crudFlow";
            this.crudFlow.Padding = new System.Windows.Forms.Padding(12, 9, 0, 9);
            this.crudFlow.Size = new System.Drawing.Size(420, 56);
            this.crudFlow.WrapContents = false;
            // 
            // btnEkle
            // 
            this.btnEkle.Size = new System.Drawing.Size(122, 38);
            this.btnEkle.Margin = new System.Windows.Forms.Padding(0, 0, 8, 0);
            this.btnEkle.Text = "Ekle";
            // 
            // btnGuncelle
            // 
            this.btnGuncelle.Size = new System.Drawing.Size(122, 38);
            this.btnGuncelle.Margin = new System.Windows.Forms.Padding(0, 0, 8, 0);
            this.btnGuncelle.Text = "Güncelle";
            // 
            // btnSil
            // 
            this.btnSil.Size = new System.Drawing.Size(122, 38);
            this.btnSil.Margin = new System.Windows.Forms.Padding(0, 0, 8, 0);
            this.btnSil.Text = "Sil";
            // 
            // ekstraFlow
            // 
            this.ekstraFlow.Dock = System.Windows.Forms.DockStyle.Left;
            this.ekstraFlow.Location = new System.Drawing.Point(420, 0);
            this.ekstraFlow.Name = "ekstraFlow";
            this.ekstraFlow.Padding = new System.Windows.Forms.Padding(6, 9, 0, 9);
            this.ekstraFlow.Size = new System.Drawing.Size(460, 56);
            this.ekstraFlow.WrapContents = false;
            // 
            // lblDurum
            // 
            this.lblDurum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lblDurum.Font = Tema.Yazi;
            this.lblDurum.ForeColor = Tema.Soluk;
            this.lblDurum.Location = new System.Drawing.Point(880, 0);
            this.lblDurum.Name = "lblDurum";
            this.lblDurum.Padding = new System.Windows.Forms.Padding(8, 0, 16, 0);
            this.lblDurum.Text = "Hazır.";
            this.lblDurum.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
            // 
            // TabloForm
            // 
            this.BackColor = Tema.Zemin;
            this.ClientSize = new System.Drawing.Size(1120, 760);
            this.Controls.Add(this.icerikPanel);
            this.Controls.Add(this.altPanel);
            this.Controls.Add(this.ustPanel);
            this.MinimumSize = new System.Drawing.Size(980, 660);
            this.Name = "TabloForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Tablo";
            this.ustPanel.ResumeLayout(false);
            this.ustPanel.PerformLayout();
            this.icerikPanel.ResumeLayout(false);
            this.solKart.ResumeLayout(false);
            this.solKart.PerformLayout();
            this.sagKart.ResumeLayout(false);
            this.sagKart.PerformLayout();
            this.triggerKart.ResumeLayout(false);
            this.triggerKart.PerformLayout();
            this.altPanel.ResumeLayout(false);
            this.crudFlow.ResumeLayout(false);
            this.ekstraFlow.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).EndInit();
            this.ResumeLayout(false);
        }

        private System.Windows.Forms.Panel ustPanel;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.Label lblAciklama;
        private System.Windows.Forms.Panel icerikPanel;
        private System.Windows.Forms.Panel solKart;
        private System.Windows.Forms.Label lblFormBaslik;
        private System.Windows.Forms.FlowLayoutPanel alanFlow;
        private System.Windows.Forms.Panel sagKart;
        private System.Windows.Forms.Label lblListeBaslik;
        private System.Windows.Forms.Label lblFiltre;
        private System.Windows.Forms.TextBox txtFiltre;
        private System.Windows.Forms.Button btnListele;
        private System.Windows.Forms.DataGridView dgv;
        private System.Windows.Forms.Panel triggerKart;
        private System.Windows.Forms.Label lblTriggerBaslik;
        private System.Windows.Forms.Label lblTriggerSonuc;
        private System.Windows.Forms.Panel altPanel;
        private System.Windows.Forms.FlowLayoutPanel crudFlow;
        private System.Windows.Forms.Button btnEkle;
        private System.Windows.Forms.Button btnGuncelle;
        private System.Windows.Forms.Button btnSil;
        private System.Windows.Forms.FlowLayoutPanel ekstraFlow;
        private System.Windows.Forms.Label lblDurum;
    }
}
