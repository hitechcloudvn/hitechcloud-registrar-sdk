// Example: credentials come from HITECHCLOUD_REGISTRAR_KEY.
import { Registrar, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Registrar();
  const result = await client.system.health();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
