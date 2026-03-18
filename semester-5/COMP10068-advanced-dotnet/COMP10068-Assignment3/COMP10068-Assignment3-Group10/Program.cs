using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Threading.Tasks;
using COMP10068_Assignment3_Group10.Data;
using Microsoft.AspNetCore;
using Microsoft.AspNetCore.Hosting;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;

namespace COMP10068_Assignment3_Group10
{
    /// <summary>
    /// Program class used with main to start API
    /// </summary>
    public class Program
    {
        /// <summary>
        /// Main method used to build Web Host
        /// </summary>
        /// <param name="args">Run params</param>
        public static void Main(string[] args)
        {
            // Build using Kestrel
            CreateWebHostBuilder(args).Build().Run();
        }

        /// <summary>
        /// Creates a webhost builder utilizing Kestrel web server
        /// </summary>
        /// <param name="args"></param>
        /// <returns>The Kestrel Web Host Builder</returns>
        public static IWebHostBuilder CreateWebHostBuilder(string[] args) =>
            WebHost.CreateDefaultBuilder(args)
            .UseStartup<Startup>()
            .ConfigureKestrel((context, options) =>
            {
                options.Listen(IPAddress.Loopback, 5000);
            });

    }


}
