import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static bool get isConfigured {
    final opts = currentPlatform;
    return opts.apiKey != 'VOTRE_API_KEY' &&
        opts.projectId != 'VOTRE_PROJECT_ID' &&
        opts.appId != 'VOTRE_APP_ID';
  }

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.windows:
        return web;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA0jNemapqm9oK69ZrtMgdYB-rVHTC1crE',
    appId: '1:787482466904:web:4b1da8e90520a884bdc82d',
    messagingSenderId: '787482466904',
    projectId: 'cinetrack-1a299',
    authDomain: 'cinetrack-1a299.firebaseapp.com',
    storageBucket: 'cinetrack-1a299.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBzJwatDz-SqgChWA0655-r4MjQ6wwI9q0',
    appId: '1:787482466904:android:7fa282c765ce1141bdc82d',
    messagingSenderId: '787482466904',
    projectId: 'cinetrack-1a299',
    storageBucket: 'cinetrack-1a299.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'VOTRE_API_KEY',
    appId: 'VOTRE_APP_ID',
    messagingSenderId: 'VOTRE_MESSAGING_SENDER_ID',
    projectId: 'VOTRE_PROJECT_ID',
    storageBucket: 'VOTRE_PROJECT_ID.firebasestorage.app',
    iosBundleId: 'com.cinetrack.mobile',
  );
}
