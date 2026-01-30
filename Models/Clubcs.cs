using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Practico_ExamP1_AllanM.Models
{
    [Table("Clubes")]
    public class Club
    {
        [Key]
        public int club_id { get; set; }
        public string nombre { get; set; }
        public string deporte { get; set; }
        public string ubicacion { get; set; }
        public DateTime fecha_fundacion { get; set; }
        public ICollection<Miembro> Miembros { get; set; }
    }
}

