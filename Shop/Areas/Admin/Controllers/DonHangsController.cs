using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using Shop.Models;

namespace Shop.Areas.Admin.Controllers
{
    public class DonHangsController : Controller
    {
        private ql_banhangEntities2 db = new ql_banhangEntities2();

        // GET: Admin/DonHangs
        public ActionResult Index()
        {
            var donHang = db.DonHang.Include(d => d.users);
            return View(donHang.ToList());
        }

        // GET: Admin/DonHangs/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            DonHang donHang = db.DonHang.Find(id);
            if (donHang == null)
            {
                return HttpNotFound();
            }
            return View(donHang);
        }

        // GET: Admin/DonHangs/Create
        public ActionResult Create()
        {
            ViewBag.UserId = new SelectList(db.users, "SerId", "Username");
            return View();
        }

        // POST: Admin/DonHangs/Create
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "MaDonHang,UserId,NgayDat,TrangThai,DiaChiGiaoHang,TongTien,TenNguoiNhan,SoDienThoai,Ghichu")] DonHang donHang)
        {
            if (ModelState.IsValid)
            {
                db.DonHang.Add(donHang);
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            ViewBag.UserId = new SelectList(db.users, "SerId", "Username", donHang.UserId);
            return View(donHang);
        }

        // GET: Admin/DonHangs/Edit/5
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            DonHang donHang = db.DonHang.Find(id);
            if (donHang == null)
            {
                return HttpNotFound();
            }
            ViewBag.UserId = new SelectList(db.users, "SerId", "Username", donHang.UserId);
            return View(donHang);
        }

        // POST: Admin/DonHangs/Edit/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "MaDonHang,UserId,NgayDat,TrangThai,DiaChiGiaoHang,TongTien,TenNguoiNhan,SoDienThoai,Ghichu")] DonHang donHang)
        {
            if (ModelState.IsValid)
            {
                db.Entry(donHang).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            ViewBag.UserId = new SelectList(db.users, "SerId", "Username", donHang.UserId);
            return View(donHang);
        }

        // GET: Admin/DonHangs/Delete/5
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            DonHang donHang = db.DonHang.Find(id);
            if (donHang == null)
            {
                return HttpNotFound();
            }
            return View(donHang);
        }

        // POST: Admin/DonHangs/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            DonHang donHang = db.DonHang.Find(id);
            db.DonHang.Remove(donHang);
            db.SaveChanges();
            return RedirectToAction("Index");
        }

        public ActionResult Approve(int id)
        {
            var order = db.DonHang.Find(id);
            if (order != null && order.TrangThai == "Chờ duyệt")
            {
                order.TrangThai = "Đang giao";
                db.SaveChanges();
            }
            return RedirectToAction("Index");
        }

        public ActionResult Complete(int id)
        {
            var donHang = db.DonHang
                    .Include(d => d.ChiTietDonHang)
                    .FirstOrDefault(d => d.MaDonHang == id);

            if (donHang == null)
                return HttpNotFound();

            if (donHang.TrangThai == "Hoàn tất")
                return RedirectToAction("Index");

            donHang.TrangThai = "Hoàn tất";

            HoaDon hoaDon = new HoaDon
            {
                serId = donHang.UserId,
                NgayLap = DateTime.Now,
                TongTien = donHang.TongTien,
                TenNguoiNhan = donHang.TenNguoiNhan,
                DiaChiGiaoHang = donHang.DiaChiGiaoHang,
                SoDienThoai = donHang.SoDienThoai,
                Ghichu = "Xuất từ đơn hàng #" + donHang.MaDonHang
            };

            db.HoaDon.Add(hoaDon);
            db.SaveChanges(); // để lấy MaHD

            foreach (var ct in donHang.ChiTietDonHang)
            {
                ChiTietHoaDon cthd = new ChiTietHoaDon
                {
                    MaHD = hoaDon.MaHD,
                    MaSP = ct.MaSP,
                    SoLuong = ct.SoLuong,
                    DonGia = ct.DonGia
                };
                db.ChiTietHoaDon.Add(cthd);
            }

            db.SaveChanges();

            // 4️⃣ chuyển sang trang hóa đơn
            return RedirectToAction("Details", "HoaDons",
                new { area = "Admin", id = hoaDon.MaHD });

        }

        public ActionResult Cancel(int id)
        {
            var order = db.DonHang.Find(id);
            if (order != null)
            {
                order.TrangThai = "Đã huỷ";
                db.SaveChanges();
            }
            return RedirectToAction("Index");
        }

        public ActionResult DuyetDonHang(int id)
        {
            var donHang = db.DonHang
                .Include(d => d.ChiTietDonHang)
                .FirstOrDefault(d => d.MaDonHang == id);

            if (donHang == null)
                return HttpNotFound();

            // chỉ duyệt khi đang chờ
            if (donHang.TrangThai != "Chờ duyệt")
                return RedirectToAction("Index");

            foreach (var ct in donHang.ChiTietDonHang)
            {
                var sp = db.SanPham.FirstOrDefault(x => x.MaSP == ct.MaSP);

                if (sp == null)
                    continue;

                if (sp.SoLuong < ct.SoLuong)
                {
                    TempData["Error"] = "Không đủ hàng trong kho!";
                    return RedirectToAction("Index");
                }

                sp.SoLuong -= ct.SoLuong;
            }

            donHang.TrangThai = "Đang giao";
            db.SaveChanges();

            return RedirectToAction("Index");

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
