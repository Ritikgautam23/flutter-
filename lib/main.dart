import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'services/supabase_service.dart';
import 'screens/home_screen.dart';
import 'screens/student_login_screen.dart';
import 'screens/nsdc_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/student-login',
          builder: (context, state) => const StudentLoginScreen(),
        ),
        GoRoute(
          path: '/nsdc-login',
          builder: (context, state) => const NSDCLoginScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'SkillBridge',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      routerConfig: router,
    );
  }
}
