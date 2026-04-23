// Firebase configuration for project `copa-app-9057a`.
//
// Values are copied from the original Ionic project (public Web client keys —
// safe to commit; access is enforced by Firebase Security Rules).
//
// For Android/iOS native builds you should regenerate this file by running:
//
//   flutterfire configure --project=copa-app-9057a
//
// which will also emit the required `google-services.json` /
// `GoogleService-Info.plist`.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCVQjL7W-pp3xSXeXhcQEjF14zzEM11GO0',
    appId: '1:1091130500367:web:copa-app-web',
    messagingSenderId: '1091130500367',
    projectId: 'copa-app-9057a',
    authDomain: 'copa-app-9057a.firebaseapp.com',
    databaseURL: 'https://copa-app-9057a.firebaseio.com',
    storageBucket: 'copa-app-9057a.appspot.com',
  );

  // Placeholder values — run `flutterfire configure` to regenerate with real
  // platform-specific appIds before producing Android/iOS builds.
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCVQjL7W-pp3xSXeXhcQEjF14zzEM11GO0',
    appId: '1:1091130500367:android:copa-app-android',
    messagingSenderId: '1091130500367',
    projectId: 'copa-app-9057a',
    databaseURL: 'https://copa-app-9057a.firebaseio.com',
    storageBucket: 'copa-app-9057a.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCVQjL7W-pp3xSXeXhcQEjF14zzEM11GO0',
    appId: '1:1091130500367:ios:copa-app-ios',
    messagingSenderId: '1091130500367',
    projectId: 'copa-app-9057a',
    databaseURL: 'https://copa-app-9057a.firebaseio.com',
    storageBucket: 'copa-app-9057a.appspot.com',
    iosBundleId: 'br.com.copa',
  );
}
