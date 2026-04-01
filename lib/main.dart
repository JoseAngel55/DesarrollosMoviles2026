import 'package:dman2026/firebase_options.dart';
import 'package:dman2026/listeners/value_listener.dart';
import 'package:dman2026/screens/dashboard_screen.dart';
import 'package:dman2026/screens/list_cast_screen.dart';
import 'package:dman2026/screens/login_screen.dart';
import 'package:dman2026/screens/profesores_screen.dart';
import 'package:dman2026/screens/register_screen.dart';
import 'package:dman2026/utils/theme_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';


 Future<void> main() async{ 
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
  }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ValueListener.isDarkMode,
      builder: (context, value, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginScreen(),
          routes: {
            "/login" : (context) => LoginScreen() ,
            "/dash" : (context) => DashboardScreen() ,
            "/cast" : (context) => ListCastScreen(),
            "/register": (context) => const RegisterScreen(),
            "/profesores": (context) => const ProfesoresScreen(),
          },
          theme: value ? AppTheme.WarmTheme() : ThemeData.light(),
        );
      }
    );
  }
}