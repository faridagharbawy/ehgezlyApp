import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web not configured');
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      // case TargetPlatform.iOS:
      //   return ios;
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDsTtVSnD_aCKqL0MpCTjm-IoKG397E1vg',
    appId: '1:15660809984:android:0291851e5edbc3e5533de5',
    messagingSenderId: '15660809984',
    projectId: 'ehgezly-app',
    storageBucket: 'ehgezly-app.appspot.com',
  );

  // static const FirebaseOptions ios = FirebaseOptions(
  //   apiKey: 'YOUR_IOS_API_KEY',
  //   appId: 'YOUR_IOS_APP_ID',
  //   messagingSenderId: '15660809984',
  //   projectId: 'ehgezly-app',
  //   storageBucket: 'ehgezly-app.appspot.com',
  //   iosBundleId: 'com.example.ehgezly',
  // );
}