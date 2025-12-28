using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Shop.Models
{
    public class GioHang
    {
        public int MaSP { get; set; }
        public string TenSP { get; set; }
        public Nullable<double> DonGia { get; set; }
        public int SoLuong { get; set; }
        public string HinhAnhChinh { get; set; }
        public double ThanhTien
        {
            get
            {
                return (DonGia ?? 0) * SoLuong;
            }
        }

    }
}