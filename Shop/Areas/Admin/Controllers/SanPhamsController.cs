using PagedList;
using Shop.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Shop.Areas.Admin.Controllers
{
    public class SanPhamsController : Controller
    {
        private ql_banhangEntities2 db = new ql_banhangEntities2();

        // GET: SanPhams
        public ActionResult Index(string searchString, int? danhmucID, int? page)
        {
            ViewBag.DanhMuc = db.LoaiSanPham.ToList();
            var sanPham = db.SanPham.Include(s => s.Kho).Include(s => s.LoaiSanPham).Include(s => s.NhaCungCap).AsQueryable();
            if(!string.IsNullOrEmpty(searchString))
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
            return View(sanPham.OrderBy(sp => sp.MaSP).ToPagedList(pageNumber,pageSize));
        }

        // GET: SanPhams/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            SanPham sanPham = db.SanPham.Find(id);
            if (sanPham == null)
            {
                return HttpNotFound();
            }
            return View(sanPham);
        }

        // GET: SanPhams/Create
        public ActionResult Create()
        {
            ViewBag.MaKho = new SelectList(db.Kho, "MaKho", "TenKho");
            ViewBag.MaLoai = new SelectList(db.LoaiSanPham, "MaLoai", "TenLoai");
            ViewBag.MaNCC = new SelectList(db.NhaCungCap, "MaNCC", "TenNCC");
            return View();
        }

        // POST: SanPhams/Create
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create([Bind(Include = "MaSP,TenSP,MaLoai,MaNCC,MaKho,DonGia,SoLuong,HinhAnh,MoTa")] SanPham sanPham, HttpPostedFileBase uploadimage)
        {
            // Kiểm tra trùng mã sản phẩm
            if (db.SanPham.Any(sp => sp.MaSP == sanPham.MaSP))
            {
                ModelState.AddModelError("MaSP", "Mã sản phẩm đã tồn tại!");
            }

            // Xử lý upload hình
            if (uploadimage != null && uploadimage.ContentLength > 0)
            {
                var allowedExtensions = new[] { ".jpg", ".jpeg", ".png", ".gif" };
                var extension = Path.GetExtension(uploadimage.FileName).ToLower();
                if (!allowedExtensions.Contains(extension))
                {
                    ModelState.AddModelError("HinhAnh", "Chỉ chấp nhận file ảnh (.jpg, .jpeg, .png, .gif)");
                }
                else
                {
                    string fileName = Guid.NewGuid().ToString() + extension; 
                    string path = Path.Combine(Server.MapPath("~/Images/"), fileName);
                    uploadimage.SaveAs(path);
                    sanPham.HinhAnhChinh = "Images/" + fileName;
                }
            }

            if (ModelState.IsValid)
            {
                db.SanPham.Add(sanPham);
                db.SaveChanges();
                return RedirectToAction("Index");
            }

            ViewBag.MaKho = new SelectList(db.Kho, "MaKho", "TenKho", sanPham.MaKho);
            ViewBag.MaLoai = new SelectList(db.LoaiSanPham, "MaLoai", "TenLoai", sanPham.MaLoai);
            ViewBag.MaNCC = new SelectList(db.NhaCungCap, "MaNCC", "TenNCC", sanPham.MaNCC);
            return View(sanPham);
        }


        // GET: SanPhams/Edit/5
        public ActionResult Edit(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            SanPham sanPham = db.SanPham.Find(id);
            if (sanPham == null)
            {
                return HttpNotFound();
            }
            ViewBag.MaKho = new SelectList(db.Kho, "MaKho", "TenKho", sanPham.MaKho);
            ViewBag.MaLoai = new SelectList(db.LoaiSanPham, "MaLoai", "TenLoai", sanPham.MaLoai);
            ViewBag.MaNCC = new SelectList(db.NhaCungCap, "MaNCC", "TenNCC", sanPham.MaNCC);
            return View(sanPham);
        }

        // POST: SanPhams/Edit/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details see https://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit([Bind(Include = "MaSP,TenSP,MaLoai,MaNCC,MaKho,DonGia,SoLuong,HinhAnh,MoTa")] SanPham sanPham, HttpPostedFileBase uploadimage)
        {
            if (uploadimage != null && uploadimage.ContentLength > 0)
            {
                string fileName = Path.GetFileName(uploadimage.FileName);
                string path = Path.Combine(Server.MapPath("~/Images/"), fileName);
                uploadimage.SaveAs(path);

                sanPham.HinhAnhChinh = "Images/" + fileName;
            }

            
            if (ModelState.IsValid)
            {
                db.Entry(sanPham).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index");
            }
            ViewBag.MaKho = new SelectList(db.Kho, "MaKho", "TenKho", sanPham.MaKho);
            ViewBag.MaLoai = new SelectList(db.LoaiSanPham, "MaLoai", "TenLoai", sanPham.MaLoai);
            ViewBag.MaNCC = new SelectList(db.NhaCungCap, "MaNCC", "TenNCC", sanPham.MaNCC);
            return View(sanPham);
        }

        // GET: SanPhams/Delete/5
        public ActionResult Delete(int? id)
        {
            if (id == null)
            {
                return new HttpStatusCodeResult(HttpStatusCode.BadRequest);
            }
            SanPham sanPham = db.SanPham.Find(id);
            if (sanPham == null)
            {
                return HttpNotFound();
            }
            return View(sanPham);
        }

        // POST: SanPhams/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteConfirmed(int id)
        {
            SanPham sanPham = db.SanPham.Find(id);
            db.SanPham.Remove(sanPham);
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
