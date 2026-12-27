// Example: credentials come from HITECHCLOUD_REGISTRAR_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_registrar/hitechcloud_registrar.dart';

Future<void> main() async {
  final client = Registrar();
  try {
    final result = await client.system.health();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
