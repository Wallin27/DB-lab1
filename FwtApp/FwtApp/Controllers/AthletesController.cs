using Microsoft.AspNetCore.Mvc;
using FwtApp.Models;

namespace FwtApp.Controllers
{
    public class AthletesController : Controller
    {
        private static readonly List<Athlete> athletes =
        [
            new Athlete { Name = "Léa Dubois",      Nationality = "FRA", Score = 95 },
            new Athlete { Name = "Sindre Ødegård",  Nationality = "NOR", Score = 93 },
            new Athlete { Name = "Elin Sjöström",   Nationality = "SWE", Score = 85 },
            new Athlete { Name = "Jakob Müller",    Nationality = "AUT", Score = 88 },
            new Athlete { Name = "Pau Vilaró",      Nationality = "ESP", Score = 88 },
            new Athlete { Name = "Hanna Kowalczyk", Nationality = "POL", Score = 84 },
            new Athlete { Name = "Liam O'Connor",   Nationality = "CAN", Score = 90 },
            new Athlete { Name = "Chloé Renaud",    Nationality = "SUI", Score = 88 },
            new Athlete { Name = "Takumi Satō",     Nationality = "JPN", Score = 84 },
            new Athlete { Name = "Freja Næss",      Nationality = "NOR", Score = 69 },

        ];

        [HttpGet]
        public IActionResult Index()
        {
            return View(athletes);
        }

        [HttpGet]
        public IActionResult Statistics()
        {
            var averageScore = athletes.Average(athlete => athlete.Score);
            var highestScore = athletes.Max(athlete => athlete.Score);
            var bestAthlete = athletes.OrderByDescending(athlete => athlete.Score).First();
            var ranking = athletes.OrderByDescending(athlete => athlete.Score).ToList();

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
        
    }
}
