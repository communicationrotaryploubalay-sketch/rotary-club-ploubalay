import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA2IHc5avnmV46V9jHtPIyGUCsObAdQDGg",
            authDomain: "rotary-club-ploubalay-mmsavs.firebaseapp.com",
            projectId: "rotary-club-ploubalay-mmsavs",
            storageBucket: "rotary-club-ploubalay-mmsavs.firebasestorage.app",
            messagingSenderId: "600554065301",
            appId: "1:600554065301:web:28e161af9c272682b63a9c"));
  } else {
    await Firebase.initializeApp();
  }
}
