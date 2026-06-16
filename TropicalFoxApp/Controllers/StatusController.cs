using Microsoft.AspNetCore.Mvc;

namespace TropicalFoxApp.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class StatusController : ControllerBase
    {
        [HttpGet]
        public IActionResult Get() => Ok("TropicalFoxApp is alive!");
    }
}
