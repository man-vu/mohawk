using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using COMP10068_Assignment3_Group10.Data;
using COMP10068_Assignment3_Group10.Models;

namespace COMP10068_Assignment3_Group10.Controllers
{
    /// <summary>
    /// API Controller for Organization
    /// </summary>
    [Route("api/[controller]")]
    [ApiController]
    public class OrganizationController : ControllerBase
    {
        private readonly AppDbContext _context;

        public OrganizationController(AppDbContext context)
        {
            _context = context;
        }

        /// <summary>
        ///  GET request to get Organization by guid
        /// </summary>
        /// <param name="organizationId"></param>
        /// <returns></returns>
        // GET: api/Organization/5
        [HttpGet("{organizationId}")]
        public async Task<ActionResult<Organization>> GetOrganization(Guid organizationId)
        {
            var organization = await _context.Organizations.FindAsync(organizationId);

            if (organization == null)
            {
                ErrorMessage errorMessage = new ErrorMessage("Mandatory field missing. Must specify organizationId parameter in route.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }

            return organization;
        }

        /// <summary>
        /// GET request with queries
        /// </summary>
        /// <param name="name">Organization Name</param>
        /// <param name="type">Organization Type</param>
        /// <returns></returns>
        // GET: api/Organization?queryParameter1={value}
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Organization>>> GetOrganizationsByQuery(
            [FromQuery(Name = "name")] string name,
            [FromQuery(Name = "type")] string type)
        {
            if (name != null ^ type != null)
            {
                if (name != null)
                {
                    return await GetOrganizationsByName(name);
                }
                else
                {
                    return await (GetOrganizationsByType(type));
                }
            }
            else if (name == null && type == null)
            {
                ErrorMessage errorMessage = new ErrorMessage("At least one field (type, name) must be provided in query.");

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }
            else
            {
                // ErrorMessage is JSON/XML serializable object (based on model) to become response body.
                // Additionally, all 400-500 status codes will be caught by custom ExceptionHandler middleware.
                return StatusCode(404);
            }
        }

        /// <summary>
        /// Helper method to get Organization by name
        /// </summary>
        /// <param name="name"></param>
        /// <returns></returns>
        // GET: api/Organization?name={value}
        private async Task<ActionResult<IEnumerable<Organization>>> GetOrganizationsByName([FromQuery(Name = "name")] string name)
        {
            var organization = await _context.Organizations.Where(o => o.Name.Contains(name.ToLower())).ToListAsync();

            return organization;
        }

        /// <summary>
        /// Helper method to get Organization by type
        /// </summary>
        /// <param name="type"></param>
        /// <returns></returns>
        // GET: api/Organization?type={value}
        private async Task<ActionResult<IEnumerable<Organization>>> GetOrganizationsByType([FromQuery(Name = "type")] string type)
        {
            if (type.Trim() != "1" && type.Trim() != "2" && type.Trim() != "3")
            {
                ErrorMessage errorMessage = new ErrorMessage("Type must be 1, 2, or 3.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }

            var organization = await _context.Organizations.Where(o => o.Type.Equals(type)).ToListAsync();

            return organization;
        }

        /// <summary>
        /// Replace an entire Organization record
        /// </summary>
        /// <param name="organizationId">Guid</param>
        /// <param name="organization">Model</param>
        /// <returns></returns>
        // PUT: api/Organization/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for
        // more details, see https://go.microsoft.com/fwlink/?linkid=2123754.
        [HttpPut("{organizationId}")]
        public async Task<IActionResult> PutOrganization(Guid organizationId, Organization organization)
        {
            // Validate model
            if (organizationId != organization.Id ||
                String.IsNullOrWhiteSpace(organization.Name) ||
                String.IsNullOrWhiteSpace(organization.Address) ||
                String.IsNullOrWhiteSpace(organization.Type))
            {
                ErrorMessage errorMessage;

                if (organizationId != organization.Id)
                {
                    errorMessage = new ErrorMessage("Mandatory field missing. Must specify providerId parameter in route matching organizationId in request body.");
                }
                else if (String.IsNullOrWhiteSpace(organization.Name))
                {
                    errorMessage = new ErrorMessage("Name is required.");
                }
                else if (String.IsNullOrWhiteSpace(organization.Address))
                {
                    errorMessage = new ErrorMessage("Address is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("Type is required.");
                }

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            if (organization.Type.Trim() != "1" && organization.Type.Trim() != "2" && organization.Type.Trim() != "3")
            {
                ErrorMessage errorMessage = new ErrorMessage("Type must be 1, 2, or 3.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }

            _context.Entry(organization).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!OrganizationExists(organizationId))
                    return StatusCode(404);
                else
                    throw;
            }

            return StatusCode(200, await _context.Organizations.FindAsync(organizationId));
        }

        /// <summary>
        /// POST request to insert a new organization record
        /// </summary>
        /// <param name="organization">Model</param>
        /// <returns></returns>
        // POST: api/Organization
        // To protect from overposting attacks, enable the specific properties you want to bind to, for
        // more details, see https://go.microsoft.com/fwlink/?linkid=2123754.
        [HttpPost]
        public async Task<ActionResult<Organization>> PostOrganization(Organization organization)
        {
            // Validate model
            if (String.IsNullOrWhiteSpace(organization.Name) ||
                String.IsNullOrWhiteSpace(organization.Address) ||
                String.IsNullOrWhiteSpace(organization.Type))
            {
                ErrorMessage errorMessage;
                if (String.IsNullOrWhiteSpace(organization.Name))
                {
                    errorMessage = new ErrorMessage("Name is required.");
                }
                else if (String.IsNullOrWhiteSpace(organization.Address))
                {
                    errorMessage = new ErrorMessage("Address is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("Type is required.");
                }

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            if (organization.Type.Trim() != "1" && organization.Type.Trim() != "2" && organization.Type.Trim() != "3")
            {
                ErrorMessage errorMessage = new ErrorMessage("Type must be 1, 2, or 3.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }

            _context.Organizations.Add(organization);
            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateException ex)
            {
                _context.Organizations.Remove(organization);
                if(ex.InnerException == null) 
                    throw new Exception(ex.Message);
                else
                    throw new Exception(ex.InnerException.Message); 
            }


            return CreatedAtAction("GetOrganization", new { organizationId = organization.Id }, organization);
        }

        /// <summary>
        /// /// DELETE request to delete a row by GUID
        /// </summary>
        /// <param name="organizationId"></param>
        /// <returns></returns>
        // DELETE: api/Organization/5
        [HttpDelete("{organizationId}")]
        public async Task<ActionResult<Organization>> DeleteOrganization(Guid organizationId)
        {
            var organization = await _context.Organizations.FindAsync(organizationId);
            if (organization == null)
                return StatusCode(404);

            _context.Organizations.Remove(organization);
            await _context.SaveChangesAsync();

            return StatusCode(204, organization);
        }

        /// <summary>
        /// Check if immunization exists used by put action
        /// </summary>
        /// <param name="organizationId">Guid</param>
        /// <returns></returns>
        private bool OrganizationExists(Guid organizationId)
        {
            return _context.Organizations.Any(e => e.Id == organizationId);
        }
    }
}
