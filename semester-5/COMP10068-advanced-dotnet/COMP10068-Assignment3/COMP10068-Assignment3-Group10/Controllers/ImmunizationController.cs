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
    /// <summary>
    /// API Controller for Immunization
    /// </summary>
    [Route("api/[controller]")]
    [ApiController]
    public class ImmunizationController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ImmunizationController(AppDbContext context)
        {
            _context = context;
        }

        /// <summary>
        /// GET request with queries
        /// </summary>
        /// <param name="creationTime">Creation Time</param>
        /// <param name="officialName">Official Name</param>
        /// <param name="tradeName">Trade Name</param>
        /// <param name="lotNumber">Lot Number</param>
        /// <returns></returns>
        [HttpGet]
        // GET: api/Immunization?queryParameter1={value}
        public async Task<ActionResult<IEnumerable<Immunization>>> GetImmunizationsByQuery(
            [FromQuery(Name = "creationTime")] string creationTime,
            [FromQuery(Name = "officialName")] string officialName,
            [FromQuery(Name = "tradeName")] string tradeName,
            [FromQuery(Name = "lotNumber")] string lotNumber)
        {
            // Check if all query fields are null
            List<bool> booleansList = new List<bool> {
                creationTime != null,
                officialName != null,
                tradeName != null,
                lotNumber != null
            };

            // Count only query fields that are not null
            int count = booleansList.Count(b => b == true);

            if (count == 0)
            {
                ErrorMessage errorMessage = new ErrorMessage("At least one field (creationTime, officialName, tradeName, lotNumber) must be provided in query.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }
            else if (count == 1)
            {
                if (creationTime != null)
                {
                    return await GetImmunizationsByCreationTime(creationTime);
                }
                else if (officialName != null)
                {
                    return await GetImmunizationsByOfficialName(officialName);
                }
                else if (tradeName != null)
                {
                    return await GetImmunizationsByTradeName(tradeName);
                }
                else
                {
                    return await GetImmunizationsByLotNumber(lotNumber);
                }
            }
            else
            {
                // ErrorMessage is JSON/XML serializable object (based on model) to become response body.
                // Additionally, all 401-500 status codes will be caught by custom ExceptionHandler middleware.
                return StatusCode(404);
            }
        }

        /// <summary>
        /// Helper method to get immunization by creation time
        /// </summary>
        /// <param name="creationTime"></param>
        /// <returns></returns>
        // GET: api/Immunization?creationTime={value}
        private async Task<ActionResult<IEnumerable<Immunization>>> GetImmunizationsByCreationTime([FromQuery(Name = "creationTime")] string creationTime)
        {
            DateTimeOffset dateTimeOffset = DateTimeOffset.Parse(creationTime);

            return await _context.Immunizations.Where(i => i.CreationTime.Equals(dateTimeOffset)).ToListAsync();
        }

        /// <summary>
        /// /// Helper method to get immunization by official name
        /// </summary>
        /// <param name="officialName"></param>
        /// <returns></returns>
        // GET: api/Immunization?officialName={value}
        private async Task<ActionResult<IEnumerable<Immunization>>> GetImmunizationsByOfficialName([FromQuery(Name = "officialName")] string officialName)
        {
            return await _context.Immunizations.Where(i => i.OfficialName.ToLower().Contains(officialName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// /// Helper method to get immunization by trade name
        /// </summary>
        /// <param name="tradeName"></param>
        /// <returns></returns>
        // GET: api/Immunization?tradeName={value}
        private async Task<ActionResult<IEnumerable<Immunization>>> GetImmunizationsByTradeName([FromQuery(Name = "tradeName")] string tradeName)
        {
            return await _context.Immunizations.Where(i => i.TradeName.ToLower().Contains(tradeName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// /// Helper method to get immunization by lot number
        /// </summary>
        /// <param name="lotNumber"></param>
        /// <returns></returns>
        // GET: api/Immunization?tradeName={value}
        private async Task<ActionResult<IEnumerable<Immunization>>> GetImmunizationsByLotNumber([FromQuery(Name = "lotNumber")] string lotNumber)
        {
            return await _context.Immunizations.Where(i => i.LotNumber.ToLower().Contains(lotNumber.ToLower())).ToListAsync();
        }

        /// <summary>
        /// GET request to get immunization by guid
        /// </summary>
        /// <param name="immunizationId"></param>
        /// <returns></returns>
        // GET: api/Immunization/5
        [HttpGet("{immunizationId}")]
        public async Task<ActionResult<Immunization>> GetImmunization(Guid immunizationId)
        {
            Immunization immunization = await _context.Immunizations.FindAsync(immunizationId);

            if (immunization == null)
            {
                ErrorMessage errorMessage = new ErrorMessage("Mandatory field missing. Must specify immunizationId parameter in route.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();

                return StatusCode(400, errorMessage);
            }

            return immunization;
        }

        /// <summary>
        /// Replace an entire immunization record
        /// </summary>
        /// <param name="immunizationId">Guid</param>
        /// <param name="immunization">Immunization Model from body</param>
        /// <returns></returns>
        // PUT: api/Immunization/5
        // To protect from overposting attacks, enable the specific properties you want to bind to, for
        // more details, see https://go.microsoft.com/fwlink/?linkid=2123754.
        [HttpPut("{immunizationId}")]
        public async Task<IActionResult> PutImmunization(Guid immunizationId, Immunization immunization)
        {
            // Validate model
            if (immunizationId != immunization.Id || 
                immunization.ExpirationDate == default ||
                String.IsNullOrWhiteSpace(immunization.LotNumber) ||
                String.IsNullOrWhiteSpace(immunization.OfficialName))
            {
                ErrorMessage errorMessage;
                if (immunizationId != immunization.Id)
                {
                    errorMessage = new ErrorMessage("Mandatory field missing. Must specify providerId parameter in route matching immunizationId in request body.");
                }
                else if (immunization.ExpirationDate == default)
                {
                    errorMessage = new ErrorMessage("ExpirationDate is required.");
                }
                else if (String.IsNullOrWhiteSpace(immunization.LotNumber))
                {
                    errorMessage = new ErrorMessage("LotNumber is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("OfficialName is required.");
                }
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }


            _context.Entry(immunization).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!ImmunizationExists(immunizationId))
                    return StatusCode(404);
                else
                    throw;
            }

            return StatusCode(200, await _context.Immunizations.FindAsync(immunizationId));
        }

        /// <summary>
        /// POST request to insert a new immunization record
        /// </summary>
        /// <param name="immunization">Model</param>
        /// <returns></returns>
        // POST: api/Immunization
        // To protect from overposting attacks, enable the specific properties you want to bind to, for
        // more details, see https://go.microsoft.com/fwlink/?linkid=2123754.
        [HttpPost]
        public async Task<ActionResult<Immunization>> PostImmunization(Immunization immunization)
        {
            // Validate model
            if (immunization.ExpirationDate == default || 
                String.IsNullOrWhiteSpace(immunization.LotNumber) ||
                String.IsNullOrWhiteSpace(immunization.OfficialName))
            {
                ErrorMessage errorMessage;
                if (immunization.ExpirationDate == default)
                {
                    errorMessage = new ErrorMessage("ExpirationDate is required.");
                }
                else if (String.IsNullOrWhiteSpace(immunization.LotNumber))
                {
                    errorMessage = new ErrorMessage("LotNumber is required.");
                }
                else 
                {
                    errorMessage = new ErrorMessage("OfficialName is required.");
                }
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            _context.Immunizations.Add(immunization);
            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateException ex)
            {
                _context.Immunizations.Remove(immunization);
                if(ex.InnerException == null) 
                    throw new Exception(ex.Message);
                else
                    throw new Exception(ex.InnerException.Message); 
            }

            return CreatedAtAction("GetImmunization", new { immunizationId = immunization.Id }, immunization);
        }

        /// <summary>
        /// DELETE request to delete a row by GUID
        /// </summary>
        /// <param name="immunizationId">Guid</param>
        /// <returns></returns>
        // DELETE: api/Immunization/5
        [HttpDelete("{immunizationId}")]
        public async Task<ActionResult<Immunization>> DeleteImmunization(Guid immunizationId)
        {
            Immunization immunization = await _context.Immunizations.FindAsync(immunizationId);
            if (immunization == null)
                return StatusCode(404);

            _context.Immunizations.Remove(immunization);
            await _context.SaveChangesAsync();

            return StatusCode(204, immunization);
        }

        /// <summary>
        /// Check if immunization exists used by put action
        /// </summary>
        /// <param name="immunizationId">Guid</param>
        /// <returns></returns>
        private bool ImmunizationExists(Guid immunizationId)
        {
            return _context.Immunizations.Any(e => e.Id == immunizationId);
        }
    }
}
