using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using Microsoft.AspNetCore.Mvc;
namespace BibliotecaAPI.WebAPI.Controllers;
[ApiController][Route("api/[controller]")]
public class AuthController(IAuthService authService) : ControllerBase {
    [HttpPost("register")]
    public async Task<IActionResult> Register(RegisterDto dto) {
        try { return Ok(await authService.RegisterAsync(dto)); }
        catch (Exception ex) { return BadRequest(new { ex.Message }); }
    }
    [HttpPost("login")]
    public async Task<IActionResult> Login(LoginDto dto) {
        try { return Ok(await authService.LoginAsync(dto)); }
        catch (UnauthorizedAccessException ex) { return Unauthorized(new { ex.Message }); }
    }
}
