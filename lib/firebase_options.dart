// INSTRUÇÕES DE CONFIGURAÇÃO DO FIREBASE
//
// PASSO 1: Instale o FlutterFire CLI:
//   dart pub global activate flutterfire_cli
//
// PASSO 2: Acesse https://console.firebase.google.com e crie um projeto chamado "tsiverse"
//
// PASSO 3: No terminal, na raiz do projeto, execute:
//   flutterfire configure --project=SEU_PROJECT_ID
//
// O comando acima vai SOBRESCREVER este arquivo com as configurações reais do seu projeto.
//
// OU, se preferir configurar manualmente, substitua os valores PLACEHOLDER abaixo
// com os dados do seu projeto Firebase (Console > Configurações do projeto).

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
        throw UnsupportedError(
          'DefaultFirebaseOptions não estão configuradas para esta plataforma.',
        );
    }
  }

  // ===== WEB =====

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDCKb8F1IrmLivAmDFMrR2FKEk3Yb6Ez68',
    appId: '1:893606662894:web:a9a33968da8afacfed19ff',
    messagingSenderId: '893606662894',
    projectId: 'tsiverse-7e2f1',
    authDomain: 'tsiverse-7e2f1.firebaseapp.com',
    storageBucket: 'tsiverse-7e2f1.firebasestorage.app',
  );

  // Encontre em: Console Firebase > Configurações do projeto > Seus apps > Web

  // ===== ANDROID =====
  // Encontre em: Console Firebase > Configurações do projeto > Seus apps > Android
  // (google-services.json)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'SUBSTITUA_PELO_SEU_ANDROID_API_KEY',
    appId: 'SUBSTITUA_PELO_SEU_ANDROID_APP_ID',
    messagingSenderId: 'SUBSTITUA_PELO_SEU_SENDER_ID',
    projectId: 'SUBSTITUA_PELO_SEU_PROJECT_ID',
    storageBucket: 'SUBSTITUA_PELO_SEU_PROJECT_ID.appspot.com',
  );

  // ===== iOS =====
  // Encontre em: Console Firebase > Configurações do projeto > Seus apps > iOS
  // (GoogleService-Info.plist)
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'SUBSTITUA_PELO_SEU_IOS_API_KEY',
    appId: 'SUBSTITUA_PELO_SEU_IOS_APP_ID',
    messagingSenderId: 'SUBSTITUA_PELO_SEU_SENDER_ID',
    projectId: 'SUBSTITUA_PELO_SEU_PROJECT_ID',
    storageBucket: 'SUBSTITUA_PELO_SEU_PROJECT_ID.appspot.com',
    iosClientId: 'SUBSTITUA_PELO_SEU_IOS_CLIENT_ID',
    iosBundleId: 'com.tsiverse.app',
  );
}