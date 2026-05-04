using BibliotecaAPI.Application.DTOs;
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
}
