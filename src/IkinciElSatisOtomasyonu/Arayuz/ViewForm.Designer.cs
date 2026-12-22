namespace IkinciElSatisOtomasyonu.Arayuz
{
    partial class ViewForm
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
            this.raporKart = new System.Windows.Forms.Panel();
            this.filtrePanel = new System.Windows.Forms.Panel();
            this.lblFiltre = new System.Windows.Forms.Label();
            this.txtFiltre = new System.Windows.Forms.TextBox();
            this.btnListele = new System.Windows.Forms.Button();
            this.lblBilgi = new System.Windows.Forms.Label();
            this.dgv = new System.Windows.Forms.DataGridView();
            this.altPanel = new System.Windows.Forms.Panel();
            this.lblDurum = new System.Windows.Forms.Label();
            this.btnKapat = new System.Windows.Forms.Button();
            this.ustPanel.SuspendLayout();
            this.icerikPanel.SuspendLayout();
            this.raporKart.SuspendLayout();
            this.filtrePanel.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).BeginInit();
            this.altPanel.SuspendLayout();
            this.SuspendLayout();
            // 
            // ustPanel
            // 
            this.ustPanel.BackColor = Tema.Lacivert;
            this.ustPanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.ustPanel.Location = new System.Drawing.Point(0, 0);
            this.ustPanel.Name = "ustPanel";
            this.ustPanel.Size = new System.Drawing.Size(1060, 100);
            // 
            // lblBaslik
            // 
            this.lblBaslik.AutoSize = true;
            this.lblBaslik.Font = Tema.Baslik;
            this.lblBaslik.ForeColor = System.Drawing.Color.White;
            this.lblBaslik.Location = new System.Drawing.Point(26, 14);
            this.lblBaslik.Name = "lblBaslik";
            this.lblBaslik.Text = "VIEW Raporu";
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
            this.icerikPanel.BackColor = Tema.Zemin;
            this.icerikPanel.Controls.Add(this.raporKart);
            this.icerikPanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.icerikPanel.Location = new System.Drawing.Point(0, 100);
            this.icerikPanel.Name = "icerikPanel";
            this.icerikPanel.Padding = new System.Windows.Forms.Padding(20);
            // 
            // raporKart
            // 
            this.raporKart.BackColor = System.Drawing.Color.White;
            this.raporKart.Controls.Add(this.filtrePanel);
            this.raporKart.Controls.Add(this.lblBilgi);
            this.raporKart.Controls.Add(this.dgv);
            this.raporKart.Location = new System.Drawing.Point(20, 20);
            this.raporKart.Name = "raporKart";
            this.raporKart.Size = new System.Drawing.Size(1020, 540);
            // 
            // filtrePanel
            // 
            this.filtrePanel.BackColor = System.Drawing.Color.FromArgb(248, 250, 252);
            this.filtrePanel.Controls.Add(this.lblFiltre);
            this.filtrePanel.Controls.Add(this.txtFiltre);
            this.filtrePanel.Controls.Add(this.btnListele);
            this.filtrePanel.Dock = System.Windows.Forms.DockStyle.Top;
            this.filtrePanel.Location = new System.Drawing.Point(0, 0);
            this.filtrePanel.Name = "filtrePanel";
            this.filtrePanel.Size = new System.Drawing.Size(1020, 60);
            // 
            // lblFiltre
            // 
            this.lblFiltre.AutoSize = true;
            this.lblFiltre.Font = Tema.Yazi;
            this.lblFiltre.ForeColor = Tema.Soluk;
            this.lblFiltre.Location = new System.Drawing.Point(18, 20);
            this.lblFiltre.Name = "lblFiltre";
            this.lblFiltre.Text = "Filtre";
            // 
            // txtFiltre
            // 
            this.txtFiltre.Font = Tema.Yazi;
            this.txtFiltre.Location = new System.Drawing.Point(100, 16);
            this.txtFiltre.Name = "txtFiltre";
            this.txtFiltre.Size = new System.Drawing.Size(280, 26);
            // 
            // btnListele
            // 
            this.btnListele.Location = new System.Drawing.Point(400, 14);
            this.btnListele.Name = "btnListele";
            this.btnListele.Size = new System.Drawing.Size(130, 32);
            this.btnListele.Text = "Listele";
            // 
            // lblBilgi
            // 
            this.lblBilgi.Font = Tema.Yazi;
            this.lblBilgi.ForeColor = Tema.TurkuazKoyu;
            this.lblBilgi.Location = new System.Drawing.Point(18, 78);
            this.lblBilgi.Name = "lblBilgi";
            this.lblBilgi.Size = new System.Drawing.Size(980, 28);
            this.lblBilgi.Text = "Veriler yalnızca Stored Procedure üzerinden okunur.";
            // 
            // dgv
            // 
            this.dgv.Location = new System.Drawing.Point(16, 112);
            this.dgv.Name = "dgv";
            this.dgv.Size = new System.Drawing.Size(988, 410);
            // 
            // altPanel
            // 
            this.altPanel.BackColor = System.Drawing.Color.White;
            this.altPanel.Controls.Add(this.lblDurum);
            this.altPanel.Controls.Add(this.btnKapat);
            this.altPanel.Dock = System.Windows.Forms.DockStyle.Bottom;
            this.altPanel.Location = new System.Drawing.Point(0, 680);
            this.altPanel.Name = "altPanel";
            this.altPanel.Size = new System.Drawing.Size(1060, 52);
            // 
            // lblDurum
            // 
            this.lblDurum.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lblDurum.Font = Tema.Yazi;
            this.lblDurum.ForeColor = Tema.Soluk;
            this.lblDurum.Location = new System.Drawing.Point(0, 0);
            this.lblDurum.Name = "lblDurum";
            this.lblDurum.Padding = new System.Windows.Forms.Padding(22, 0, 0, 0);
            this.lblDurum.Text = "Hazır.";
            this.lblDurum.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            // 
            // btnKapat
            // 
            this.btnKapat.Dock = System.Windows.Forms.DockStyle.Right;
            this.btnKapat.Location = new System.Drawing.Point(940, 0);
            this.btnKapat.Name = "btnKapat";
            this.btnKapat.Size = new System.Drawing.Size(120, 52);
            this.btnKapat.Text = "Kapat";
            // 
            // ViewForm
            // 
            this.BackColor = Tema.Zemin;
            this.ClientSize = new System.Drawing.Size(1060, 732);
            this.Controls.Add(this.icerikPanel);
            this.Controls.Add(this.altPanel);
            this.Controls.Add(this.ustPanel);
            this.MinimumSize = new System.Drawing.Size(900, 620);
            this.Name = "ViewForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "VIEW Raporu";
            this.ustPanel.ResumeLayout(false);
            this.ustPanel.PerformLayout();
            this.icerikPanel.ResumeLayout(false);
            this.raporKart.ResumeLayout(false);
            this.filtrePanel.ResumeLayout(false);
            this.filtrePanel.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).EndInit();
            this.altPanel.ResumeLayout(false);
            this.ResumeLayout(false);
        }

        private System.Windows.Forms.Panel ustPanel;
        private System.Windows.Forms.Label lblBaslik;
        private System.Windows.Forms.Label lblAciklama;
        private System.Windows.Forms.Panel icerikPanel;
        private System.Windows.Forms.Panel raporKart;
        private System.Windows.Forms.Panel filtrePanel;
        private System.Windows.Forms.Label lblFiltre;
        private System.Windows.Forms.TextBox txtFiltre;
        private System.Windows.Forms.Button btnListele;
        private System.Windows.Forms.Label lblBilgi;
        private System.Windows.Forms.DataGridView dgv;
        private System.Windows.Forms.Panel altPanel;
        private System.Windows.Forms.Label lblDurum;
        private System.Windows.Forms.Button btnKapat;
    }
}
