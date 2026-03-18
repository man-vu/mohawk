using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Assignment2.Models
{
    public interface ICarRepository
    {
        IEnumerable<Car> GetCars();
        Car GetCar(int id);
        void CreateCar(Car Car);
        void EditCar(Car Car);
        void DeleteCar(int id);
    }
}
