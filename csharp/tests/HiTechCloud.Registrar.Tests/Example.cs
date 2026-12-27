// Example (not a test): credentials come from HITECHCLOUD_REGISTRAR_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Registrar;

namespace HiTechCloud.Registrar.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new RegistrarClient();
            try
            {
                Console.WriteLine(await client.System.HealthAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
