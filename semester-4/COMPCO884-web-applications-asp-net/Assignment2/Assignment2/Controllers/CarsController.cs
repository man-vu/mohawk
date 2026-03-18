using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Assignment2.Models;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using System.Diagnostics;
using Microsoft.VisualStudio.Web.CodeGenerators.Mvc.View;

namespace Assignment2.Controllers
{
    public class CarsController : Controller
    {
        ICarRepository repository;

        public CarsController(ICarRepository _repository)
        {

            repository = _repository;
        }

        // GET: CarsController
        public ActionResult Index()
        {
            var cars = repository.GetCars();
            return View(cars);
        }

        // GET: CarsController/Details/5
        public ActionResult Details(int id)
        {
            var car = repository.GetCar(id);

            if (car == null)
            {
                return View("Error", new ErrorViewModel
                {
                    RequestId = id.ToString(),
                    Description = $"Unable to find car with id={id}"
                });
            }
            else
            {
                return View(car);
            }
        }

        // GET: CarsController/Create
        public ActionResult Create()
        {
            return View();
        }

        // POST: CarsController/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Create(Car car)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    repository.CreateCar(car);
                    return RedirectToAction(nameof(Index));
                }
                else
                {
                    return View();
                }
            }
            catch
            {
                return View();
            }
        }

        // GET: CarsController/Edit/5
        public ActionResult Edit(int id)
        {
            var car = repository.GetCar(id);

            if (car == null)
            {
                return View("Error", new ErrorViewModel
                {
                    RequestId = id.ToString(),
                    Description = $"Unable to find car with id={id}"
                });
            }
            else
            {
                return View(car);
            }
        }

        // POST: CarsController/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Edit(int id, Car car)
        {
            try
            {
                if (ModelState.IsValid)
                {
                    var index = repository.GetCar(id);
                    repository.EditCar(car);
                    return RedirectToAction(nameof(Index));
                }
                else
                {
                    return View(car);
                }
            }
            catch
            {
                return View();
            }
        }

        // GET: CarsController/Delete/5
        public ActionResult Delete(int id)
        {
            var car = repository.GetCar(id);

            if (car == null)
            {
                return View("Error", new ErrorViewModel
                {
                    RequestId = id.ToString(),
                    Description = $"Unable to find car with id={id}"
                });
            }
            else
            {
                return View(car);
            }
        }

        // POST: CarsController/Delete/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Delete(int id, IFormCollection collection)
        {
            try
            {
                repository.DeleteCar(id);
                return RedirectToAction(nameof(Index));
            }
            catch
            {
                return View();
            }
        }
    }
}
