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
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDQB9ULn1I2GboC-DvQZdT9Hb301ELlst8',
    appId: '1:906310944239:web:604fbafe2259f71221621a',
    messagingSenderId: '906310944239',
    projectId: 'alu-youth-connect-internship',
    authDomain: 'alu-youth-connect-internship.firebaseapp.com',
    storageBucket: 'alu-youth-connect-internship.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBPnWtvpq20EDuMGfwBiOmAIy8Gda6DKdo',
    appId: '1:906310944239:android:9eb11676c75a5b1b21621a',
    messagingSenderId: '906310944239',
    projectId: 'alu-youth-connect-internship',
    storageBucket: 'alu-youth-connect-internship.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCwtywc13NfZuBoDojOGhw3ZF6uUH-zBlw',
    appId: '1:906310944239:ios:91e5294952d52c1321621a',
    messagingSenderId: '906310944239',
    projectId: 'alu-youth-connect-internship',
    storageBucket: 'alu-youth-connect-internship.firebasestorage.app',
    iosBundleId: 'com.example.aluInternshipConnectLtd',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCwtywc13NfZuBoDojOGhw3ZF6uUH-zBlw',
    appId: '1:906310944239:ios:91e5294952d52c1321621a',
    messagingSenderId: '906310944239',
    projectId: 'alu-youth-connect-internship',
    storageBucket: 'alu-youth-connect-internship.firebasestorage.app',
    iosBundleId: 'com.example.aluInternshipConnectLtd',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDQB9ULn1I2GboC-DvQZdT9Hb301ELlst8',
    appId: '1:906310944239:web:85a52972130aade321621a',
    messagingSenderId: '906310944239',
    projectId: 'alu-youth-connect-internship',
    authDomain: 'alu-youth-connect-internship.firebaseapp.com',
    storageBucket: 'alu-youth-connect-internship.firebasestorage.app',
  );
}
