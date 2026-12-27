# HiTechCloud Registrar — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-registrar:0.1.0` (Java 17+).

```java
RegistrarClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_REGISTRAR_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
