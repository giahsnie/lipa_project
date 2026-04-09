import 'package:flutter/material.dart';
import '../../core/utils.dart';
import '../../main_layout.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers para makuha ang data (Optional pero recommended)
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5D9D7), // Beige background mula sa mockup
      appBar: AppBar(
        backgroundColor: const Color(0xFF800000), // Lipa Maroon
        title: const Text("Create Account", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Please fill in your legal details to access.",
                style: TextStyle(color: Color(0xFF802219), fontSize: 16),
              ),
              const SizedBox(height: 30),

              // --- MGA INPUT FIELDS ---

              _buildLabel("First Name"),
              TextFormField(
                controller: _firstNameController,
                decoration: _inputDecoration("Sam"),
                validator: (val) => LipaUtils.validateName(val),
              ),
              const SizedBox(height: 15),

              _buildLabel("Middle Name (Optional)"),
              TextFormField(
                decoration: _inputDecoration("Dela Cruz"),
              ),
              const SizedBox(height: 15),

              _buildLabel("Last Name"),
              TextFormField(
                decoration: _inputDecoration("Santos"),
                validator: (val) => LipaUtils.validateName(val),
              ),
              const SizedBox(height: 15),

              _buildLabel("Phone No."),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: _inputDecoration("+63 917 123 4567"),
              ),
              const SizedBox(height: 15),

              _buildLabel("Email ID"),
              TextFormField(
                controller: _emailController,
                decoration: _inputDecoration("@samexample.com"),
                validator: (val) => LipaUtils.validateEmail(val),
              ),
              const SizedBox(height: 15),

              _buildLabel("Password"),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: _inputDecoration("Enter your password"),
                validator: (val) => LipaUtils.validatePassword(val),
              ),
              const SizedBox(height: 15),

              _buildLabel("Confirm Password"),
              TextFormField(
                obscureText: true,
                decoration: _inputDecoration("Re-enter your password"),
                validator: (val) {
                  if (val != _passwordController.text) return "Passwords do not match";
                  return null;
                },
              ),

              const SizedBox(height: 35),

              // --- BUTTONS SECTION ---
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: Color(0xFFD4B9B6)),
                        backgroundColor: const Color(0xFFF9EAE8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Sign-in here", style: TextStyle(color: Color(0xFF802219))),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Navigation logic mula sa luma mong code
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const MainLayout()),
                                (route) => false,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: const Color(0xFF703831),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Continue", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Helper para sa Labels
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  // Helper para sa Input Styling
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF800000), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
    );
  }
}