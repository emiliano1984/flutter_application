import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen_v2.dart';
import 'screens/form_result_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'utils/preferences_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesUtils.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: const Color(0xFF1976D2), // Azul suave
      onPrimary: Colors.white,
      secondary: const Color(0xFF43A047), // Verde menta
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      background: const Color(0xFFF5F7FA), // Gris claro
      onBackground: const Color(0xFF222B45), // Gris oscuro para texto
      surface: Colors.white,
      onSurface: const Color(0xFF222B45),
    );
    return MaterialApp(
      title: 'Mi Aplicación',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0), // Azul oscuro
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF43A047), // Verde menta
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            elevation: 2,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF43A047), // Verde menta
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF1976D2),
          unselectedItemColor: Colors.grey,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF222B45)),
          bodyMedium: TextStyle(color: Color(0xFF222B45)),
          bodySmall: TextStyle(color: Color(0xFF222B45)),
        ),
      ),
      initialRoute: PreferencesUtils.isUserLoggedIn() ? '/home' : '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreenV2(),
        '/formResult': (context) => const FormResultScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Ruta no encontrada')),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 64),
                SizedBox(height: 16),
                Text('La pantalla solicitada no existe.', style: TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



