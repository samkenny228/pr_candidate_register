import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:default_theme/utils/theme/theme.dart';
import 'features/authentication/screens/register_candidate.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      home: RegisterCandidate(),
    );
  }
}

