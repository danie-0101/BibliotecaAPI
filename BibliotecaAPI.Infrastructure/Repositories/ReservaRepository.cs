using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using BibliotecaAPI.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;
namespace BibliotecaAPI.Infrastructure.Repositories;
public class ReservaRepository(ApplicationDbContext db) : IReservaRepository {
    public async Task<IEnumerable<Reserva>> GetAllAsync() => await db.Reservas.Include(r => r.Libro).Include(r => r.Usuario).ToListAsync();
    public async Task<IEnumerable<Reserva>> GetByUsuarioIdAsync(string usuarioId) => await db.Reservas.Include(r => r.Libro).Include(r => r.Usuario).Where(r => r.UsuarioId == usuarioId).ToListAsync();
    public async Task<Reserva?> GetByIdAsync(int id) => await db.Reservas.Include(r => r.Libro).Include(r => r.Usuario).FirstOrDefaultAsync(r => r.Id == id);
    public async Task<Reserva> CreateAsync(Reserva reserva) { db.Reservas.Add(reserva); await db.SaveChangesAsync(); return reserva; }
    public async Task<Reserva> UpdateAsync(Reserva reserva) { db.Reservas.Update(reserva); await db.SaveChangesAsync(); return reserva; }
}
