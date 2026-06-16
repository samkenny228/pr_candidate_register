import 'package:flutter/material.dart';
import 'package:default_theme/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensures binding for async
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // Uses generated config
  );
  runApp(const App());
}
