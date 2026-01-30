using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text.Json.Serialization;

namespace Practico_ExamP1_AllanM.Models
{
    [Table("Miembros")]
    public class Miembro
    {
        [Key]
        public int miembro_id { get; set; }

        public string nombre { get; set; }
        public string apellido { get; set; }
        public string email { get; set; }
        public string telefono { get; set; }

        [ForeignKey(nameof(Club))] 
        public int club_id { get; set; }
        [JsonIgnore] 
        public Club Club { get; set; }
    }
}
