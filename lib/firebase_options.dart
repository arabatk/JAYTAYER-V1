import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('JAYTAYER Firebase web configuration is not set.');
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Firebase is not configured for this platform yet.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCkiWNV_PdYcAtFvarq_HZK-KVJyJGJAs4',
    appId: '1:367478867670:android:15a2420e15a49e0f952b77',
    messagingSenderId: '367478867670',
    projectId: 'jaytayer-v1',
    storageBucket: 'jaytayer-v1.firebasestorage.app',
  );
}
