import 'package:flutter/material.dart';
import 'main_layout.dart';
import 'core/constants.dart';

void main() {
  // Sinisiguro na ang Flutter bindings ay initialized
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LipaCityApp());
}

class LipaCityApp extends StatelessWidget {
  const LipaCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lipa City Connect',
      debugShowCheckedModeBanner: false, // Tinatanggal ang "Debug" ribbon sa taas
      theme: ThemeData(
        // Ginagamit ang Maroon theme para sa Lipa City branding
        primaryColor: AppConstants.lipaMaroon,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppConstants.lipaMaroon,
          primary: AppConstants.lipaMaroon,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppConstants.lipaMaroon,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      // Dito natin tinatawag ang MainLayout na ginawa natin
      home: const MainLayout(),
    );
  }
}