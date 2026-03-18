using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using System.Xml;
using System.Xml.Serialization;
using COMP10068_Assignment3_Group10.Data;
using COMP10068_Assignment3_Group10.Models;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.HttpsPolicy;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Formatters;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Primitives;
using Newtonsoft.Json;

namespace COMP10068_Assignment3_Group10
{
    /// <summary>
    /// Startup class used during program startup
    /// </summary>
    public class Startup
    {
        /// <summary>
        /// Startup constructor that uses configuration parameters
        /// </summary>
        /// <param name="configuration"></param>
        public Startup(IConfiguration configuration)
        {
            // Utilize these configuration params
            Configuration = configuration;
        }

        public IConfiguration Configuration { get; } // Startup Configuration

        // This method gets called by the runtime. Use this method to add services to the container.
        public void ConfigureServices(IServiceCollection services)
        {
            // Needed to create DbContext interface as dependency injectable service for adding/saving to database within middleware invokation.
            services.AddScoped<IAppDbContext, AppDbContext>();

            // Add controllers and db context
            services.AddControllers();
            services.AddDbContext<AppDbContext>(options => options.UseSqlServer(Configuration.GetConnectionString("HealthData")));

            // Utilize swagger documentation
            services.AddSwaggerGen();

            // Disable the default behaviour where invalid model state is automatically thrown because we handled it ourselves
            services.Configure<ApiBehaviorOptions>(options => {
                options.SuppressModelStateInvalidFilter = true;
            });

            // Make it possible to send XML 
            services.AddMvcCore(options => options.OutputFormatters.Add(new XmlSerializerOutputFormatter()));
            services.AddMvc().AddXmlSerializerFormatters();
        }

        // This method gets called by the runtime. Use this method to configure the HTTP request pipeline.
        public void Configure(IApplicationBuilder app, IWebHostEnvironment env)
        {
            // Only use developer exception page if in development (project has been set to out of development)
            if (env.IsDevelopment())
                app.UseDeveloperExceptionPage();

            // Use Swagger
            app.UseSwagger();
            app.UseSwaggerUI(s => s.SwaggerEndpoint("/swagger/v1/swagger.json", "MedicationAPI Version 1"));

            app.UseHttpsRedirection();
            app.UseRouting();
            app.UseAuthorization();
            
            // Add our custom middleware which checks accept headers and errors
            app.UseMiddleware<ErrorMessageMiddleware>();    

            // Map endoints to controllers
            app.UseEndpoints(endpoints =>
            {
                endpoints.MapControllers();
            });
        }
    }
}
