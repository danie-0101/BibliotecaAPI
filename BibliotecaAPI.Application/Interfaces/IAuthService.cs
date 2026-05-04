using BibliotecaAPI.Application.DTOs;
namespace BibliotecaAPI.Application.Interfaces;
public interface IAuthService {
    Task<AuthResponseDto> RegisterAsync(RegisterDto dto);
    Task<AuthResponseDto> LoginAsync(LoginDto dto);
}
