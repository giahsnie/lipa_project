import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'features/auth/sign_in_screen.dart';
import 'package:LIPA/features/permits/presentation/pages/permit_portal.dart';

void main() {
  runApp(const LipaApp());
}

class LipaApp extends StatelessWidget {
  const LipaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lipa City Connect',
      theme: LipaTheme.lightTheme,
      home: const SignInScreen(), // Simula sa Login

        routes: {
          '/permits': (context) => const PermitPortal(),
        },
    );
  }
}