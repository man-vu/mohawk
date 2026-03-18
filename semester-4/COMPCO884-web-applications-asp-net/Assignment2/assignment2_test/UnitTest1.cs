using Assignment2.Controllers;
using Assignment2.Models;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using Xunit;

namespace assignment2_test
{
    [TestCaseOrderer("assignment2_test.AlphabeticalOrderer", "assignment2_test")]
    public class UnitTest1
    {
        [Fact]
        public void A_Index_NoInput_ReturnsCars()
        {
            // Arrange 
            ICarRepository repository = new CarRepository();
            var carsController = new CarsController(repository);

            // Act
            var actionResult = carsController.Index();

            // Assert
            Assert.IsType<ViewResult>(actionResult);
            var viewResult = actionResult as ViewResult;
            Assert.IsType<List<Car>>(viewResult.Model);

            var cars = viewResult.Model as List<Car>;

            // Check the number of cars and test all properties 
            Assert.Equal(3, cars.Count);
            Assert.Equal(1, cars[0].Id);
            Assert.Equal("Black", cars[0].Color);
            Assert.Equal(555, cars[0].Kilometres);
            Assert.Equal("Audi", cars[0].Make);
            Assert.Equal("S8", cars[0].Model);
            Assert.Equal(1996, cars[0].Year);
            Assert.Equal(DateTime.Today.AddYears(-1), cars[0].PurchaseDate);
        }

        [Fact]
        public void B_Details_CarId_ReturnsCar()
        {
            // Arrange 
            ICarRepository repository = new CarRepository();
            var carsController = new CarsController(repository);

            // Act
            var actionResult = carsController.Details(1);

            // Assert
            Assert.IsType<ViewResult>(actionResult);
            var viewResult = actionResult as ViewResult;
            Assert.IsType<Car>(viewResult.Model);

            var car = viewResult.Model as Car;

            // Check the number of cars and test all properties 
            Assert.Equal(1, car.Id);
            Assert.Equal("Black", car.Color);
            Assert.Equal(555, car.Kilometres);
            Assert.Equal("Audi", car.Make);
            Assert.Equal("S8", car.Model);
            Assert.Equal(1996, car.Year);
            Assert.Equal(DateTime.Today.AddYears(-1), car.PurchaseDate);
        }

        [Fact]
        public void C_Create_Car_RedirectsToIndex()
        {
            // Arrange 
            ICarRepository repository = new CarRepository();
            var carsController = new CarsController(repository);

            var newCar = new Car
            {
                Make = "Lexus",
                Model = "A8",
                Color = "Purple",
                Year = 2010,
                PurchaseDate = DateTime.Today.AddYears(-4),
                Kilometres = 2350

            };

            // Act
            var actionResult1 = carsController.Create(newCar);

            // Assert
            Assert.IsType<RedirectToActionResult>(actionResult1);
            var redirectToActionResult = actionResult1 as RedirectToActionResult;
            Assert.Equal("Index", redirectToActionResult.ActionName);

            var actionResult2 = carsController.Index();
            var viewResult = actionResult2 as ViewResult;
            var cars = viewResult.Model as List<Car>;
            Assert.Equal(4, cars.Count);
        }

        [Fact]
        public void D_Edit_Car_RedirectsToIndex()
        {
            // Arrange 
            ICarRepository repository = new CarRepository();
            var carsController = new CarsController(repository);

            var updatedCar = new Car
            {
                Id = 1,
                Make = "Audi",
                Model = "S8",
                Color = "Blue",
                Year = 2007,
                PurchaseDate = DateTime.Today.AddYears(-1),
                Kilometres = 5000
            };

            // Act
            var actionResult1 = carsController.Edit(updatedCar.Id, updatedCar);

            // Assert
            Assert.IsType<RedirectToActionResult>(actionResult1);
            var redirectToActionResult = actionResult1 as RedirectToActionResult;
            Assert.Equal("Index", redirectToActionResult.ActionName);

            var actionResult2 = carsController.Details(updatedCar.Id);
            var viewResult = actionResult2 as ViewResult;
            var car = viewResult.Model as Car;

            Assert.Equal("Blue", car.Color);
            Assert.Equal(5000, car.Kilometres);
            Assert.Equal("Audi", car.Make);
            Assert.Equal("S8", car.Model);
            Assert.Equal(2007, car.Year);
            Assert.Equal(DateTime.Today.AddYears(-1), car.PurchaseDate);
        }

        [Fact]
        public void E_Delete_Car_RedirectsToIndex()
        {
            // Arrange 
            ICarRepository repository = new CarRepository();
            var carsController = new CarsController(repository);

            int carIdToDelete = 1;

            // Act
            var actionResult1 = carsController.Delete(carIdToDelete, null);

            // Assert
            Assert.IsType<RedirectToActionResult>(actionResult1);
            var redirectToActionResult = actionResult1 as RedirectToActionResult;
            Assert.Equal("Index", redirectToActionResult.ActionName);

            var actionResult2 = carsController.Index();
            var viewResult = actionResult2 as ViewResult;
            var cars = viewResult.Model as List<Car>;
            Assert.Equal(3, cars.Count);
        }
    }
}
