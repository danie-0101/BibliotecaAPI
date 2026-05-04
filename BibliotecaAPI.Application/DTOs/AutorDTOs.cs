namespace BibliotecaAPI.Application.DTOs;
public record AutorCreateDto(string Nombre, string Apellido, string? Nacionalidad);
public record AutorResponseDto(int Id, string Nombre, string Apellido, string? Nacionalidad);
