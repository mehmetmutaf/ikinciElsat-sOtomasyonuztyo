using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;

namespace IkinciElSatisOtomasyonu.Veri
{
    /// <summary>
    /// Uygulamadaki TEK veri erişim noktası.
    /// KURAL: CommandType.StoredProcedure dışında hiçbir komut tipi kullanılmaz;
    /// formlarda düz SQL metni yazılmaz.
    /// </summary>
    public static class DbHelper
    {
        private static string BaglantiDizesi
        {
            get
            {
                var ayar = ConfigurationManager.ConnectionStrings["IkinciElSatisDB"];
                if (ayar == null)
                    throw new InvalidOperationException("App.config içinde 'IkinciElSatisDB' bağlantı dizesi bulunamadı.");
                return ayar.ConnectionString;
            }
        }

        /// <summary>Boş değerleri SQL NULL'a çeviren parametre üretici.</summary>
        public static SqlParameter Par(string ad, object deger)
        {
            return new SqlParameter(ad, deger ?? DBNull.Value);
        }

        /// <summary>Satır döndüren tüm işlemler (CRUD Listele + VIEW raporları).</summary>
        public static DataTable Listele(string spAdi, params SqlParameter[] parametreler)
        {
            using (var baglanti = new SqlConnection(BaglantiDizesi))
            using (var komut = new SqlCommand(spAdi, baglanti))
            {
                komut.CommandType = CommandType.StoredProcedure;
                if (parametreler != null && parametreler.Length > 0)
                    komut.Parameters.AddRange(parametreler);

                using (var adaptor = new SqlDataAdapter(komut))
                {
                    var tablo = new DataTable();
                    adaptor.Fill(tablo);
                    return tablo;
                }
            }
        }

        /// <summary>Güncelleme / silme gibi satır döndürmeyen işlemler.</summary>
        public static int Calistir(string spAdi, params SqlParameter[] parametreler)
        {
            using (var baglanti = new SqlConnection(BaglantiDizesi))
            using (var komut = new SqlCommand(spAdi, baglanti))
            {
                komut.CommandType = CommandType.StoredProcedure;
                if (parametreler != null && parametreler.Length > 0)
                    komut.Parameters.AddRange(parametreler);

                baglanti.Open();
                return komut.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Ekle procedure'ları @YeniID OUTPUT döndürür; yeni kimliği okur.
        /// </summary>
        public static int Ekle(string spAdi, params SqlParameter[] parametreler)
        {
            using (var baglanti = new SqlConnection(BaglantiDizesi))
            using (var komut = new SqlCommand(spAdi, baglanti))
            {
                komut.CommandType = CommandType.StoredProcedure;
                if (parametreler != null && parametreler.Length > 0)
                    komut.Parameters.AddRange(parametreler);

                var yeniId = new SqlParameter("@YeniID", SqlDbType.Int)
                {
                    Direction = ParameterDirection.Output
                };
                komut.Parameters.Add(yeniId);

                baglanti.Open();
                komut.ExecuteNonQuery();
                return yeniId.Value == DBNull.Value ? 0 : Convert.ToInt32(yeniId.Value);
            }
        }

        // ---- Form alanları için güvenli dönüşüm yardımcıları ----

        public static string Metin(string deger)
        {
            return string.IsNullOrWhiteSpace(deger) ? null : deger.Trim();
        }

        public static int? Tamsayi(string deger)
        {
            int sonuc;
            return int.TryParse(Metin(deger), NumberStyles.Integer, CultureInfo.InvariantCulture, out sonuc)
                ? (int?)sonuc
                : null;
        }

        public static decimal? Ondalik(string deger)
        {
            var duzenli = Metin(deger);
            if (duzenli == null)
                return null;

            // Türkçe klavyede virgülle yazılan ondalıkları da kabul et.
            duzenli = duzenli.Replace(",", ".");
            decimal sonuc;
            return decimal.TryParse(duzenli, NumberStyles.Any, CultureInfo.InvariantCulture, out sonuc)
                ? (decimal?)sonuc
                : null;
        }
    }
}
