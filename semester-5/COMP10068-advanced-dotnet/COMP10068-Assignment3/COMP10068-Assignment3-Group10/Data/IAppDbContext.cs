using COMP10068_Assignment3_Group10.Models;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace COMP10068_Assignment3_Group10.Data
{
  public interface IAppDbContext : IDisposable
  {
    public DbSet<Immunization> Immunizations { get; set; }
    public DbSet<Organization> Organizations { get; set; }
    public DbSet<Patient> Patients { get; set; }
    public DbSet<Provider> Providers { get; set; }
    public DbSet<COMP10068_Assignment3_Group10.Models.ErrorMessage> ErrorMessages { get; set; }
    Task<int> SaveChangesAsync(CancellationToken cancellationToken);
  }
}
