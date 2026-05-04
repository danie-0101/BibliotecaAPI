using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using BibliotecaAPI.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;
namespace BibliotecaAPI.Infrastructure.Repositories;
public class AutorRepository(ApplicationDbContext db) : IAutorRepository {
    public async Task<IEnumerable<Autor>> GetAllAsync() => await db.Autores.ToListAsync();
    public async Task<Autor?> GetByIdAsync(int id) => await db.Autores.FindAsync(id);
    public async Task<Autor> CreateAsync(Autor autor) { db.Autores.Add(autor); await db.SaveChangesAsync(); return autor; }
    public async Task<Autor> UpdateAsync(Autor autor) { db.Autores.Update(autor); await db.SaveChangesAsync(); return autor; }
    public async Task DeleteAsync(int id) { var a = await db.Autores.FindAsync(id) ?? throw new KeyNotFoundException("Autor no encontrado."); db.Autores.Remove(a); await db.SaveChangesAsync(); }
}
