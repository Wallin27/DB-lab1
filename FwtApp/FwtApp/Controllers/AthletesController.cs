using Microsoft.AspNetCore.Mvc;
using FwtApp.Models;

namespace FwtApp.Controllers
{
    public class AthletesController : Controller
    {
        private static readonly List<Athlete> athletes =
        [
            new Athlete { Id = 1, Name = "Léa Dubois",      Nationality = "FRA", Score = 95 },
            new Athlete { Id = 2, Name = "Sindre Ødegård",  Nationality = "NOR", Score = 93 },
            new Athlete { Id = 3, Name = "Elin Sjöström",   Nationality = "SWE", Score = 85 },
            new Athlete { Id = 4, Name = "Jakob Müller",    Nationality = "AUT", Score = 88 },
            new Athlete { Id = 5, Name = "Pau Vilaró",      Nationality = "ESP", Score = 88 },
            new Athlete { Id = 6, Name = "Hanna Kowalczyk", Nationality = "POL", Score = 84 },
            new Athlete { Id = 7, Name = "Liam O'Connor",   Nationality = "CAN", Score = 90 },
            new Athlete { Id = 8, Name = "Chloé Renaud",    Nationality = "SUI", Score = 88 },
            new Athlete { Id = 9, Name = "Takumi Satō",     Nationality = "JPN", Score = 84 },
            new Athlete { Id = 10, Name = "Freja Næss",      Nationality = "NOR", Score = 69 },

        ];

        [HttpGet]
        public IActionResult Index()
        {
            return View(athletes);
        }

        [HttpGet]
        public IActionResult Statistics()
        {

            if (athletes.Count == 0)
            {
                return View(athletes);
            }
            
            var averageScore = Math.Round(athletes.Average(a => a.Score), 2);
            var highestScore = athletes.Max(a => a.Score);
            var bestAthlete = athletes.OrderByDescending(a => a.Score).First();
            var ranking = athletes.OrderByDescending(a => a.Score).ToList();

            ViewData["AverageScore"] = averageScore;
            ViewData["HighestScore"] = highestScore;
            ViewBag.BestAthlete = bestAthlete;
            return View(ranking);
        }

        [HttpGet]
        public IActionResult Create()
        {
            return View();
        }


        [HttpPost]
        public IActionResult Create(Athlete athlete)
        {
            // Check if entered info is correct, if false then return user input
            if (!ModelState.IsValid)
            {
                return View(athlete);
            }
            athlete.Nationality = athlete.Nationality.ToUpper();

            athlete.Id = athletes.Count == 0 ? 1 : athletes.Max(a => a.Id) + 1;
            athletes.Add(athlete);

            return RedirectToAction("Index");
        }

        [HttpGet]
        public IActionResult Edit(int id)
        {
            var athlete = athletes.FirstOrDefault(a => a.Id == id);
            if (athlete == null)
            {
                return NotFound();
            }
            return View(athlete);
        }

        [HttpPost]
        public IActionResult Edit(Athlete athlete)
        {
            if (!ModelState.IsValid)
            {
                return View(athlete);
            }
            var existing = athletes.FirstOrDefault(a => a.Id == athlete.Id);
            if (existing == null)
            {
                return NotFound();
            }

            existing.Name = athlete.Name;
            existing.Nationality = athlete.Nationality.ToUpper();
            existing.Score = athlete.Score;

            return RedirectToAction("Index");
        }

        [HttpPost]
        public IActionResult Delete(int id)
        {
            var athlete = athletes.FirstOrDefault(a => a.Id == id);
            if (athlete == null)
            {
                return NotFound();
            }
            athletes.Remove(athlete);
            return RedirectToAction("Index");
        }
    }
}
