import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'screens/shell/app_shell.dart';

/// Top-level theme mode state notifier (Light, Dark, System Default)
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier<ThemeMode>(ThemeMode.system);

/// MandiMitra — Application entry point
///
/// Handles Firebase initialization gracefully and manages global theme switching.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Firebase with safety fallback for local Web development.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization info: $e');
  }

  runApp(const MandiMitraApp());
}

class MandiMitraApp extends StatelessWidget {
  const MandiMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, child) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          home: AppShell(themeModeNotifier: themeModeNotifier),
        );
      },
    );
  }
}
