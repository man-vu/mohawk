using Microsoft.AspNetCore.Mvc.Rendering;
using Northwind.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Northwind.ViewModels
{
    public class ProductsIndexViewModel
    {
        public ProductsIndexViewModel()
        {
            categoryId = 1;
        }

        public int categoryId { get; set; }
        public SelectList categories { get; set; }

        public List<Product> products { get; set; }
    }
}
