using BibliotecaAPI.Application.DTOs;
namespace BibliotecaAPI.Application.Interfaces;
public interface IReservaService {
    Task<IEnumerable<ReservaResponseDto>> GetAllAsync();
    Task<IEnumerable<ReservaResponseDto>> GetByUsuarioAsync(string usuarioId);
    Task<ReservaResponseDto> CreateAsync(string usuarioId, ReservaCreateDto dto);
    Task<ReservaResponseDto> CancelAsync(int id, string usuarioId);
}
