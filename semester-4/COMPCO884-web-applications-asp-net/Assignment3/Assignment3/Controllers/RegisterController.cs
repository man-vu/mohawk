using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using Assignment3.Data;
using Assignment3.Models;
using System.Text.RegularExpressions;

namespace Assignment3.Controllers
{
    public class RegisterController : Controller
    {
        private readonly HASCContext _context;

        public RegisterController(HASCContext context)
        {
            _context = context;
        }

        // GET: Register
        public async Task<IActionResult> Index()
        {
            var hASCContext = _context.Persons.Include(p => p.Division).Include(p => p.Province).Include(p => p.SkillLevelNavigation).Include(p => p.Team);
            return View(await hASCContext.ToListAsync());
        }

        // GET: Register/Create
        public IActionResult Create()
        {
            ViewData["DivisionId"] = new SelectList(_context.Divisions, "DivisionId", "DivisionName");
            return View();
        }

        // POST: Register/Create
        // To protect from overposting attacks, enable the specific properties you want to bind to, for 
        // more details, see http://go.microsoft.com/fwlink/?LinkId=317598.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("FirstName,LastName,DivisionId,Email,BirthDate")] Person person)
        {
            ViewData["DivisionId"] = new SelectList(_context.Divisions, "DivisionId", "DivisionName", person.DivisionId);

            if (ModelState.IsValid)
            {
                bool checker = true;

                // Validate if all fields are filled
                if (String.IsNullOrEmpty(person.FirstName))
                {
                    ViewBag.FirstNameError = "The First Name field is required";
                    checker = false;
                }
                if (String.IsNullOrEmpty(person.LastName))
                {
                    ViewBag.LastNameError = "The First Name field is required";
                    checker = false;
                }
                if (String.IsNullOrEmpty(person.Email))
                {
                    ViewBag.EmailError = "The Email field is required";
                    checker = false;
                }
                if (person.BirthDate == null)
                {
                    ViewBag.BirthDateError = "The BirthDate field is required";
                    checker = false;
                }

                if (checker == false)
                {
                    return View(person);
                }

                // Validate Email
                if (!Regex.IsMatch(person.Email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$", RegexOptions.IgnoreCase))
                {
                    ViewBag.EmailError = "The Email field is not a valid address.";
                    checker = false;
                }

                // Validate birth date
                if (person.BirthDate is DateTime birthDate)
                {
                    int age = (int)((DateTime.Now - birthDate).TotalDays / 365.242199);

                    if (age < 18)
                    {
                        ViewBag.Error = "You must be at least 18 years of age to join the club.";
                    } 
                    else if (age >= 18 && checker == true)
                    {
                        int nextId = _context.Persons.Max(person => person.PersonId) + 1;

                        person.PersonId = nextId;

                        _context.Add(person);
                        await _context.SaveChangesAsync();

                        return RedirectToAction(nameof(Index));
                    }

                }
            }
            
            return View(person);
        }

        private bool PersonExists(int id)
        {
            return _context.Persons.Any(e => e.PersonId == id);
        }
    }
}
