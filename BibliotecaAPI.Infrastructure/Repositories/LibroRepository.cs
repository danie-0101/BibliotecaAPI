using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using BibliotecaAPI.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;
namespace BibliotecaAPI.Infrastructure.Repositories;
public class LibroRepository(ApplicationDbContext db) : ILibroRepository {
    public async Task<IEnumerable<Libro>> GetAllAsync() => await db.Libros.Include(l => l.Autor).ToListAsync();
    public async Task<Libro?> GetByIdAsync(int id) => await db.Libros.Include(l => l.Autor).FirstOrDefaultAsync(l => l.Id == id);
    public async Task<Libro> CreateAsync(Libro libro) { db.Libros.Add(libro); await db.SaveChangesAsync(); return libro; }
    public async Task<Libro> UpdateAsync(Libro libro) { db.Libros.Update(libro); await db.SaveChangesAsync(); return libro; }
    public async Task DeleteAsync(int id) { var l = await db.Libros.FindAsync(id) ?? throw new KeyNotFoundException("Libro no encontrado."); db.Libros.Remove(l); await db.SaveChangesAsync(); }
}
