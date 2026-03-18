
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Northwind.Models;
using Northwind.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text.Json;
using System.Threading.Tasks;

namespace Northwind.Controllers
{
    public class ProductsController : Controller
    {
        private string baseURL = "http://localhost:58471/api/";

        // GET: ProductsController1
        public async Task<IActionResult> Index(DropDownListViewModel viewModel)
        {
            var categoriesList = await GetCategoriesAsync();
            var productsList = await GetProductsByCategoryId(viewModel.categoryId);

            viewModel.categories = new SelectList(categoriesList, "categoryId", "categoryName");
            viewModel.products = productsList;

            return base.View(viewModel);
        }

        // GET: ProductsController1/Details/5
        public async Task<ActionResult> Details(int id)
        {
            Product product = await GetProductAsync(id);

            if (product != null)
            {
                return View(product);
            } else
            {
                return RedirectToAction("Error", new { productId = id });
            }
            
        }

        private async Task<List<Product>> GetProductsByCategoryId(int categoryId)
        {
            var productsList = new List<Product>();

            using (var client = new HttpClient())
            {
                client.BaseAddress = new Uri(baseURL);
                var response = await client.GetAsync($"products/ByCategory/{categoryId}");

                if (response.IsSuccessStatusCode)
                {
                    var json = await response.Content.ReadAsStringAsync();
                    productsList = JsonSerializer.Deserialize<List<Product>>(json);
                }
            }

            return productsList;
        }

        private async Task<Product> GetProductAsync(int id)
        {
            var product = new Product();

            using (var client = new HttpClient())
            {
                client.BaseAddress = new Uri(baseURL);
                var response = await client.GetAsync($"Products/{id}");

                if (response.IsSuccessStatusCode)
                {
                    var json = await response.Content.ReadAsStringAsync();
                    product = JsonSerializer.Deserialize<Product>(json);
                } else
                {
                    product = null;
                }
            }

            return product;
        }

        private async Task<List<Category>> GetCategoriesAsync()
        {
            var categories = new List<Category>();

            using (var client = new HttpClient())
            {
                client.BaseAddress = new Uri(baseURL);
                var response = await client.GetAsync($"Categories");

                if (response.IsSuccessStatusCode)
                {
                    var json = await response.Content.ReadAsStringAsync();
                    categories = JsonSerializer.Deserialize<List<Category>>(json);
                }
            }

            return categories;
        }

        
        public IActionResult Error(int productId)
        {
            return View(new ErrorViewModel { RequestId = $"Product id {productId} not found.", });
        }
    }
}
