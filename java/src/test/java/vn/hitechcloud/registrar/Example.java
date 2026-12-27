// Example (not a test): credentials come from HITECHCLOUD_REGISTRAR_KEY.
package vn.hitechcloud.registrar;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        RegistrarClient client = RegistrarClient.fromEnvironment();
        try {
            System.out.println(client.system().health());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
