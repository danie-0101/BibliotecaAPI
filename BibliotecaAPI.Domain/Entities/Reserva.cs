namespace BibliotecaAPI.Domain.Entities;
public class Reserva {
    public int Id { get; set; }
    public string UsuarioId { get; set; } = string.Empty;
    public Usuario Usuario { get; set; } = null!;
    public int LibroId { get; set; }
    public Libro Libro { get; set; } = null!;
    public DateTime FechaReserva { get; set; } = DateTime.UtcNow;
    public DateTime FechaExpiracion { get; set; }
    public EstadoReserva Estado { get; set; } = EstadoReserva.Activa;
}
public enum EstadoReserva { Activa, Cancelada, Completada }
