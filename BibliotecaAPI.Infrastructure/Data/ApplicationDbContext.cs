using BibliotecaAPI.Domain.Entities;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;
namespace BibliotecaAPI.Infrastructure.Data;
public class ApplicationDbContext(DbContextOptions<ApplicationDbContext> options) : IdentityDbContext<Usuario>(options) {
    public DbSet<Autor> Autores => Set<Autor>();
    public DbSet<Libro> Libros => Set<Libro>();
    public DbSet<Reserva> Reservas => Set<Reserva>();
    protected override void OnModelCreating(ModelBuilder builder) {
        base.OnModelCreating(builder);
        builder.Entity<Autor>(e => { e.HasKey(a => a.Id); e.Property(a => a.Nombre).IsRequired().HasMaxLength(100); e.Property(a => a.Apellido).IsRequired().HasMaxLength(100); });
        builder.Entity<Libro>(e => { e.HasKey(l => l.Id); e.Property(l => l.Titulo).IsRequired().HasMaxLength(200); e.HasOne(l => l.Autor).WithMany(a => a.Libros).HasForeignKey(l => l.AutorId).OnDelete(DeleteBehavior.Restrict); });
        builder.Entity<Reserva>(e => { e.HasKey(r => r.Id); e.HasOne(r => r.Usuario).WithMany(u => u.Reservas).HasForeignKey(r => r.UsuarioId).OnDelete(DeleteBehavior.Cascade); e.HasOne(r => r.Libro).WithMany(l => l.Reservas).HasForeignKey(r => r.LibroId).OnDelete(DeleteBehavior.Restrict); });
    }
}
