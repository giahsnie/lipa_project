import 'package:flutter/material.dart';
import '../../core/utils.dart';
import '../../widgets/custom_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()), validator: LipaUtils.validateName),
              const SizedBox(height: 15),
              TextFormField(decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()), validator: LipaUtils.validateEmail),
              const SizedBox(height: 15),
              TextFormField(obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()), validator: LipaUtils.validatePassword),
              const SizedBox(height: 25),
              LipaButton(text: "REGISTER", onPressed: () {
                if (formKey.currentState!.validate()) Navigator.pop(context);
              }),
            ],
          ),
        ),
      ),
    );
  }
}