# HiTechCloud Registrar — .NET SDK

NuGet package: `HiTechCloud.Registrar` (.NET 8).

```csharp
using HiTechCloud.Registrar;

var client = new RegistrarClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_REGISTRAR_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Registrar.Tests`. See the repository [README](../README.md) for the full guide.
