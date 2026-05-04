namespace BibliotecaAPI.Domain.Entities;
public class Libro {
    public int Id { get; set; }
    public string Titulo { get; set; } = string.Empty;
    public int AutorId { get; set; }
    public Autor Autor { get; set; } = null!;
    public string Genero { get; set; } = string.Empty;
    public int AnioPublicacion { get; set; }
    public int CantidadDisponible { get; set; }
    public ICollection<Reserva> Reservas { get; set; } = new List<Reserva>();
}
