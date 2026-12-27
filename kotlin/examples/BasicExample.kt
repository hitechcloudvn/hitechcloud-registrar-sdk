// Example: credentials come from HITECHCLOUD_REGISTRAR_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-registrar-kotlin:0.2.0.
package vn.hitechcloud.kotlin.registrar.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.registrar.ApiException
import vn.hitechcloud.kotlin.registrar.Registrar

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Registrar()
        try {
            val result = client.system.health()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
