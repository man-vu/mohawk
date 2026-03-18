using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using COMP10068_Assignment3_Group10.Data;
using COMP10068_Assignment3_Group10.Models;

namespace COMP10068_Assignment3_Group10.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProviderController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ProviderController(AppDbContext context)
        {
            _context = context;
        }

        /// <summary>
        /// GET: api/Provider
        /// 
        /// Retrieves all providers matching query string accepting routes only with templates:
        ///   /Provider
        ///   /Provider?firstName={value}
        ///   /Provider?lastName={value}
        ///   /Provider?licenseNumber={value}
        /// </summary>
        /// <returns>List of providers retrieved based on endpoint query string</returns>
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Provider>>> GetProviders(
          [FromQuery(Name = "firstName")] string firstName,
          [FromQuery(Name = "lastName")] string lastName,
          [FromQuery(Name = "licenseNumber")] int? licenseNumber)
        {
            List<bool> booleansList = new List<bool> {
        firstName != null,
        lastName != null,
        licenseNumber != null
      };

            int count = booleansList.Count(b => b == true);

            if (count == 0)
            {
                ErrorMessage errorMessage = new ErrorMessage("At least one field (firstName, lastName, or licenseNumber) must be provided in query.");

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }
            else if (count == 1)
            {
                // Conditions for valid endpoints querying patients exclusively by firstName, lastName, or licenseNumber.
                if (firstName != null)
                    return await GetProvidersByFirstName(firstName);
                else if (lastName != null)
                    return await GetProvidersByLastName(lastName);
                else
                    return await GetProvidersByLicenseNumber(licenseNumber);
            }
            else
            {
                // ErrorMessage is JSON/XML serializable object (based on model) to become response body.
                // Additionally, all 400-500 status codes will be caught by custom ExceptionHandler middleware.
                return StatusCode(404);
            }
        }

        /// <summary>
        /// Helper method used to retrieve a list of Providers in DB context based on a licenseNumber.
        /// </summary>
        /// <param name="licenseNumber">License number for Providers being retrieved.</param>
        /// <returns>List of Providers with same license number parameter.</returns>
        private async Task<ActionResult<IEnumerable<Provider>>> GetProvidersByLicenseNumber(int? licenseNumber)
        {
            return await _context.Providers.Where(p => p.LicenseNumber.Equals(licenseNumber)).ToListAsync();
        }

        /// <summary>
        /// Helper method used to retrieve a list of Providers in DB context based on a lastName.
        /// </summary>
        /// <param name="lastName">Last name of Providers being retrieved.</param>
        /// <returns>List of Providers with same last name parameter.</returns>
        private async Task<ActionResult<IEnumerable<Provider>>> GetProvidersByLastName(string lastName)
        {
            return await _context.Providers.Where(p => p.LastName.ToLower().Contains(lastName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// Helper method used to retrieve a list of Providers in DB context based on a firstName.
        /// </summary>
        /// <param name="firstName">First name of Providers being retrieved.</param>
        /// <returns>List of Providers with same first name parameter.</returns>
        private async Task<ActionResult<IEnumerable<Provider>>> GetProvidersByFirstName(string firstName)
        {
            return await _context.Providers.Where(p => p.FirstName.ToLower().Contains(firstName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// GET: api/Provider/5
        /// 
        /// Retrieves a single provider record by the provider id. 
        /// </summary>
        /// <param name="providerId"></param>
        /// <returns>Single provider record parametrized by providerId</returns>
        [HttpGet("{providerId}")]
        public async Task<ActionResult<Provider>> GetProvider(Guid providerId)
        {
            Provider provider = await _context.Providers.FindAsync(providerId);

            if (provider == null)
            {
                ErrorMessage errorMessage = new ErrorMessage("Mandatory field missing. Must specify providerId parameter in route.");

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            return provider;
        }

        /// <summary>
        /// PUT: api/Provider/5
        /// 
        /// By using attribute routing, the FromBodyAttribute is inferred for the provider parameter since it is a complex type.
        /// The body from a request's HttpContext is used to create the Provider passed in here.
        /// </summary>
        /// <param name="providerId">Id of provider being updated</param>
        /// <param name="provider">Updated Provider object</param>
        /// <returns>Http status code after request to update provider parametrized by providerId</returns>
        [HttpPut("{providerId}")]
        public async Task<IActionResult> PutProvider(Guid providerId, Provider provider)
        {
            // Validate model since there is a possibility of provider being null
            if (provider is null)
            {
                ErrorMessage errorMessage = new ErrorMessage("One of the mandatory fields (firstName, lastName, or licenseNumber) is invalid");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }
            // Validate model
            if (providerId != provider.Id ||
                String.IsNullOrWhiteSpace(provider.FirstName) ||
                String.IsNullOrWhiteSpace(provider.LastName) ||
                provider.LicenseNumber == default ||
                String.IsNullOrWhiteSpace(provider.Address))
            {
                ErrorMessage errorMessage;

                if (providerId != provider.Id)
                {
                    errorMessage = new ErrorMessage("Mandatory field missing. Must specify providerId parameter in route matching providerId in request body.");
                }
                else if (String.IsNullOrWhiteSpace(provider.FirstName))
                {
                    errorMessage = new ErrorMessage("FirstName is required.");
                }
                else if (String.IsNullOrWhiteSpace(provider.LastName))
                {
                    errorMessage = new ErrorMessage("LastName is required.");
                }
                else if (provider.LicenseNumber == default)
                {
                    errorMessage = new ErrorMessage("LicenseNumber is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("Address is required.");
                }
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            _context.Entry(provider).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!ProviderExists(providerId))
                    return StatusCode(404);
                else
                    throw;
            }

            return StatusCode(200, await _context.Providers.FindAsync(providerId));
        }

        /// <summary>
        /// POST: api/Provider
        /// 
        /// Add newly created provider to the database.
        /// </summary>
        /// <param name="provider">Provider being added to the database</param>
        /// <returns></returns>
        [HttpPost]
        public async Task<ActionResult<Provider>> PostProvider(Provider provider)
        {
            // Validate model since there is a possibility of provider being null
            if (provider is null)
            {
                ErrorMessage errorMessage = new ErrorMessage("One of the mandatory fields (firstName, lastName, or licenseNumber) is invalid");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            // Validate model
            if (String.IsNullOrWhiteSpace(provider.FirstName) ||
                String.IsNullOrWhiteSpace(provider.LastName) ||
                provider.LicenseNumber == default ||
                String.IsNullOrWhiteSpace(provider.Address))
            {
                ErrorMessage errorMessage;
                if (String.IsNullOrWhiteSpace(provider.FirstName))
                {
                    errorMessage = new ErrorMessage("FirstName is required.");
                }
                else if (String.IsNullOrWhiteSpace(provider.LastName))
                {
                    errorMessage = new ErrorMessage("LastName is required.");
                }
                else if (provider.LicenseNumber == default)
                {
                    errorMessage = new ErrorMessage("LicenseNumber is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("Address is required.");
                }
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            _context.Providers.Add(provider);
            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateException ex)
            {
                _context.Providers.Remove(provider);
                if(ex.InnerException == null) 
                    throw new Exception(ex.Message);
                else
                    throw new Exception(ex.InnerException.Message); 
            }

            return CreatedAtAction("GetProvider", new { providerId = provider.Id }, provider);
        }

        /// <summary>
        /// DELETE: api/Provider/5
        /// 
        /// Delete a provider by the provider id.
        /// </summary>
        /// <param name="providerId">Id of provider being deleted</param>
        /// <returns>Http status code after request to delete provider parametrized by providerId</returns>
        [HttpDelete("{providerId}")]
        public async Task<ActionResult<Provider>> DeleteProvider(Guid providerId)
        {
            var provider = await _context.Providers.FindAsync(providerId);
            if (provider == null)
                return StatusCode(404);

            _context.Providers.Remove(provider);
            await _context.SaveChangesAsync();

            return StatusCode(204, provider);
        }

        private bool ProviderExists(Guid providerId)
        {
            return _context.Providers.Any(e => e.Id == providerId);
        }
    }
}
