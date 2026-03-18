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
    // RouteAttribute is used whenever applying the ApiControllerAttribute and defines attribute routing for this controller.
    [Route("api/[controller]")]
    // ApiControllerAttribute adds automatic model validation checking and any action with an invalid model will return a 
    // BadRequest with the details of the validation errors.
    [ApiController]
    public class PatientController : ControllerBase
    {
        private readonly AppDbContext _context;

        public PatientController(AppDbContext context)
        {
            _context = context;
        }

        /// <summary>
        /// GET: api/Patient
        /// 
        /// Retrieves all patients matching query string accepting routes only with templates:
        ///   /Patient
        ///   /Patient?firstName={value}
        ///   /Patient?lastName={value}
        ///   /Patient?dateOfBirth={value}
        /// </summary>
        /// <returns>List of patients retrieved based on endpoint query string</returns>
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Patient>>> GetPatients(
          [FromQuery(Name = "firstName")] string firstName,
          [FromQuery(Name = "lastName")] string lastName,
          [FromQuery(Name = "dateOfBirth")] string dateOfBirth)
        {
            List<bool> booleansList = new List<bool> {
        firstName != null,
        lastName != null,
        dateOfBirth != null
      };

            int count = booleansList.Count(b => b == true);

            if (count == 0)
            {
                ErrorMessage errorMessage = new ErrorMessage("At least one field (firstName, lastName, dateOfBirth) must be provided in query.");
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }
            else if (count == 1)
            {
                // Conditions for valid endpoints querying patients exclusively by firstName, lastName, or dateOfBirth.
                if (firstName != null)
                    return await GetPatientsByFirstName(firstName);
                else if (lastName != null)
                    return await GetPatientsByLastName(lastName);
                else
                    return await GetPatientsByDateOfBirth(dateOfBirth);
            }
            else
            {
                // ErrorMessage is JSON/XML serializable object (based on model) to become response body.
                // Additionally, all 400-500 status codes will be caught by custom ExceptionHandler middleware.
                return StatusCode(404);
            }
        }

        /// <summary>
        /// Helper method used to retrieve a list of patients in DB context based on a dateOfBirth.
        /// </summary>
        /// <param name="dateOfBirth">Date of birth for patients being retrieved.</param>
        /// <returns>List of patients with same date of birth parameter.</returns>
        private async Task<ActionResult<IEnumerable<Patient>>> GetPatientsByDateOfBirth(string dateOfBirth)
        {
            return await _context.Patients.Where(p => p.DateOfBirth.Equals(DateTimeOffset.Parse(dateOfBirth))).ToListAsync();
        }

        /// <summary>
        /// Helper method used to retrieve a list of patients in DB context based on a lastName.
        /// </summary>
        /// <param name="lastName">Last name of patients being retrieved.</param>
        /// <returns>List of patients with same last name parameter.</returns>
        private async Task<ActionResult<IEnumerable<Patient>>> GetPatientsByLastName(string lastName)
        {
            return await _context.Patients.Where(p => p.LastName.ToLower().Contains(lastName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// Helper method used to retrieve a list of patients in DB context based on a firstName.
        /// </summary>
        /// <param name="firstName">First name of patients being retrieved.</param>
        /// <returns>List of patients with same dfirst name parameter.</returns>
        private async Task<ActionResult<IEnumerable<Patient>>> GetPatientsByFirstName(string firstName)
        {
            return await _context.Patients.Where(p => p.FirstName.ToLower().Contains(firstName.ToLower())).ToListAsync();
        }

        /// <summary>
        /// GET: api/Patient/5
        /// 
        /// Retrieves a single patient record by the patient id. 
        /// </summary>
        /// <param name="patientId"></param>
        /// <returns>Single patient record parametrized by patientId</returns>
        [HttpGet("{patientId}")]
        public async Task<ActionResult<Patient>> GetPatient(Guid patientId)
        {
            Patient patient = await _context.Patients.FindAsync(patientId);

            if (patient == null)
            {
                ErrorMessage errorMessage = new ErrorMessage("Mandatory field missing. Must specify patientId parameter in route.");

                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            return patient;
        }

        /// <summary>
        /// PUT: api/Patient/5
        /// 
        /// By using attribute routing, the FromBodyAttribute is inferred for the patient parameter since it is a complex type.
        /// The body from a request's HttpContext is used to create the Patient passed in here.
        /// </summary>
        /// <param name="patientId">Id of patient being updated</param>
        /// <param name="patient">Updated Patient object</param>
        /// <returns>Http status code after request to update patient parametrized by patientId</returns>
        [HttpPut("{patientId}")]
        public async Task<IActionResult> PutPatient(Guid patientId, Patient patient)
        {
            // Validate model
            if (patientId != patient.Id ||
                String.IsNullOrWhiteSpace(patient.FirstName) ||
                String.IsNullOrWhiteSpace(patient.LastName) ||
                patient.DateOfBirth == default)
            {
                ErrorMessage errorMessage;

                if (patientId != patient.Id)
                {
                    errorMessage = new ErrorMessage("Mandatory field missing. Must specify providerId parameter in route matching patientId in request body.");
                }
                else if (String.IsNullOrWhiteSpace(patient.FirstName))
                {
                    errorMessage = new ErrorMessage("FirstName is required.");
                }
                else if (String.IsNullOrWhiteSpace(patient.LastName))
                {
                    errorMessage = new ErrorMessage("LastName is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("DateOfBirth is required.");
                }
                errorMessage.StatusCode = 400;
                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            _context.Entry(patient).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!PatientExists(patientId))
                    return StatusCode(404);
                else
                    throw;
            }

            return StatusCode(200, await _context.Patients.FindAsync(patientId));
        }

        /// <summary>
        /// POST: api/Patient
        /// 
        /// Add newly created patient to the database.
        /// </summary>
        /// <param name="patient">Patient being added to the database</param>
        /// <returns></returns>
        [HttpPost]
        public async Task<ActionResult<Patient>> PostPatient(Patient patient)
        {
            // Validate model
            if (String.IsNullOrWhiteSpace(patient.FirstName) ||
                String.IsNullOrWhiteSpace(patient.LastName) ||
                patient.DateOfBirth == default)
            {
                ErrorMessage errorMessage;
                if (String.IsNullOrWhiteSpace(patient.FirstName))
                {
                    errorMessage = new ErrorMessage("FirstName is required.");
                }
                else if (String.IsNullOrWhiteSpace(patient.LastName))
                {
                    errorMessage = new ErrorMessage("LastName is required.");
                }
                else
                {
                    errorMessage = new ErrorMessage("DateOfBirth is required.");
                }

                errorMessage.StatusCode = 400;

                _context.ErrorMessages.Add(errorMessage);
                await _context.SaveChangesAsync();
                return StatusCode(400, errorMessage);
            }

            _context.Patients.Add(patient);
            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateException ex)
            {
                _context.Patients.Remove(patient);
                if(ex.InnerException == null) 
                    throw new Exception(ex.Message);
                else
                    throw new Exception(ex.InnerException.Message); 
            }

            return CreatedAtAction("GetPatient", new { patientId = patient.Id }, patient);
        }

        /// <summary>
        /// DELETE: api/Patient/5
        /// 
        /// Delete a patient by the patient id.
        /// </summary>
        /// <param name="patientId">Id of patient being deleted</param>
        /// <returns>Http status code after request to delete patient parametrized by patientId</returns>
        [HttpDelete("{patientId}")]
        public async Task<ActionResult<Patient>> DeletePatient(Guid patientId)
        {
            var patient = await _context.Patients.FindAsync(patientId);
            if (patient == null)
                return StatusCode(404);

            _context.Patients.Remove(patient);
            await _context.SaveChangesAsync();

            return StatusCode(204, patient);
        }

        private bool PatientExists(Guid patientId)
        {
            return _context.Patients.Any(e => e.Id == patientId);
        }
    }
}