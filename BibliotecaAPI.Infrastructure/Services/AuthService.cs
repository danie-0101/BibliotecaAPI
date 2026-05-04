using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using BibliotecaAPI.Application.DTOs;
using BibliotecaAPI.Application.Interfaces;
using BibliotecaAPI.Domain.Entities;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.IdentityModel.Tokens;
namespace BibliotecaAPI.Infrastructure.Services;
public class AuthService(UserManager<Usuario> userManager, IConfiguration config) : IAuthService {
    public async Task<AuthResponseDto> RegisterAsync(RegisterDto dto) {
        var user = new Usuario { UserName = dto.Email, Email = dto.Email, Nombre = dto.Nombre, Apellido = dto.Apellido };
        var result = await userManager.CreateAsync(user, dto.Password);
        if (!result.Succeeded) throw new InvalidOperationException(string.Join(", ", result.Errors.Select(e => e.Description)));
        return new AuthResponseDto(GenerateToken(user), user.Email!, $"{user.Nombre} {user.Apellido}");
    }
    public async Task<AuthResponseDto> LoginAsync(LoginDto dto) {
        var user = await userManager.FindByEmailAsync(dto.Email) ?? throw new UnauthorizedAccessException("Credenciales invalidas.");
        if (!await userManager.CheckPasswordAsync(user, dto.Password)) throw new UnauthorizedAccessException("Credenciales invalidas.");
        return new AuthResponseDto(GenerateToken(user), user.Email!, $"{user.Nombre} {user.Apellido}");
    }
    private string GenerateToken(Usuario user) {
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(config["Jwt:Key"]!));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);
        var claims = new[] { new Claim(ClaimTypes.NameIdentifier, user.Id), new Claim(ClaimTypes.Email, user.Email!), new Claim(ClaimTypes.Name, $"{user.Nombre} {user.Apellido}") };
        var token = new JwtSecurityToken(issuer: config["Jwt:Issuer"], audience: config["Jwt:Audience"], claims: claims, expires: DateTime.UtcNow.AddHours(8), signingCredentials: creds);
        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
