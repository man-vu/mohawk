using COMP10068_Assignment3_Group10.Data;
using COMP10068_Assignment3_Group10.Models;
using COMP10068_Assignment3_Group10.Controllers;
using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore.Internal;
using System;
using Xunit;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace Assignment3_test
{
    /// <summary>
    /// Unit Tests for controllers associated with Assignment 3 REST API Endpoints
    /// </summary>
    public class UnitTest1
    {
        // The db context being used in each unit test (Set to in Memory DB in constructor)
        private AppDbContext context;

        /// <summary>
        /// Constructor for Unit Tests.
        /// Creates new AppDbContext using in memory database and adds 3 Organizations to the organization table. 
        /// </summary>
        public UnitTest1()
        {
            // Set options to use in memory database
            var options = new DbContextOptionsBuilder<AppDbContext>().UseInMemoryDatabase(databaseName: "healthData_tests").Options;
                      
            // Create context using options
            context = new AppDbContext(options);

            // Insantiate 3 organizations to be added to in memory database on start
            context.Organizations.AddRange(
                new Organization
                {
                    Id = new Guid("9564c806-b000-449d-99a3-5970af04bde1"),
                    Address = "123 Fake st.",
                    Name = "Vanderlay",
                    Type = "2"
                },
                new Organization
                {
                    Id = new Guid("78acdbc3-cc37-43b0-8617-8e3a805cd86d"),
                    Address = "123 Fake st.",
                    Name = "Paper Company",
                    Type = "2"
                },
                new Organization
                {
                    Id = new Guid("592d7142-9a0b-44ae-81eb-6ed3ffdbae57"),
                    Address = "1 Crescent Ave.",
                    Name = "doofenshmirtz evil incorporated",
                    Type = "3"
                }
            );
        }

        /// <summary>
        /// Tests GET Organization endpoint with a valid ID. Expected to return the organization associated with the ID
        /// </summary>
        [Fact]
        public async Task Get_ValidId_ReturnsOrganization()
        {
            // Arrange
            var organizationsController = new OrganizationController(context);

            // Act 
            var actionResult = await organizationsController.GetOrganization(new Guid("9564c806-b000-449d-99a3-5970af04bde1"));

            // Assert
            
            // Assert types before assigning
            Assert.IsType<ActionResult<Organization>>(actionResult);
            var organization = actionResult.Value;
            
            // Assert values
            Assert.Equal(new Guid("9564c806-b000-449d-99a3-5970af04bde1"), organization.Id);
            Assert.Equal("123 Fake st.", organization.Address);
            Assert.Equal("Vanderlay", organization.Name);
            Assert.Equal("2", organization.Type);
        }

        /// <summary>
        /// Tests POST Organization endpoint with a valid organization. Expected to return the organization being added.
        /// </summary>
        [Fact]
        public async Task Post_ValidOrganization_ReturnsOrganization()
        {
            // Arrange
            var organizationsController = new OrganizationController(context);

            // Act 
            var actionResult = await organizationsController.PostOrganization(
                new Organization
                {
                    Name = "Wayne Enterprises",
                    Address = "123 Gotham St.",
                    Type = "1"
                }               
            );

            // Assert

            // Assert types before casting
            Assert.IsType<CreatedAtActionResult>(actionResult.Result);
            var createdAtActionResult = (CreatedAtActionResult)actionResult.Result;
            Assert.IsType<Organization>(createdAtActionResult.Value);
            var organization = (Organization)createdAtActionResult.Value;

            // Assert values
            Assert.Equal("123 Gotham St.", organization.Address);
            Assert.Equal("Wayne Enterprises", organization.Name);
            Assert.Equal("1", organization.Type);
        }

        /// <summary>
        /// Tests DELETE Organization endpoint with an invalid ID. Expected to return the proper error code. 
        /// </summary>
        [Fact]
        public async Task Delete_InvalidOrganization_ReturnsError()
        {
            // Arrange
            var organizationsController = new OrganizationController(context);

            // Act 
            var actionResult = await organizationsController.DeleteOrganization(Guid.NewGuid());

            // Assert

            // Assert types before casting
            Assert.IsType<ObjectResult>(actionResult.Result);
            var objectResult = ((ObjectResult)actionResult.Result);

            // Assert values
            Assert.Equal(404, objectResult.StatusCode);
        }

        /// <summary>
        /// Tests GET Organization endpoint with a valid Type. Expected to all organizations of the associated Type. 
        /// </summary>
        [Fact]
        public async Task Get_ValidOrganizationType_ReturnsListOrganization()
        {
            // Arrange
            var organizationsController = new OrganizationController(context);

            // Act 
            var actionResult = await organizationsController.GetOrganizationsByQuery(null, "2");

            // Assert

            // Assert types before casting
            Assert.IsType<ActionResult<IEnumerable<Organization>>>(actionResult);
            var organizations = actionResult.Value as List<Organization>;

            // Assert values
            Assert.Equal(2, organizations.Count);
            Assert.Equal("2", organizations[0].Type);
            Assert.Equal("2", organizations[1].Type);
            Assert.Equal("Vanderlay", organizations[0].Name);
            Assert.Equal("Paper Company", organizations[1].Name);
        }
    }
}

