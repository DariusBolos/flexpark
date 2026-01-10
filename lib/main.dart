import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'screens/auth/login_screen.dart';
import 'screens/car_rental_map_screen.dart';
import 'screens/terms_screen.dart';
import 'utils/responsive.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthService()..init(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlexPark',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        final scale = ResponsiveScale(size: mediaQuery.size);
        final textScaler = TextScaler.linear(scale.font(1));
        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: textScaler),
          child: child ?? const SizedBox.shrink(),
        );
      },
      theme: ThemeData.dark().copyWith(
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF5B9BD5),
          secondary: Color(0xFF4472C4),
          surface: Color(0xFF1E1E1E),
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          elevation: 0,
        ),
        cardTheme: const CardThemeData(color: Color(0xFF1E1E1E), elevation: 2),
      ),
      routes: {
        '/': (_) => const _AuthGate(),
        '/login': (_) => const LoginScreen(),
        '/terms': (_) => const TermsScreen(),
        '/map': (_) => const CarRentalMapScreen(),
      },
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>();
    if (!auth.isLoggedIn) {
      return const LoginScreen();
    }
    // Always show terms as a reminder on launch
    return const TermsScreen();
  }
}
