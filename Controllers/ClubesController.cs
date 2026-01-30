using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Practico_ExamP1_AllanM.Data;
using Practico_ExamP1_AllanM.Models;

namespace Practico_ExamP1_AllanM.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ClubesController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ClubesController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<IActionResult> Get()
        {
            return Ok(await _context.Clubes.Include(c => c.Miembros).ToListAsync());
        }

        [HttpPost]
        public async Task<IActionResult> Post(Club club)
        {
            _context.Clubes.Add(club);
            await _context.SaveChangesAsync();
            return Ok(club);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> Put(int id, Club club)
        {
            if (id != club.club_id)
                return BadRequest();

            var clubDB = await _context.Clubes.FindAsync(id);

            if (clubDB == null)
                return NotFound();

            clubDB.nombre = club.nombre;
            clubDB.deporte = club.deporte;
            clubDB.ubicacion = club.ubicacion;
            clubDB.fecha_fundacion = club.fecha_fundacion;

            await _context.SaveChangesAsync();
            return Ok(clubDB);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(int id)
        {
            var club = await _context.Clubes.FindAsync(id);
            if (club == null) return NotFound();

            _context.Clubes.Remove(club);
            await _context.SaveChangesAsync();
            return Ok();
        }

    }

}

