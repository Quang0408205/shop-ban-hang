using Shop.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Mvc;

namespace Shop.Controllers
{
    public class AccountController : Controller
    {
        // GET: Account
        
        ql_banhangEntities2 db = new ql_banhangEntities2();


    
        // dang ki

        [HttpGet]
        public ActionResult Register()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Register(users u)
        {
            if (ModelState.IsValid)
            {
                var existringUser = db.users.FirstOrDefault(x => x.Username == u.Username);
                if (existringUser != null)
                {
                    ViewBag.Error = "Tài Khoản đã tồn tại";
                    return View();
                }

                u.Role = "user";
                
                db.users.Add(u);
                db.SaveChanges();

                ViewBag.Success = "Đăng kí thành công! hãy đăng nhập";
                return RedirectToAction("Login");

            }
            return View();
        }


        // login

        [HttpGet]
        public ActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Login(string username, string password)
        {
            var user = db.users.FirstOrDefault(
                x => x.Username == username && x.PasswordHash == password);

            if (user != null)
            {
                Session["UserId"] = user.SerId;
                Session["Username"] = user.Username;
                Session["Role"] = user.Role;

                if (user.Role != null && user.Role.Trim().ToLower() == "admin")
                    return RedirectToAction("Index", "SanPhams", new { area = "Admin" });
                else
                    return RedirectToAction("Index", "Shop", new { area = "Users" });
            }

            ViewBag.Error = "Sai tên đăng nhập hoặc mật khẩu";
            return View();

        }

        public ActionResult Logout()
        {
            Session.Clear();
            return RedirectToAction("Login");
        }
    }
}