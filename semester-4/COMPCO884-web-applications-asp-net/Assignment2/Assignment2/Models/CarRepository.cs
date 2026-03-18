using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Assignment2.Models
{
    public class CarRepository : ICarRepository
    {
        static List<Car> Cars = new List<Car>()
        {
            new Car
            {
                Id = 1,
                Make = "Audi",
                Model = "S8",
                Color = "Black",
                Year = 1996,
                PurchaseDate = DateTime.Today.AddYears(-1),
                Kilometres = 555
            },
            new Car
            {
                Id = 2,
                Make = "Bugatti",
                Model = "Veyron",
                Color = "Orange",
                Year = 2010,
                PurchaseDate = DateTime.Today.AddYears(-3),
                Kilometres = 6423
            },
            new Car
            {
                Id = 3,
                Make = "Ferrari",
                Model = "X1",
                Color = "Purple",
                Year = 2009,
                PurchaseDate = DateTime.Today.AddYears(-2),
                Kilometres = 23256
            },
        };

        public void CreateCar(Car car)
        {
            var lastItem = Cars.LastOrDefault(); 
            if (lastItem != null)
            {
                int lastIndex = lastItem.Id;
                car.Id = lastIndex + 1;
                Cars.Add(car);
            }
        }

        public void DeleteCar(int id)
        {
            int index = Cars.FindIndex(c => c.Id == id);
            Cars.RemoveAt(index);
        }

        public void EditCar(Car car)
        {
            var index = Cars.FindIndex(c => c.Id == car.Id);
            Cars[index] = car;
        }

        public Car GetCar(int id)
        {
            return Cars.Find(c => c.Id == id);
        }

        public IEnumerable<Car> GetCars()
        {
            return Cars;
        }

        /// <summary>
        /// [Only for testing purposes] Reset to the original Car list 
        /// </summary>
        public void ReplaceSampleData()
        {
            Cars = new List<Car>()
                {
                    new Car
                    {
                        Id = 1,
                        Make = "Audi",
                        Model = "S8",
                        Color = "Black",
                        Year = 1996,
                        PurchaseDate = DateTime.Today.AddYears(-1),
                        Kilometres = 555
                    },
                    new Car
                    {
                        Id = 2,
                        Make = "Bugatti",
                        Model = "Veyron",
                        Color = "Orange",
                        Year = 2010,
                        PurchaseDate = DateTime.Today.AddYears(-3),
                        Kilometres = 6423
                    },
                    new Car
                    {
                        Id = 3,
                        Make = "Ferrari",
                        Model = "X1",
                        Color = "Purple",
                        Year = 2009,
                        PurchaseDate = DateTime.Today.AddYears(-2),
                        Kilometres = 23256
                    },
                };
        }
    }
}
