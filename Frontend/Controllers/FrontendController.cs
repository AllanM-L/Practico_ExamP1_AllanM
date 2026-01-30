using Microsoft.AspNetCore.Mvc;

namespace Practico_ExamP1_AllanM.Frontend.Controllers
{
    public class FrontendController : Controller
    {
        public IActionResult Index()
        {
            return View();
        }
    }
}
