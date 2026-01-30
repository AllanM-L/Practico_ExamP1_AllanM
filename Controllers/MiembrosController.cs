using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Practico_ExamP1_AllanM.Data;
using Practico_ExamP1_AllanM.Models;

namespace Practico_ExamP1_AllanM.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class MiembrosController : ControllerBase
    {
        private readonly AppDbContext _context;

        public MiembrosController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            return Ok(await _context.Miembros.Include(m => m.Club).ToListAsync());
        }

        [HttpPost]
        public async Task<IActionResult> Post(Miembro miembro)
        {
            _context.Miembros.Add(miembro);
            await _context.SaveChangesAsync();
            return Ok(miembro);
        }
    }
}
