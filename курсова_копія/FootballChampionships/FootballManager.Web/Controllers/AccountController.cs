using System.Web.Mvc;
using FootballManager.Web.Models;
using System.Linq;
using System.Security.Cryptography;
using System.Text;

namespace FootballManager.Web.Controllers
{
    public class AccountController : Controller
    {
        private FootballChampionshipsEntities db = new FootballChampionshipsEntities();

        // --- ВХІД ---
        public ActionResult Login() => View();

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Login(string login, string password)
        {
            string hashedPassword = HashPassword(password);

            var user = db.User.FirstOrDefault(u => u.Login == login && u.Password == hashedPassword);

            if (user != null)
            {
                Session["UserID"] = user.User_ID;
                Session["UserName"] = user.Login;
                Session["Role"] = user.Role;
                return RedirectToAction("Index", "Home");
            }
            ViewBag.Error = "Невірний логін або пароль";
            return View();
        }

        // --- РЕЄСТРАЦІЯ ---
        public ActionResult Register() => View();

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Register(User newUser)
        {
            if (ModelState.IsValid)
            {
                if (db.User.Any(u => u.Login == newUser.Login))
                {
                    ModelState.AddModelError("Login", "Цей логін уже зайнятий");
                    return View(newUser);
                }

                newUser.Password = HashPassword(newUser.Password);

                newUser.Role = "User";
                db.User.Add(newUser);
                db.SaveChanges();
                return RedirectToAction("Login");
            }
            return View(newUser);
        }
        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                foreach (var b in bytes) builder.Append(b.ToString("x2"));
                return builder.ToString();
            }
        }
        // --- ВИХІД ---
        public ActionResult Logout()
        {
            Session.Clear();
            Session.Abandon();
            return RedirectToAction("Index", "Home");
        }

    }
}