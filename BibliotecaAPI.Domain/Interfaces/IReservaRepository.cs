using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface IReservaRepository {
    Task<IEnumerable<Reserva>> GetAllAsync();
    Task<IEnumerable<Reserva>> GetByUsuarioIdAsync(string usuarioId);
    Task<Reserva?> GetByIdAsync(int id);
    Task<Reserva> CreateAsync(Reserva reserva);
    Task<Reserva> UpdateAsync(Reserva reserva);
}
