using Practico_ExamP1_AllanM.Models;
using Microsoft.EntityFrameworkCore;

namespace Practico_ExamP1_AllanM.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options) { }

        public DbSet<Club> Clubes { get; set; }
        public DbSet<Miembro> Miembros { get; set; }
    }
}

