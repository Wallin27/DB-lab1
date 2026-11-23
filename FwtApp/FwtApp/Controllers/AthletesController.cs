using Microsoft.AspNetCore.Mvc;
using FwtApp.Models;

namespace FwtApp.Controllers
{
    public class AthletesController : Controller
    {
        // GET: AthletesController
        public ActionResult Index()
        {
            return View();
        }

    }
}
