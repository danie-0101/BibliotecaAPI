namespace BibliotecaAPI.Application.DTOs;
public record RegisterDto(string Nombre, string Apellido, string Email, string Password);
public record LoginDto(string Email, string Password);
public record AuthResponseDto(string Token, string Email, string NombreCompleto);
