using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Windows.Forms;

namespace IkinciElSatisOtomasyonu.Arayuz
{
    /// <summary>
    /// Dolap/Letgo esintili tema: lacivert + turkuaz + mercan, açık zemin, kart görünümü.
    /// İkonlar harici dosya gerektirmeden GDI+ ile programatik olarak çizilir.
    /// </summary>
    public static class Tema
    {
        public static readonly Color Lacivert = Color.FromArgb(15, 23, 42);
        public static readonly Color Lacivert2 = Color.FromArgb(30, 41, 59);
        public static readonly Color Turkuaz = Color.FromArgb(20, 184, 166);
        public static readonly Color TurkuazKoyu = Color.FromArgb(13, 148, 136);
        public static readonly Color Mercan = Color.FromArgb(255, 107, 107);
        public static readonly Color Zemin = Color.FromArgb(248, 250, 252);
        public static readonly Color Kart = Color.White;
        public static readonly Color Metin = Color.FromArgb(30, 41, 59);
        public static readonly Color Soluk = Color.FromArgb(100, 116, 139);
        public static readonly Color Cizgi = Color.FromArgb(226, 232, 240);

        public static readonly Font Yazi = new Font("Segoe UI", 9F);
        public static readonly Font YaziKalın = new Font("Segoe UI", 9F, FontStyle.Bold);
        public static readonly Font Baslik = new Font("Segoe UI", 22F, FontStyle.Bold);
        public static readonly Font AltBaslik = new Font("Segoe UI", 13F, FontStyle.Bold);

        private static readonly Dictionary<string, Image> _ikonlar = new Dictionary<string, Image>();

        /// <summary>24x24 ikon üretir; aynı ikon bir kez üretilip önbelleğe alınır.</summary>
        public static Image Icon(string ad, Color? renk = null)
        {
            Color r = renk ?? Color.White;
            string anahtar = ad + "|" + r.ToArgb();
            Image hazir;
            if (_ikonlar.TryGetValue(anahtar, out hazir))
                return hazir;

            var bmp = new Bitmap(24, 24);
            using (var g = Graphics.FromImage(bmp))
            {
                g.SmoothingMode = SmoothingMode.AntiAlias;
                g.Clear(Color.Transparent);
                Ciz(g, ad, r);
            }
            _ikonlar[anahtar] = bmp;
            return bmp;
        }

        private static void Ciz(Graphics g, string ad, Color r)
        {
            using (var kalem = new Pen(r, 2F))
            using (var firca = new SolidBrush(r))
            {
                switch (ad)
                {
                    case "add":
                        g.DrawEllipse(kalem, 3, 3, 18, 18);
                        g.DrawLine(kalem, 12, 7, 12, 17);
                        g.DrawLine(kalem, 7, 12, 17, 12);
                        break;
                    case "list":
                        for (int i = 0; i < 3; i++)
                        {
                            int y = 6 + i * 6;
                            g.FillEllipse(firca, 3, y - 2, 4, 4);
                            g.DrawLine(kalem, 10, y, 21, y);
                        }
                        break;
                    case "edit":
                        g.DrawLine(kalem, 4, 20, 9, 19);
                        g.DrawLine(kalem, 9, 19, 19, 9);
                        g.DrawLine(kalem, 15, 4, 20, 9);
                        g.DrawLine(kalem, 13, 6, 18, 11);
                        break;
                    case "delete":
                        g.DrawRectangle(kalem, 6, 7, 12, 13);
                        g.DrawLine(kalem, 4, 7, 20, 7);
                        g.DrawLine(kalem, 10, 4, 14, 4);
                        g.DrawLine(kalem, 10, 11, 10, 17);
                        g.DrawLine(kalem, 14, 11, 14, 17);
                        break;
                    case "search":
                        g.DrawEllipse(kalem, 3, 3, 13, 13);
                        g.DrawLine(kalem, 14, 14, 21, 21);
                        break;
                    case "home":
                        g.DrawPolygon(kalem, new[] { new Point(2, 12), new Point(12, 3), new Point(22, 12) });
                        g.DrawRectangle(kalem, 5, 12, 14, 9);
                        break;
                    case "category":
                        g.DrawRectangle(kalem, 3, 4, 18, 5);
                        g.DrawRectangle(kalem, 3, 10, 18, 5);
                        g.DrawRectangle(kalem, 3, 16, 18, 5);
                        break;
                    case "user":
                        g.DrawEllipse(kalem, 9, 3, 6, 6);
                        g.DrawArc(kalem, 5, 10, 14, 13, 180, 180);
                        break;
                    case "tag":
                        g.DrawPolygon(kalem, new[] { new Point(3, 4), new Point(15, 4), new Point(21, 11), new Point(12, 21), new Point(3, 12), new Point(3, 4) });
                        g.FillEllipse(firca, 7, 8, 3, 3);
                        break;
                    case "offer":
                        g.DrawEllipse(kalem, 3, 3, 18, 18);
                        g.DrawLine(kalem, 12, 6, 12, 18);
                        g.DrawLine(kalem, 16, 9, 10, 15);
                        g.DrawLine(kalem, 16, 9, 12, 9);
                        g.DrawLine(kalem, 16, 9, 16, 13);
                        break;
                    case "order":
                        g.DrawRectangle(kalem, 3, 6, 18, 15);
                        g.DrawLine(kalem, 3, 12, 21, 12);
                        g.DrawLine(kalem, 12, 6, 12, 21);
                        break;
                    case "star":
                        g.DrawPolygon(kalem, new[]
                        {
                            new Point(12, 3), new Point(15, 9), new Point(22, 9), new Point(17, 14),
                            new Point(19, 21), new Point(12, 17), new Point(5, 21), new Point(7, 14),
                            new Point(2, 9), new Point(9, 9)
                        });
                        break;
                    case "chart":
                        g.DrawLine(kalem, 3, 21, 21, 21);
                        g.DrawRectangle(kalem, 5, 13, 4, 8);
                        g.DrawRectangle(kalem, 10, 8, 4, 13);
                        g.DrawRectangle(kalem, 15, 4, 4, 17);
                        break;
                    case "refresh":
                        g.DrawArc(kalem, 4, 4, 16, 16, -70, 290);
                        g.FillPolygon(firca, new[] { new Point(18, 2), new Point(22, 8), new Point(15, 8) });
                        break;
                    case "exit":
                        g.DrawLine(kalem, 3, 12, 14, 12);
                        g.DrawLine(kalem, 10, 8, 14, 12);
                        g.DrawLine(kalem, 10, 16, 14, 12);
                        g.DrawRectangle(kalem, 16, 4, 5, 16);
                        break;
                    case "info":
                        g.DrawEllipse(kalem, 3, 3, 18, 18);
                        g.DrawString("i", new Font("Segoe UI", 11F, FontStyle.Bold), firca, new PointF(10, 5));
                        break;
                    case "check":
                        g.DrawLine(kalem, 3, 12, 9, 19);
                        g.DrawLine(kalem, 9, 19, 21, 5);
                        break;
                    case "close":
                        g.DrawLine(kalem, 5, 5, 19, 19);
                        g.DrawLine(kalem, 19, 5, 5, 19);
                        break;
                    case "bolt":
                        g.DrawPolygon(kalem, new[] { new Point(14, 2), new Point(5, 13), new Point(11, 13), new Point(9, 22), new Point(19, 10), new Point(13, 10) });
                        break;
                    case "database":
                        g.DrawEllipse(kalem, 3, 4, 18, 6);
                        g.DrawLine(kalem, 3, 7, 3, 18);
                        g.DrawLine(kalem, 21, 7, 21, 18);
                        g.DrawArc(kalem, 3, 15, 18, 6, 0, 180);
                        g.DrawLine(kalem, 3, 12, 3, 18);
                        g.DrawLine(kalem, 21, 12, 21, 18);
                        break;
                    case "eye":
                        g.DrawEllipse(kalem, 2, 7, 20, 10);
                        g.FillEllipse(firca, 9, 9, 6, 6);
                        break;
                    case "back":
                        g.DrawLine(kalem, 21, 12, 4, 12);
                        g.DrawLine(kalem, 10, 6, 4, 12);
                        g.DrawLine(kalem, 10, 18, 4, 12);
                        break;
                    case "filter":
                        g.DrawPolygon(kalem, new[] { new Point(3, 4), new Point(21, 4), new Point(14, 12), new Point(14, 20), new Point(10, 17), new Point(10, 12) });
                        break;
                    default:
                        g.DrawEllipse(kalem, 4, 4, 16, 16);
                        break;
                }
            }
        }

        /// <summary>Butona ikon, düz görünüm ve hover renkleri atar.</summary>
        public static void ButonuDekore(Button b, string ikonAdi, Color? arkaPlan = null)
        {
            Color zemin = arkaPlan ?? Turkuaz;
            b.Image = Icon(ikonAdi, Color.White);
            b.TextImageRelation = TextImageRelation.ImageBeforeText;
            b.ImageAlign = ContentAlignment.MiddleLeft;
            b.TextAlign = ContentAlignment.MiddleLeft;
            b.FlatStyle = FlatStyle.Flat;
            b.FlatAppearance.BorderSize = 0;
            b.FlatAppearance.MouseOverBackColor = Aciklat(zemin, 0.18);
            b.FlatAppearance.MouseDownBackColor = Koyulastir(zemin, 0.18);
            b.BackColor = zemin;
            b.ForeColor = Color.White;
            b.Font = YaziKalın;
            b.Padding = new Padding(10, 0, 8, 0);
            b.Cursor = Cursors.Hand;
        }

        /// <summary>Panela yuvarlatılmış köşe ve ince gölge etkisi verir.</summary>
        public static void KartYap(Panel p)
        {
            p.BackColor = Kart;
            int yaricap = 14;
            using (var yol = new GraphicsPath())
            {
                yol.AddArc(0, 0, yaricap, yaricap, 180, 90);
                yol.AddArc(p.Width - yaricap, 0, yaricap, yaricap, 270, 90);
                yol.AddArc(p.Width - yaricap, p.Height - yaricap, yaricap, yaricap, 0, 90);
                yol.AddArc(0, p.Height - yaricap, yaricap, yaricap, 90, 90);
                yol.CloseFigure();
                p.Region = new Region(yol);
            }
            p.Paint += (sender, e) =>
            {
                using (var kalem = new Pen(Cizgi, 1F))
                    e.Graphics.DrawRectangle(kalem, 1, 1, p.Width - 3, p.Height - 3);
            };
        }

        /// <summary>DataGridView'i platform tasarımına uygun hale getirir.</summary>
        public static void DgvStil(DataGridView dgv)
        {
            dgv.BackgroundColor = Kart;
            dgv.BorderStyle = BorderStyle.None;
            dgv.CellBorderStyle = DataGridViewCellBorderStyle.SingleHorizontal;
            dgv.GridColor = Cizgi;
            dgv.RowHeadersVisible = false;
            dgv.AllowUserToAddRows = false;
            dgv.AllowUserToDeleteRows = false;
            dgv.ReadOnly = true;
            dgv.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgv.MultiSelect = false;
            dgv.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgv.Font = Yazi;
            dgv.RowTemplate.Height = 28;
            dgv.EnableHeadersVisualStyles = false;
            dgv.ColumnHeadersDefaultCellStyle.BackColor = Lacivert2;
            dgv.ColumnHeadersDefaultCellStyle.ForeColor = Color.White;
            dgv.ColumnHeadersDefaultCellStyle.Font = YaziKalın;
            dgv.ColumnHeadersDefaultCellStyle.SelectionBackColor = Lacivert2;
            dgv.ColumnHeadersHeight = 34;
            dgv.DefaultCellStyle.BackColor = Kart;
            dgv.DefaultCellStyle.ForeColor = Metin;
            dgv.DefaultCellStyle.SelectionBackColor = Color.FromArgb(204, 251, 241);
            dgv.DefaultCellStyle.SelectionForeColor = Lacivert;
            dgv.AlternatingRowsDefaultCellStyle.BackColor = Zemin;
        }

        private static Color Aciklat(Color c, double oran)
        {
            return Color.FromArgb(
                (int)Math.Min(255, c.R + (255 - c.R) * oran),
                (int)Math.Min(255, c.G + (255 - c.G) * oran),
                (int)Math.Min(255, c.B + (255 - c.B) * oran));
        }

        private static Color Koyulastir(Color c, double oran)
        {
            return Color.FromArgb(
                (int)(c.R * (1 - oran)),
                (int)(c.G * (1 - oran)),
                (int)(c.B * (1 - oran)));
        }
    }
}
