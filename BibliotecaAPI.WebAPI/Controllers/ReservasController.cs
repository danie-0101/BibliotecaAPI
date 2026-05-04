using System.Security.Claims;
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
}
