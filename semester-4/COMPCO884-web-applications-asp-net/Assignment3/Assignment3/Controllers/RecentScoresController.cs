using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using Assignment3.Data;
using Assignment3.Models;

namespace Assignment3.Controllers
{
    public class RecentScoresController : Controller
    {
        private readonly HASCContext _context;

        public RecentScoresController(HASCContext context)
        {
            _context = context;
        }

        // GET: RecentScores
        public async Task<IActionResult> Index()
        {
            var hASCContext = _context.Games.Include(g => g.AwayTeam).Include(g => g.HomeTeam).Where(g => g.HomeTeamScore != null).OrderByDescending(g => g.GameDate).Take(10);
            return View(await hASCContext.ToListAsync());
        }

        private bool GameExists(int id)
        {
            return _context.Games.Any(e => e.GameId == id);
        }
    }
}
