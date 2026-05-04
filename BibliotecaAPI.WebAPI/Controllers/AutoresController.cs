using BibliotecaAPI.Application.DTOs;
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
}
