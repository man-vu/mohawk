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
    public class NewScoreController : Controller
    {
        private readonly HASCContext _context;

        public NewScoreController(HASCContext context)
        {
            _context = context;
        }

        // GET: NewScore
        public async Task<IActionResult> Index(int refereeId)
        {
            var referees = from r in _context.Referees
                           orderby r.LastName
                           select new { RefereeId = r.RefereeId, Name = r.FirstName + " " + r.LastName };

            ViewBag.RefereeId = new SelectList(referees, "RefereeId", "Name");

            var selectReferee = refereeId;

            if (refereeId == 0)
            {
                var hASCContext = _context.Games.Include(g => g.AwayTeam).Include(g => g.HomeTeam).Include(g => g.Referee);
                return View(await hASCContext.ToListAsync());
            }
            else
            {
                var hASCContext = _context.Games.Where(g => g.RefereeId == selectReferee && g.HomeTeamScore == null).Include(g => g.AwayTeam).Include(g => g.HomeTeam).Include(g => g.Referee);
                return View(await hASCContext.ToListAsync());
            }
        }

        // GET: NewScore/Edit/5
        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null)
            {
                return NotFound();
            }

            var game = await _context.Games.FindAsync(id);
            if (game == null)
            {
                return NotFound();
            }
            ViewData["GameDate"] = new SelectList(_context.Games, "GameDate", "GameDate", game.GameDate);
            ViewData["Field"] = new SelectList(_context.Games, "Field", "Field", game.Field);
            ViewData["AwayTeamId"] = new SelectList(_context.Teams, "TeamId", "TeamId", game.AwayTeamId);
            ViewData["HomeTeamId"] = new SelectList(_context.Teams, "TeamId", "TeamId", game.HomeTeamId);
            ViewData["RefereeId"] = new SelectList(_context.Persons, "PersonId", "PersonId", game.RefereeId);
            return View(game);
        }

        // POST: NewScore/Edit/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details, see http://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("GameId,GameDate,Field,HomeTeamId,HomeTeamScore,AwayTeamId,AwayTeamScore,RefereeId,GameNotes")] Game game)
        {
            if (id != game.GameId)
            {
                return NotFound();
            }

            if (ModelState.IsValid)
            {
                try
                {
                    game.GameDate = _context.Games.Where(g => g.GameId == game.GameId).Select(g => g.GameDate).ToList().FirstOrDefault();
                    game.Field = _context.Games.Where(g => g.GameId == game.GameId).Select(g => g.Field).ToList().FirstOrDefault();

                    _context.Update(game);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!GameExists(game.GameId))
                    {
                        return NotFound();
                    }
                    else
                    {
                        throw;
                    }
                }
                return RedirectToAction(nameof(Index));
            }
            ViewData["AwayTeamId"] = new SelectList(_context.Teams, "TeamId", "TeamId", game.AwayTeamId);
            ViewData["HomeTeamId"] = new SelectList(_context.Teams, "TeamId", "TeamId", game.HomeTeamId);
            ViewData["RefereeId"] = new SelectList(_context.Persons, "PersonId", "PersonId", game.RefereeId);
            return View(game);
        }

        private bool GameExists(int id)
        {
            return _context.Games.Any(e => e.GameId == id);
        }
    }
}
