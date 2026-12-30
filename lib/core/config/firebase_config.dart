import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

import '../../firebase/firebase_options_dev.dart' as dev;
import '../../firebase/firebase_options_staging.dart' as staging;
import '../../firebase/firebase_options_prod.dart' as prod;

class FirebaseConfig {
  static FirebaseOptions get options {
    switch (appFlavor) {
      case 'dev':
        return dev.DefaultFirebaseOptions.currentPlatform;

      case 'staging':
        return staging.DefaultFirebaseOptions.currentPlatform;

      case 'prod':
        return prod.DefaultFirebaseOptions.currentPlatform;

      default:
        throw StateError('Invalid application flavor: $appFlavor');
    }
  }
}


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: FirebaseConfig.options,
  );

  runApp(const MyApp());
}
