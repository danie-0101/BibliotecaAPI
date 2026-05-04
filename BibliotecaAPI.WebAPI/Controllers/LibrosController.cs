using BibliotecaAPI.Application.DTOs;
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
}
