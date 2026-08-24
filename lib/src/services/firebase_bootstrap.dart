import 'package:firebase_core/firebase_core.dart';
import '../../firebase_options.dart';

class FirebaseBootstrap {
  static bool _ready = false;

  static Future<void> init() async {
    if (_ready) return;
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      _ready = true;
    } catch (_) {
      // If firebase_options is still placeholder or config missing,
      // app will continue using local storage.
      _ready = false;
    }
  }

  static bool get isReady => _ready;
}
