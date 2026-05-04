using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface ILibroRepository {
    Task<IEnumerable<Libro>> GetAllAsync();
    Task<Libro?> GetByIdAsync(int id);
    Task<Libro> CreateAsync(Libro libro);
    Task<Libro> UpdateAsync(Libro libro);
    Task DeleteAsync(int id);
}
