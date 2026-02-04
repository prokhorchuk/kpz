using FootballManager.Web.Models;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace YourProjectName.Controllers
{
    public class ChampionshipDetailsController : Controller
    {
        private FootballChampionshipsEntities db = new FootballChampionshipsEntities();

        // --- ДЕТАЛІ ЧЕМПІОНАТУ ---
        public ActionResult Details(int id, int? round, string searchTerm, string searchType)
        {
            var champ = db.Championship.Find(id);
            if (champ == null) return HttpNotFound();

            ViewBag.ChampName = champ.Name;

            var allRounds = db.Match
                .Where(m => m.Champ_ID == id)
                .Select(m => m.Round)
                .Distinct()
                .OrderBy(r => r)
                .ToList();
            ViewBag.Rounds = allRounds;

            var matchesQuery = db.Match.Where(m => m.Champ_ID == id);
            if (round.HasValue)
            {
                matchesQuery = matchesQuery.Where(m => m.Round == round.Value);
                ViewBag.CurrentRound = round.Value;
            }
            else
            {
                ViewBag.CurrentRound = allRounds.FirstOrDefault();
                int firstRound = allRounds.FirstOrDefault();
                matchesQuery = matchesQuery.Where(m => m.Round == firstRound);
            }
            ViewBag.Matches = matchesQuery.OrderBy(m => m.MatchDate).ToList();

            ViewBag.Standings = db.RefreshStandings(id).ToList();
            ViewBag.TopScorers = db.GetTopScorersByChampionship(champ.Name).ToList();
            ViewBag.Teams = db.Team.Where(t => t.Champ_ID == id).OrderBy(t => t.Name).ToList();

            var playersQuery = db.Player.Include(p => p.Team).Where(p => p.Team.Champ_ID == id);

            if (!string.IsNullOrEmpty(searchTerm) && Session["UserName"] != null)
            {
                switch (searchType)
                {
                    case "Team":
                        playersQuery = playersQuery.Where(p => p.Team.Name.Contains(searchTerm));
                        break;
                    case "Position":
                        playersQuery = playersQuery.Where(p => p.Position.Contains(searchTerm));
                        break;
                    case "Nationality":
                        playersQuery = playersQuery.Where(p => p.Nationality.Contains(searchTerm));
                        break;
                }
            }

            ViewBag.AllPlayers = playersQuery.OrderBy(p => p.Surname).ToList();
            ViewBag.SearchTerm = searchTerm;
            ViewBag.SearchType = searchType;

            return View(champ);
        }

        // --- КЕРУВАННЯ МАТЧАМИ (AddGoal, FinishMatch, CreateMatch) ---

        // 1. GET: Відкрити форму додавання гола
        public ActionResult AddGoal(int matchId)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            var match = db.Match.Find(matchId);
            if (match == null) return HttpNotFound();

            var players = db.Player
                .Where(p => p.Team_ID == match.HomeTeam_ID || p.Team_ID == match.AwayTeam_ID)
                .ToList()
                .Select(p => new {
                    Id = p.Player_ID,
                    FullName = p.Surname + " " + p.Name + " (" + p.Team.Name + ")"
                });

            ViewBag.Player_ID = new SelectList(players, "Id", "FullName");
            ViewBag.Match_ID = matchId;

            return View();
        }

        // 2. POST: Зберегти гол
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult AddGoal(MatchEvent goal)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            if (ModelState.IsValid)
            {
                goal.EventType = "Goal";
                db.MatchEvent.Add(goal);
                db.SaveChanges(); 
                return RedirectToAction("MatchDetails", new { id = goal.Match_ID });
            }
            return View(goal);
        }

        // 3. POST: Завершити матч
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult FinishMatch(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            var match = db.Match.Find(id);
            if (match == null) return HttpNotFound();

            match.IsFinished = true;
            db.Entry(match).State = EntityState.Modified;
            db.SaveChanges();

            // Оновлюємо таблицю після завершення матчу
            db.RefreshStandings(match.Champ_ID);

            return RedirectToAction("MatchDetails", new { id = id });
        }

        public ActionResult MatchDetails(int id)
        {
            var match = db.Match.Include("Team").Include("Team1").Include("Stadium").FirstOrDefault(m => m.Match_ID == id);
            if (match == null) return HttpNotFound();

            var goalEvents = db.MatchEvent.Include("Player").Where(e => e.Match_ID == id && e.EventType == "Goal").OrderBy(e => e.Minute).ToList();
            ViewBag.GoalEvents = goalEvents;
            return View(match);
        }

        // --- ІНШІ АДМІН-ФУНКЦІЇ (Керування лігами, командами, матчами) ---

        public ActionResult Create()
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            return View("CreateChampionship");
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create(Championship championship)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            if (ModelState.IsValid)
            {
                db.Championship.Add(championship);
                db.SaveChanges();
                return RedirectToAction("Index", "Home");
            }
            return View("CreateChampionship", championship);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Delete(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            var champ = db.Championship.Find(id);
            if (champ == null) return HttpNotFound();

            using (var transaction = db.Database.BeginTransaction())
            {
                try
                {
                    var matchIds = db.Match.Where(m => m.Champ_ID == id).Select(m => m.Match_ID).ToList();
                    db.MatchEvent.RemoveRange(db.MatchEvent.Where(e => matchIds.Contains(e.Match_ID)));
                    db.Match.RemoveRange(db.Match.Where(m => m.Champ_ID == id));
                    db.Database.ExecuteSqlCommand("DELETE FROM Standing WHERE Champ_ID = @p0", id);
                    var teamIds = db.Team.Where(t => t.Champ_ID == id).Select(t => t.Team_ID).ToList();
                    db.Player.RemoveRange(db.Player.Where(p => teamIds.Contains(p.Team_ID)));
                    db.Team.RemoveRange(db.Team.Where(t => t.Champ_ID == id));
                    db.Championship.Remove(champ);
                    db.SaveChanges();
                    transaction.Commit();
                }
                catch (Exception)
                {
                    transaction.Rollback();
                    return RedirectToAction("Index", "Home", new { error = "Помилка при видаленні" });
                }
            }
            return RedirectToAction("Index", "Home");
        }

        public ActionResult CreateMatch(int champId)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Details", new { id = champId });
            ViewBag.Champ_ID = champId;
            var teams = db.Team.Where(t => t.Champ_ID == champId).OrderBy(t => t.Name).ToList();
            ViewBag.HomeTeam_ID = new SelectList(teams, "Team_ID", "Name");
            ViewBag.AwayTeam_ID = new SelectList(teams, "Team_ID", "Name");
            ViewBag.Stadium_ID = new SelectList(db.Stadium.OrderBy(s => s.Name), "Stadium_ID", "Name");
            ViewBag.Referee_ID = new SelectList(db.Referee.OrderBy(r => r.Surname), "Referee_ID", "Surname");
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult CreateMatch(Match match)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            if (match.HomeTeam_ID == match.AwayTeam_ID)
                ModelState.AddModelError("", "Команда не може грати сама з собою.");

            bool homeBusy = db.Match.Any(m => m.Champ_ID == match.Champ_ID && m.Round == match.Round && (m.HomeTeam_ID == match.HomeTeam_ID || m.AwayTeam_ID == match.HomeTeam_ID));
            bool awayBusy = db.Match.Any(m => m.Champ_ID == match.Champ_ID && m.Round == match.Round && (m.HomeTeam_ID == match.AwayTeam_ID || m.AwayTeam_ID == match.AwayTeam_ID));

            if (homeBusy) ModelState.AddModelError("HomeTeam_ID", "Господарі вже мають матч у цьому турі.");
            if (awayBusy) ModelState.AddModelError("AwayTeam_ID", "Гості вже мають матч у цьому турі.");

            if (ModelState.IsValid)
            {
                match.HomeScore = 0; match.AwayScore = 0; match.IsFinished = false;
                db.Match.Add(match);
                db.SaveChanges();
                return RedirectToAction("Details", new { id = match.Champ_ID, round = match.Round });
            }

            ViewBag.Champ_ID = match.Champ_ID;
            var teams = db.Team.Where(t => t.Champ_ID == match.Champ_ID).OrderBy(t => t.Name).ToList();
            ViewBag.HomeTeam_ID = new SelectList(teams, "Team_ID", "Name", match.HomeTeam_ID);
            ViewBag.AwayTeam_ID = new SelectList(teams, "Team_ID", "Name", match.AwayTeam_ID);
            ViewBag.Stadium_ID = new SelectList(db.Stadium.OrderBy(s => s.Name), "Stadium_ID", "Name", match.Stadium_ID);
            ViewBag.Referee_ID = new SelectList(db.Referee.OrderBy(r => r.Surname), "Referee_ID", "Surname", match.Referee_ID);
            return View(match);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteMatch(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            var match = db.Match.Find(id);
            if (match == null) return HttpNotFound();
            int cId = match.Champ_ID;
            db.MatchEvent.RemoveRange(db.MatchEvent.Where(e => e.Match_ID == id));
            db.Match.Remove(match);
            db.SaveChanges();
            db.RefreshStandings(cId);
            return RedirectToAction("Details", new { id = cId });
        }

        public ActionResult CreateTeam(int champId)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Details", new { id = champId });
            ViewBag.Champ_ID = champId;
            var champ = db.Championship.Find(champId);
            ViewBag.ChampName = champ?.Name;
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult CreateTeam(Team team, int champId)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            team.Champ_ID = champId;
            ModelState.Clear();
            TryValidateModel(team);

            if (ModelState.IsValid)
            {
                db.Team.Add(team);
                db.SaveChanges();
                db.RefreshStandings(champId);
                return RedirectToAction("Details", new { id = champId });
            }
            ViewBag.Champ_ID = champId;
            return View(team);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteTeam(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            var team = db.Team.Find(id);
            if (team == null) return HttpNotFound();
            int cId = team.Champ_ID;
            db.Player.RemoveRange(db.Player.Where(p => p.Team_ID == id));
            db.Team.Remove(team);
            db.SaveChanges();
            db.RefreshStandings(cId);
            return RedirectToAction("Details", new { id = cId });
        }

        public ActionResult TeamDetails(int id)
        {
            // Якщо користувач не увійшов — відправляємо на сторінку логіну
            if (Session["UserName"] == null)
            {
                return RedirectToAction("Login", "Account");
            }

            var team = db.Team.Include(t => t.Championship).FirstOrDefault(t => t.Team_ID == id);
            if (team == null) return HttpNotFound();

            var players = db.Player.Where(p => p.Team_ID == id)
                .OrderBy(p => p.Position)
                .ThenBy(p => p.Surname)
                .ToList();

            ViewBag.TeamName = team.Name;
            ViewBag.ChampId = team.Champ_ID;
            ViewBag.Team_ID = id;

            return View(players);
        }

        public ActionResult AddPlayer(int teamId)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("TeamDetails", new { id = teamId });
            var team = db.Team.Find(teamId);
            ViewBag.Team_ID = teamId;
            ViewBag.TeamName = team?.Name;
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult AddPlayer(Player player)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            if (ModelState.IsValid)
            {
                player.Goals = 0;
                db.Player.Add(player);
                db.SaveChanges();
                return RedirectToAction("TeamDetails", new { id = player.Team_ID });
            }
            ViewBag.Team_ID = player.Team_ID;
            return View(player);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult DeletePlayer(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");
            var player = db.Player.Find(id);
            if (player == null) return HttpNotFound();
            int tId = player.Team_ID;
            db.MatchEvent.RemoveRange(db.MatchEvent.Where(e => e.Player_ID == id));
            db.Player.Remove(player);
            db.SaveChanges();
            return RedirectToAction("TeamDetails", new { id = tId });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteGoal(int id) 
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            var goalEvent = db.MatchEvent.Find(id);
            if (goalEvent == null) return HttpNotFound();

            int matchId = goalEvent.Match_ID;
            db.MatchEvent.Remove(goalEvent);
            db.SaveChanges();

            return RedirectToAction("MatchDetails", new { id = matchId });
        }

        // GET: ChampionshipDetails/Edit/5
        public ActionResult Edit(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            var championship = db.Championship.Find(id);
            if (championship == null) return HttpNotFound();

            return View(championship);
        }

        // POST: ChampionshipDetails/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit(Championship championship)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            if (championship.EndDate.HasValue && championship.EndDate < championship.StartDate)
            {
                ModelState.AddModelError("EndDate", "Дата завершення не може бути раніше дати початку.");
            }

            if (ModelState.IsValid)
            {
                db.Entry(championship).State = EntityState.Modified;
                db.SaveChanges();
                return RedirectToAction("Index", "Home");
            }
            return View(championship);
        }

        // GET: ChampionshipDetails/EditTeam/5
        public ActionResult EditTeam(int id)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            var team = db.Team.Find(id);
            if (team == null) return HttpNotFound();

            return View(team);
        }

        // POST: ChampionshipDetails/EditTeam/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult EditTeam(Team team)
        {
            if (Session["Role"]?.ToString() != "Admin") return RedirectToAction("Index", "Home");

            if (team.FoundedYear.HasValue && (team.FoundedYear < 1801 || team.FoundedYear > 2025))
            {
                ModelState.AddModelError("FoundedYear", "Рік заснування має бути між 1801 та 2025.");
            }

            if (ModelState.IsValid)
            {
                try
                {
                    db.Entry(team).State = EntityState.Modified;
                    db.SaveChanges();
                    return RedirectToAction("Details", new { id = team.Champ_ID });
                }
                catch (System.Data.Entity.Infrastructure.DbUpdateException)
                {
                    ModelState.AddModelError("Name", "Команда з такою назвою вже існує в базі даних.");
                }
            }
            return View(team);
        }

        protected override void Dispose(bool disposing)
        {
            if (disposing) db.Dispose();
            base.Dispose(disposing);
        }
    }
}