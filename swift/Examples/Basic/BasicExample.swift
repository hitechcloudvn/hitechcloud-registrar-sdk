// Example: credentials come from HITECHCLOUD_REGISTRAR_KEY.
// Run: swift run HiTechCloudRegistrarExample
import Foundation
import HiTechCloudRegistrar

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Registrar()
            let result = try await client.system.health()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
