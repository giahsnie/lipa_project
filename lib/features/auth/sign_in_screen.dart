import 'package:flutter/material.dart';
import '../../core/utils.dart';
import '../../widgets/custom_button.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_city, size: 80, color: Color(0xFF800000)),
              const Text("Lipa City Connect", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                validator: LipaUtils.validateEmail,
              ),
              const SizedBox(height: 15),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                validator: LipaUtils.validatePassword,
              ),
              const SizedBox(height: 25),
              LipaButton(text: "SIGN IN", onPressed: () {
                if (_formKey.currentState!.validate()) LipaUtils.showSnackBar(context, "Logged In!");
              }),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SignUpScreen())),
                child: const Text("No account? Sign Up", style: TextStyle(color: Color(0xFF800000))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}