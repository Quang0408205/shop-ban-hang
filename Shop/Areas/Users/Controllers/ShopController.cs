using Shop.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;


namespace Shop.Areas.Users.Controllers
{
    public class ShopController : Controller
    {
        private ql_banhangEntities2 db = new ql_banhangEntities2();
        // GET: Users/Shop
        public ActionResult Index()
        {
            var sanPham = db.SanPham.Include(s => s.Kho).Include(s => s.LoaiSanPham).Include(s => s.NhaCungCap).AsQueryable();
            return View(sanPham.ToList());
        }
    }
}