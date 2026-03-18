using COMP10068_Assignment3_Group10.Models;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace COMP10068_Assignment3_Group10.Data
{
    /// <summary>
    /// AppDbContext acts as Database Context for Assignment3
    /// </summary>
    public class AppDbContext : DbContext, IAppDbContext
    {
        /// <summary>
        /// Contructor for AppDbContext
        /// </summary>
        public AppDbContext()
        {
        }

        /// <summary>
        /// Constructor for app db context 
        /// </summary>
        /// <param name="options">Options to be used when constructing context</param>
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options)
        {
        }

        // Database Tables
        public DbSet<Immunization> Immunizations { get; set; }
        public DbSet<Organization> Organizations { get; set; }
        public DbSet<Patient> Patients { get; set; }
        public DbSet<Provider> Providers { get; set; }

        // Error message table for logging errors to database
        public DbSet<COMP10068_Assignment3_Group10.Models.ErrorMessage> ErrorMessages { get; set; }
    }
}
