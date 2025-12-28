using PagedList;
using Shop.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using PagedList;

namespace Shop.Areas.Users.Controllers
{
    public class SanPhamsController : Controller
    {
        private ql_banhangEntities2 db = new ql_banhangEntities2();

        // GET: Users/SanPhams
        public ActionResult Index(string searchString, int? danhmucID, int? page)
        {
            ViewBag.DanhMuc = db.LoaiSanPham.ToList();
            var sanPham = db.SanPham.Include(s => s.Kho).Include(s => s.LoaiSanPham).Include(s => s.NhaCungCap).AsQueryable();
            if (!string.IsNullOrEmpty(searchString))
            {
                string keyword = searchString.ToLower();
                sanPham = sanPham.Where(sp => sp.TenSP.ToLower().Contains(keyword));
            }
            if (danhmucID.HasValue)
            {
                sanPham = sanPham.Where(sp => sp.MaLoai == danhmucID.Value);
            }
            int pageSize = 9;
            int pageNumber = (page ?? 1);
            return View(sanPham.OrderBy(sp => sp.MaSP).ToPagedList(pageNumber, pageSize));
        }


        // GET: Users/SanPhams/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            SanPham sanPham = db.SanPham.Find(id);
            var latestProducts = db.SanPham
                       .Where(p => p.MaSP != id)
                       .OrderByDescending(p => p.MaSP)
                       .Take(8)
                       .ToList();
            ViewBag.LatestProducts = latestProducts;
            if (sanPham == null)
            {
                return HttpNotFound();
            }
            return View(sanPham);
        }

        [HttpPost]
        public ActionResult AddtoCart(int id, int quantity = 1)
        {
            SanPham sanphams = db.SanPham.Find(id);

            if (sanphams == null)
            {
                return HttpNotFound();
            }
            List<GioHang> giohang = Session["GioHang"] as List<GioHang>;
            if (giohang == null)
            {
                giohang = new List<GioHang>();
            }
            var item = giohang.FirstOrDefault(x => x.MaSP == sanphams.MaSP);
            if (item != null)
            {
                item.SoLuong += quantity;
            }
            else
            {
                giohang.Add(new GioHang
                {
                    MaSP = sanphams.MaSP,
                    TenSP = sanphams.TenSP,
                    DonGia = (double?)sanphams.DonGia,
                    SoLuong = quantity,
                    HinhAnhChinh = sanphams.HinhAnhChinh,
                });
            }
            Session["GioHang"] = giohang;

            return RedirectToAction("GioHang");
        }

        public ActionResult RemoveFromCart(int id)
        {
            var gioHang = Session["GioHang"] as List<GioHang>;
            if (gioHang == null)
            {
                return RedirectToAction("GioHang");
            }

            var item = gioHang.FirstOrDefault(x => x.MaSP == id);
            if (item != null)
            {
                if (item.SoLuong > 1)
                {
                    item.SoLuong--;
                }
                else
                {
                    gioHang.Remove(item); 
                }
            }

            Session["GioHang"] = gioHang;
            return RedirectToAction("GioHang");
        }


        public ActionResult GioHang()
        {
            var gioHang = Session["GioHang"] as List<GioHang> ?? new List<GioHang>();
            return View(gioHang);
        }


        [HttpGet]
        public ActionResult Checkout(HoaDon model)
        {
            var gioHang = Session["GioHang"] as List<GioHang>;
            if(gioHang == null || !gioHang.Any())
            {
                return RedirectToAction("GioHang");
            }

            return View();

        }

        public ActionResult DatHang()
        {
            return View();
        }
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Checkout(string TenNguoiNhan, string DiaChiGiaoHang, string SoDienThoai, string Ghichu)
        {
            var gioHang = Session["GioHang"] as List<GioHang>;
            if (gioHang == null || !gioHang.Any())
                return RedirectToAction("GioHang");

            if (Session["UserId"] == null)
                return RedirectToAction("Login", "Account");

            int userId = (int)Session["UserId"];

            DonHang dh = new DonHang
            {
                UserId = userId,
                NgayDat = DateTime.Now,
                TrangThai = "Chờ duyệt",
                TenNguoiNhan = TenNguoiNhan,
                DiaChiGiaoHang = DiaChiGiaoHang,
                SoDienThoai = SoDienThoai,
                Ghichu = Ghichu,
                TongTien = (decimal)gioHang.Sum(x => x.ThanhTien)
            };

            db.DonHang.Add(dh);
            db.SaveChanges(); 

            foreach (var item in gioHang)
            {
                ChiTietDonHang ct = new ChiTietDonHang
                {
                    MaDonHang = dh.MaDonHang,
                    MaSP = item.MaSP,
                    SoLuong = item.SoLuong,
                    DonGia = (decimal)item.DonGia
                };
                db.ChiTietDonHang.Add(ct);
            }

            db.SaveChanges();

            Session["GioHang"] = null;

            return RedirectToAction("DatHang", "SanPhams",
                new { area = "Users", id = dh.MaDonHang });
        }

        public ActionResult MyOrders()
        {
            int userId = (int)Session["UserId"];

            var orders = db.DonHang
                .Where(x => x.UserId == userId)
                .OrderByDescending(x => x.NgayDat)
                .ToList();

            return View(orders);
        }

        public ActionResult CancelOrder(int id)
        {
            var donHang = db.DonHang.FirstOrDefault(d => d.MaDonHang == id);

            if (donHang == null)
                return HttpNotFound();

            // Chỉ cho huỷ khi đang chờ duyệt
            if (donHang.TrangThai != "Chờ duyệt")
            {
                TempData["Error"] = "Không thể huỷ đơn hàng này!";
                return RedirectToAction("MyOrders");
            }

            donHang.TrangThai = "Đã huỷ";
            db.SaveChanges();

            TempData["Success"] = "Huỷ đơn hàng thành công!";
            return RedirectToAction("MyOrders");

        }


        protected override void Dispose(bool disposing)
        {
            if (disposing)
            {
                db.Dispose();
            }
            base.Dispose(disposing);
        }
    }
}
