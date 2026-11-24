namespace FwtApp.Models;

using System.ComponentModel.DataAnnotations;

public class Athlete
{
	public int Id {get; set; }
	[Required(ErrorMessage = "Name is required")]
	public string Name { get; set; } = "";

	[Required(ErrorMessage = "Nationality is required")]
	[StringLength(3, MinimumLength = 3, ErrorMessage = "Nationality must be exactly 3 letters")]
	public string Nationality { get; set; } = "";

	[Range(0, 100, ErrorMessage = "Score must be between 0-100")]
	public int Score { get; set; }
}