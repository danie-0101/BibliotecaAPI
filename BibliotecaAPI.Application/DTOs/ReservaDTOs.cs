namespace BibliotecaAPI.Application.DTOs;
public record ReservaCreateDto(int LibroId, DateTime FechaExpiracion);
public record ReservaResponseDto(int Id, string TituloLibro, string NombreUsuario, DateTime FechaReserva, DateTime FechaExpiracion, string Estado);
