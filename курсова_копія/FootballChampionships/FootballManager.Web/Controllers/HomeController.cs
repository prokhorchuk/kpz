using FootballManager.Web.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace FootballManager.Web.Controllers
{
    public class HomeController : Controller
    {
        private FootballChampionshipsEntities db = new FootballChampionshipsEntities();
        public ActionResult Index()
        {
            var championships = db.Championship.ToList();
            return View(championships);
        }

        
    }
}