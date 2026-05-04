Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Configurando BibliotecaAPI..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "`n[1/6] Agregando referencias entre proyectos..." -ForegroundColor Yellow
dotnet add BibliotecaAPI.Application/BibliotecaAPI.Application.csproj reference BibliotecaAPI.Domain/BibliotecaAPI.Domain.csproj
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj reference BibliotecaAPI.Application/BibliotecaAPI.Application.csproj
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj reference BibliotecaAPI.Domain/BibliotecaAPI.Domain.csproj
dotnet add BibliotecaAPI.WebAPI/BibliotecaAPI.WebAPI.csproj reference BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj
dotnet add BibliotecaAPI.WebAPI/BibliotecaAPI.WebAPI.csproj reference BibliotecaAPI.Application/BibliotecaAPI.Application.csproj

Write-Host "`n[2/6] Instalando paquetes NuGet..." -ForegroundColor Yellow
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj package Microsoft.EntityFrameworkCore.SqlServer
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj package Microsoft.EntityFrameworkCore.Tools
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj package Microsoft.AspNetCore.Identity.EntityFrameworkCore
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj package Microsoft.IdentityModel.Tokens
dotnet add BibliotecaAPI.Infrastructure/BibliotecaAPI.Infrastructure.csproj package System.IdentityModel.Tokens.Jwt
dotnet add BibliotecaAPI.WebAPI/BibliotecaAPI.WebAPI.csproj package Microsoft.AspNetCore.Authentication.JwtBearer
dotnet add BibliotecaAPI.WebAPI/BibliotecaAPI.WebAPI.csproj package Swashbuckle.AspNetCore
dotnet add BibliotecaAPI.WebAPI/BibliotecaAPI.WebAPI.csproj package Microsoft.EntityFrameworkCore.Design

Write-Host "`n[3/6] Creando carpetas..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Domain/Entities" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Domain/Interfaces" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Application/DTOs" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Application/Interfaces" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Application/Services" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Infrastructure/Data" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Infrastructure/Repositories" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.Infrastructure/Services" | Out-Null
New-Item -ItemType Directory -Force -Path "BibliotecaAPI.WebAPI/Controllers" | Out-Null
Remove-Item -Force -ErrorAction SilentlyContinue "BibliotecaAPI.Domain/Class1.cs"
Remove-Item -Force -ErrorAction SilentlyContinue "BibliotecaAPI.Application/Class1.cs"
Remove-Item -Force -ErrorAction SilentlyContinue "BibliotecaAPI.Infrastructure/Class1.cs"
Remove-Item -Force -ErrorAction SilentlyContinue "BibliotecaAPI.WebAPI/WeatherForecast.cs"
Remove-Item -Force -ErrorAction SilentlyContinue "BibliotecaAPI.WebAPI/Controllers/WeatherForecastController.cs"

Write-Host "`n[4/6] Creando archivos de codigo..." -ForegroundColor Yellow

Set-Content "BibliotecaAPI.Domain/Entities/Autor.cs" 'namespace BibliotecaAPI.Domain.Entities;
public class Autor {
    public int Id { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string Apellido { get; set; } = string.Empty;
    public string? Nacionalidad { get; set; }
    public ICollection<Libro> Libros { get; set; } = new List<Libro>();
}'

Set-Content "BibliotecaAPI.Domain/Entities/Libro.cs" 'namespace BibliotecaAPI.Domain.Entities;
public class Libro {
    public int Id { get; set; }
    public string Titulo { get; set; } = string.Empty;
    public int AutorId { get; set; }
    public Autor Autor { get; set; } = null!;
    public string Genero { get; set; } = string.Empty;
    public int AnioPublicacion { get; set; }
    public int CantidadDisponible { get; set; }
    public ICollection<Reserva> Reservas { get; set; } = new List<Reserva>();
}'

Set-Content "BibliotecaAPI.Domain/Entities/Reserva.cs" 'namespace BibliotecaAPI.Domain.Entities;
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
public enum EstadoReserva { Activa, Cancelada, Completada }'

Set-Content "BibliotecaAPI.Domain/Entities/Usuario.cs" 'using Microsoft.AspNetCore.Identity;
namespace BibliotecaAPI.Domain.Entities;
public class Usuario : IdentityUser {
    public string Nombre { get; set; } = string.Empty;
    public string Apellido { get; set; } = string.Empty;
    public ICollection<Reserva> Reservas { get; set; } = new List<Reserva>();
}'

Set-Content "BibliotecaAPI.Domain/Interfaces/ILibroRepository.cs" 'using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface ILibroRepository {
    Task<IEnumerable<Libro>> GetAllAsync();
    Task<Libro?> GetByIdAsync(int id);
    Task<Libro> CreateAsync(Libro libro);
    Task<Libro> UpdateAsync(Libro libro);
    Task DeleteAsync(int id);
}'

Set-Content "BibliotecaAPI.Domain/Interfaces/IAutorRepository.cs" 'using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface IAutorRepository {
    Task<IEnumerable<Autor>> GetAllAsync();
    Task<Autor?> GetByIdAsync(int id);
    Task<Autor> CreateAsync(Autor autor);
    Task<Autor> UpdateAsync(Autor autor);
    Task DeleteAsync(int id);
}'

Set-Content "BibliotecaAPI.Domain/Interfaces/IReservaRepository.cs" 'using BibliotecaAPI.Domain.Entities;
namespace BibliotecaAPI.Domain.Interfaces;
public interface IReservaRepository {
    Task<IEnumerable<Reserva>> GetAllAsync();
    Task<IEnumerable<Reserva>> GetByUsuarioIdAsync(string usuarioId);
    Task<Reserva?> GetByIdAsync(int id);
    Task<Reserva> CreateAsync(Reserva reserva);
    Task<Reserva> UpdateAsync(Reserva reserva);
}'

Set-Content "BibliotecaAPI.Application/DTOs/AuthDTOs.cs" 'namespace BibliotecaAPI.Application.DTOs;
public record RegisterDto(string Nombre, string Apellido, string Email, string Password);
public record LoginDto(string Email, string Password);
public record AuthResponseDto(string Token, string Email, string NombreCompleto);'

Set-Content "BibliotecaAPI.Application/DTOs/LibroDTOs.cs" 'namespace BibliotecaAPI.Application.DTOs;
public record LibroCreateDto(string Titulo, int AutorId, string Genero, int AnioPublicacion, int CantidadDisponible);
public record LibroUpdateDto(string Titulo, int AutorId, string Genero, int AnioPublicacion, int CantidadDisponible);
public record LibroResponseDto(int Id, string Titulo, string NombreAutor, string Genero, int AnioPublicacion, int CantidadDisponible);'

Set-Content "BibliotecaAPI.Application/DTOs/AutorDTOs.cs" 'namespace BibliotecaAPI.Application.DTOs;
public record AutorCreateDto(string Nombre, string Apellido, string? Nacionalidad);
public record AutorResponseDto(int Id, string Nombre, string Apellido, string? Nacionalidad);'

Set-Content "BibliotecaAPI.Application/DTOs/ReservaDTOs.cs" 'namespace BibliotecaAPI.Application.DTOs;
public record ReservaCreateDto(int LibroId, DateTime FechaExpiracion);
public record ReservaResponseDto(int Id, string TituloLibro, string NombreUsuario, DateTime FechaReserva, DateTime FechaExpiracion, string Estado);'

Set-Content "BibliotecaAPI.Application/Interfaces/IAuthService.cs" 'using BibliotecaAPI.Application.DTOs;
namespace BibliotecaAPI.Application.Interfaces;
public interface IAuthService {
    Task<AuthResponseDto> RegisterAsync(RegisterDto dto);
    Task<AuthResponseDto> LoginAsync(LoginDto dto);
}'

Set-Content "BibliotecaAPI.Application/Interfaces/IReservaService.cs" 'using BibliotecaAPI.Application.DTOs;
namespace BibliotecaAPI.Application.Interfaces;
public interface IReservaService {
    Task<IEnumerable<ReservaResponseDto>> GetAllAsync();
    Task<IEnumerable<ReservaResponseDto>> GetByUsuarioAsync(string usuarioId);
    Task<ReservaResponseDto> CreateAsync(string usuarioId, ReservaCreateDto dto);
    Task<ReservaResponseDto> CancelAsync(int id, string usuarioId);
}'

Set-Content "BibliotecaAPI.Application/Services/ReservaService.cs" 'using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
namespace BibliotecaAPI.Application.Services;
public class ReservaService(IReservaRepository reservaRepo, ILibroRepository libroRepo) : IReservaService {
    public async Task<IEnumerable<ReservaResponseDto>> GetAllAsync() {
        var reservas = await reservaRepo.GetAllAsync();
        return reservas.Select(r => new ReservaResponseDto(r.Id, r.Libro.Titulo, $"{r.Usuario.Nombre} {r.Usuario.Apellido}", r.FechaReserva, r.FechaExpiracion, r.Estado.ToString()));
    }
    public async Task<IEnumerable<ReservaResponseDto>> GetByUsuarioAsync(string usuarioId) {
        var reservas = await reservaRepo.GetByUsuarioIdAsync(usuarioId);
        return reservas.Select(r => new ReservaResponseDto(r.Id, r.Libro.Titulo, $"{r.Usuario.Nombre} {r.Usuario.Apellido}", r.FechaReserva, r.FechaExpiracion, r.Estado.ToString()));
    }
    public async Task<ReservaResponseDto> CreateAsync(string usuarioId, ReservaCreateDto dto) {
        var libro = await libroRepo.GetByIdAsync(dto.LibroId) ?? throw new KeyNotFoundException("Libro no encontrado.");
        if (libro.CantidadDisponible <= 0) throw new InvalidOperationException("No hay existencias disponibles para este libro.");
        libro.CantidadDisponible--;
        await libroRepo.UpdateAsync(libro);
        var reserva = new Reserva { UsuarioId = usuarioId, LibroId = dto.LibroId, FechaReserva = DateTime.UtcNow, FechaExpiracion = dto.FechaExpiracion, Estado = EstadoReserva.Activa };
        var created = await reservaRepo.CreateAsync(reserva);
        var full = await reservaRepo.GetByIdAsync(created.Id);
        return new ReservaResponseDto(full!.Id, full.Libro.Titulo, $"{full.Usuario.Nombre} {full.Usuario.Apellido}", full.FechaReserva, full.FechaExpiracion, full.Estado.ToString());
    }
    public async Task<ReservaResponseDto> CancelAsync(int id, string usuarioId) {
        var reserva = await reservaRepo.GetByIdAsync(id) ?? throw new KeyNotFoundException("Reserva no encontrada.");
        if (reserva.UsuarioId != usuarioId) throw new UnauthorizedAccessException("No puedes cancelar esta reserva.");
        if (reserva.Estado == EstadoReserva.Cancelada) throw new InvalidOperationException("La reserva ya esta cancelada.");
        reserva.Estado = EstadoReserva.Cancelada;
        var libro = await libroRepo.GetByIdAsync(reserva.LibroId);
        libro!.CantidadDisponible++;
        await libroRepo.UpdateAsync(libro);
        var updated = await reservaRepo.UpdateAsync(reserva);
        return new ReservaResponseDto(updated.Id, updated.Libro.Titulo, $"{updated.Usuario.Nombre} {updated.Usuario.Apellido}", updated.FechaReserva, updated.FechaExpiracion, updated.Estado.ToString());
    }
}'

Set-Content "BibliotecaAPI.Infrastructure/Data/ApplicationDbContext.cs" 'using BibliotecaAPI.Domain.Entities;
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
}'

Set-Content "BibliotecaAPI.Infrastructure/Repositories/LibroRepository.cs" 'using BibliotecaAPI.Domain.Entities;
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
}'

Set-Content "BibliotecaAPI.Infrastructure/Repositories/AutorRepository.cs" 'using BibliotecaAPI.Domain.Entities;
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
}'

Set-Content "BibliotecaAPI.Infrastructure/Repositories/ReservaRepository.cs" 'using BibliotecaAPI.Domain.Entities;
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
}'

Set-Content "BibliotecaAPI.Infrastructure/Services/AuthService.cs" 'using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using BibliotecaAPI.Domain.Entities;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.IdentityModel.Tokens;
namespace BibliotecaAPI.Infrastructure.Services;
public class AuthService(UserManager<Usuario> userManager, IConfiguration config) : IAuthService {
    public async Task<AuthResponseDto> RegisterAsync(RegisterDto dto) {
        var user = new Usuario { UserName = dto.Email, Email = dto.Email, Nombre = dto.Nombre, Apellido = dto.Apellido };
        var result = await userManager.CreateAsync(user, dto.Password);
        if (!result.Succeeded) throw new InvalidOperationException(string.Join(", ", result.Errors.Select(e => e.Description)));
        return new AuthResponseDto(GenerateToken(user), user.Email!, $"{user.Nombre} {user.Apellido}");
    }
    public async Task<AuthResponseDto> LoginAsync(LoginDto dto) {
        var user = await userManager.FindByEmailAsync(dto.Email) ?? throw new UnauthorizedAccessException("Credenciales invalidas.");
        if (!await userManager.CheckPasswordAsync(user, dto.Password)) throw new UnauthorizedAccessException("Credenciales invalidas.");
        return new AuthResponseDto(GenerateToken(user), user.Email!, $"{user.Nombre} {user.Apellido}");
    }
    private string GenerateToken(Usuario user) {
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(config["Jwt:Key"]!));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);
        var claims = new[] { new Claim(ClaimTypes.NameIdentifier, user.Id), new Claim(ClaimTypes.Email, user.Email!), new Claim(ClaimTypes.Name, $"{user.Nombre} {user.Apellido}") };
        var token = new JwtSecurityToken(issuer: config["Jwt:Issuer"], audience: config["Jwt:Audience"], claims: claims, expires: DateTime.UtcNow.AddHours(8), signingCredentials: creds);
        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}'

Set-Content "BibliotecaAPI.WebAPI/Controllers/AuthController.cs" 'using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using Microsoft.AspNetCore.Mvc;
namespace BibliotecaAPI.WebAPI.Controllers;
[ApiController][Route("api/[controller]")]
public class AuthController(IAuthService authService) : ControllerBase {
    [HttpPost("register")]
    public async Task<IActionResult> Register(RegisterDto dto) {
        try { return Ok(await authService.RegisterAsync(dto)); }
        catch (Exception ex) { return BadRequest(new { ex.Message }); }
    }
    [HttpPost("login")]
    public async Task<IActionResult> Login(LoginDto dto) {
        try { return Ok(await authService.LoginAsync(dto)); }
        catch (UnauthorizedAccessException ex) { return Unauthorized(new { ex.Message }); }
    }
}'

Set-Content "BibliotecaAPI.WebAPI/Controllers/AutoresController.cs" 'using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
namespace BibliotecaAPI.WebAPI.Controllers;
[ApiController][Route("api/[controller]")][Authorize]
public class AutoresController(IAutorRepository autorRepo) : ControllerBase {
    [HttpGet] public async Task<IActionResult> GetAll() => Ok((await autorRepo.GetAllAsync()).Select(a => new AutorResponseDto(a.Id, a.Nombre, a.Apellido, a.Nacionalidad)));
    [HttpPost] public async Task<IActionResult> Create(AutorCreateDto dto) { var a = new Autor { Nombre = dto.Nombre, Apellido = dto.Apellido, Nacionalidad = dto.Nacionalidad }; var c = await autorRepo.CreateAsync(a); return Ok(new AutorResponseDto(c.Id, c.Nombre, c.Apellido, c.Nacionalidad)); }
    [HttpPut("{id}")] public async Task<IActionResult> Update(int id, AutorCreateDto dto) { var a = await autorRepo.GetByIdAsync(id); if (a == null) return NotFound(); a.Nombre = dto.Nombre; a.Apellido = dto.Apellido; a.Nacionalidad = dto.Nacionalidad; var u = await autorRepo.UpdateAsync(a); return Ok(new AutorResponseDto(u.Id, u.Nombre, u.Apellido, u.Nacionalidad)); }
    [HttpDelete("{id}")] public async Task<IActionResult> Delete(int id) { await autorRepo.DeleteAsync(id); return NoContent(); }
}'

Set-Content "BibliotecaAPI.WebAPI/Controllers/LibrosController.cs" 'using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
namespace BibliotecaAPI.WebAPI.Controllers;
[ApiController][Route("api/[controller]")][Authorize]
public class LibrosController(ILibroRepository libroRepo, IAutorRepository autorRepo) : ControllerBase {
    [HttpGet] public async Task<IActionResult> GetAll() => Ok((await libroRepo.GetAllAsync()).Select(l => new LibroResponseDto(l.Id, l.Titulo, $"{l.Autor.Nombre} {l.Autor.Apellido}", l.Genero, l.AnioPublicacion, l.CantidadDisponible)));
    [HttpGet("{id}")] public async Task<IActionResult> GetById(int id) { var l = await libroRepo.GetByIdAsync(id); if (l == null) return NotFound(); return Ok(new LibroResponseDto(l.Id, l.Titulo, $"{l.Autor.Nombre} {l.Autor.Apellido}", l.Genero, l.AnioPublicacion, l.CantidadDisponible)); }
    [HttpPost] public async Task<IActionResult> Create(LibroCreateDto dto) { var autor = await autorRepo.GetByIdAsync(dto.AutorId); if (autor == null) return BadRequest(new { Message = "Autor no encontrado." }); var libro = new Libro { Titulo = dto.Titulo, AutorId = dto.AutorId, Genero = dto.Genero, AnioPublicacion = dto.AnioPublicacion, CantidadDisponible = dto.CantidadDisponible }; var c = await libroRepo.CreateAsync(libro); return CreatedAtAction(nameof(GetById), new { id = c.Id }, c); }
    [HttpPut("{id}")] public async Task<IActionResult> Update(int id, LibroUpdateDto dto) { var l = await libroRepo.GetByIdAsync(id); if (l == null) return NotFound(); l.Titulo = dto.Titulo; l.AutorId = dto.AutorId; l.Genero = dto.Genero; l.AnioPublicacion = dto.AnioPublicacion; l.CantidadDisponible = dto.CantidadDisponible; return Ok(await libroRepo.UpdateAsync(l)); }
    [HttpDelete("{id}")] public async Task<IActionResult> Delete(int id) { await libroRepo.DeleteAsync(id); return NoContent(); }
}'

Set-Content "BibliotecaAPI.WebAPI/Controllers/ReservasController.cs" 'using System.Security.Claims;
using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
namespace BibliotecaAPI.WebAPI.Controllers;
[ApiController][Route("api/[controller]")][Authorize]
public class ReservasController(IReservaService reservaService) : ControllerBase {
    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;
    [HttpGet] public async Task<IActionResult> GetAll() => Ok(await reservaService.GetAllAsync());
    [HttpGet("mis-reservas")] public async Task<IActionResult> GetMias() => Ok(await reservaService.GetByUsuarioAsync(UserId));
    [HttpPost] public async Task<IActionResult> Create(ReservaCreateDto dto) { try { return Ok(await reservaService.CreateAsync(UserId, dto)); } catch (InvalidOperationException ex) { return BadRequest(new { ex.Message }); } catch (KeyNotFoundException ex) { return NotFound(new { ex.Message }); } }
    [HttpPut("{id}/cancelar")] public async Task<IActionResult> Cancel(int id) { try { return Ok(await reservaService.CancelAsync(id, UserId)); } catch (KeyNotFoundException) { return NotFound(); } catch (UnauthorizedAccessException) { return Forbid(); } }
}'

Set-Content "BibliotecaAPI.WebAPI/appsettings.json" '{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=BibliotecaDB;Trusted_Connection=True;TrustServerCertificate=True;"
  },
  "Jwt": {
    "Key": "TuClaveSecretaSuperLarga1234567890ABC!!",
    "Issuer": "BibliotecaAPI",
    "Audience": "BibliotecaAPIUsers"
  },
  "Logging": { "LogLevel": { "Default": "Information", "Microsoft.AspNetCore": "Warning" } },
  "AllowedHosts": "*"
}'

Set-Content "BibliotecaAPI.WebAPI/Program.cs" 'using System.Text;
using BibliotecaAPI.Application.Interfaces;
using BibliotecaAPI.Application.Services;
using BibliotecaAPI.Domain.Entities;
using BibliotecaAPI.Domain.Interfaces;
using BibliotecaAPI.Infrastructure.Data;
using BibliotecaAPI.Infrastructure.Repositories;
using BibliotecaAPI.Infrastructure.Services;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;
var builder = WebApplication.CreateBuilder(args);
builder.Services.AddDbContext<ApplicationDbContext>(o => o.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));
builder.Services.AddIdentity<Usuario, IdentityRole>(o => { o.Password.RequireDigit = true; o.Password.RequiredLength = 6; o.Password.RequireNonAlphanumeric = false; }).AddEntityFrameworkStores<ApplicationDbContext>().AddDefaultTokenProviders();
var jwtKey = builder.Configuration["Jwt:Key"]!;
builder.Services.AddAuthentication(o => { o.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme; o.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme; }).AddJwtBearer(o => { o.TokenValidationParameters = new TokenValidationParameters { ValidateIssuer = true, ValidateAudience = true, ValidateLifetime = true, ValidateIssuerSigningKey = true, ValidIssuer = builder.Configuration["Jwt:Issuer"], ValidAudience = builder.Configuration["Jwt:Audience"], IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey)) }; });
builder.Services.AddScoped<ILibroRepository, LibroRepository>();
builder.Services.AddScoped<IAutorRepository, AutorRepository>();
builder.Services.AddScoped<IReservaRepository, ReservaRepository>();
builder.Services.AddScoped<IReservaService, ReservaService>();
builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c => { c.SwaggerDoc("v1", new OpenApiInfo { Title = "Biblioteca API", Version = "v1" }); c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme { Description = "JWT Authorization. Escribe: Bearer {token}", Name = "Authorization", In = ParameterLocation.Header, Type = SecuritySchemeType.ApiKey, Scheme = "Bearer" }); c.AddSecurityRequirement(new OpenApiSecurityRequirement { { new OpenApiSecurityScheme { Reference = new OpenApiReference { Type = ReferenceType.SecurityScheme, Id = "Bearer" } }, Array.Empty<string>() } }); });
var app = builder.Build();
app.UseSwagger(); app.UseSwaggerUI();
app.UseAuthentication(); app.UseAuthorization();
app.MapControllers();
app.Run();'

Write-Host "`n[5/6] Compilando..." -ForegroundColor Yellow
dotnet build

Write-Host "`n[6/6] Migracion y base de datos..." -ForegroundColor Yellow
dotnet ef migrations add InitialCreate --project BibliotecaAPI.Infrastructure --startup-project BibliotecaAPI.WebAPI
dotnet ef database update --project BibliotecaAPI.Infrastructure --startup-project BibliotecaAPI.WebAPI

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "  LISTO! Corre: Invoke-Item BibliotecaAPI.slnx" -ForegroundColor Green
Write-Host "  Luego presiona F5 en Visual Studio" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
