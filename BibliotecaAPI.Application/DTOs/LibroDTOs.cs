namespace BibliotecaAPI.Application.DTOs;
public record LibroCreateDto(string Titulo, int AutorId, string Genero, int AnioPublicacion, int CantidadDisponible);
public record LibroUpdateDto(string Titulo, int AutorId, string Genero, int AnioPublicacion, int CantidadDisponible);
public record LibroResponseDto(int Id, string Titulo, string NombreAutor, string Genero, int AnioPublicacion, int CantidadDisponible);
