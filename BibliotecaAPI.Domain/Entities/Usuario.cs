using Microsoft.AspNetCore.Identity;
namespace BibliotecaAPI.Domain.Entities;
public class Usuario : IdentityUser {
    public string Nombre { get; set; } = string.Empty;
    public string Apellido { get; set; } = string.Empty;
    public ICollection<Reserva> Reservas { get; set; } = new List<Reserva>();
}
