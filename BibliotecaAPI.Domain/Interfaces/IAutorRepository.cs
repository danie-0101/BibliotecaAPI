using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface IAutorRepository {
    Task<IEnumerable<Autor>> GetAllAsync();
    Task<Autor?> GetByIdAsync(int id);
    Task<Autor> CreateAsync(Autor autor);
    Task<Autor> UpdateAsync(Autor autor);
    Task DeleteAsync(int id);
}
