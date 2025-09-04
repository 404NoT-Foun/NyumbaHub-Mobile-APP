import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Controllers to get the text from the input fields
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();

  // Method to handle the user sign up
  Future<void> _signUp() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    if (_passwordController.text.trim() != _confirmPasswordController.text.trim()) {
      Navigator.pop(context); 
      _showErrorDialog("Passwords do not match.");
      return;
    }

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      Navigator.pop(context); 
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      _showErrorDialog(e.message ?? "An unknown error occurred.");
    }
  }

  // Helper method to show an error dialog
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Up Failed"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Account",
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Start managing your properties today!",
                style: GoogleFonts.nunito(color: Colors.grey[700], fontSize: 16),
              ),
              const SizedBox(height: 40),

              // Input Fields
              _buildTextField(controller: _nameController, label: "Full Name", icon: Icons.person_outline),
              const SizedBox(height: 20),
              _buildTextField(controller: _emailController, label: "Email", icon: Icons.email_outlined),
              const SizedBox(height: 20),
              _buildTextField(controller: _passwordController, label: "Password", icon: Icons.lock_outline, obscureText: true),
              const SizedBox(height: 20),
              _buildTextField(controller: _confirmPasswordController, label: "Confirm Password", icon: Icons.lock_outline, obscureText: true),
              const SizedBox(height: 40),

              // Sign Up Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _signUp,
                  child: Text("SIGN UP", style: GoogleFonts.nunito(fontWeight: FontWeight.bold, fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
              
              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[300])),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text("OR", style: GoogleFonts.nunito(color: Colors.grey)),
                  ),
                  Expanded(child: Divider(color: Colors.grey[300])),
                ],
              ),
              const SizedBox(height: 20),

              // Social Sign-Up Buttons
              _buildSocialLoginButton(
                onPressed: () {
                  // TODO: Implement Google Sign-Up Logic
                },
                label: "Sign up with Google",
                assetName: 'assets/google_logo.png'
              ),
              const SizedBox(height: 15),
              _buildSocialLoginButton(
                onPressed: () {
                  // TODO: Implement Apple Sign-Up Logic
                },
                label: "Sign up with Apple",
                assetName: 'assets/apple_logo.png',
                isApple: true,
              ),
              const SizedBox(height: 30),

              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?", style: GoogleFonts.nunito()),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Login", style: GoogleFonts.nunito(fontWeight: FontWeight.bold, color: Colors.blue)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Helper for TextFields
  Widget _buildTextField({required TextEditingController controller, required String label, required IconData icon, bool obscureText = false}) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.nunito(color: Colors.grey[600]),
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.blue, width: 2)),
      ),
    );
  }
  
  // Helper for Social Login buttons
  Widget _buildSocialLoginButton({required VoidCallback onPressed, required String label, required String assetName, bool isApple = false}) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: Colors.grey.shade300),
        padding: const EdgeInsets.symmetric(vertical: 14),
        backgroundColor: isApple ? Colors.black : Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(assetName, height: 22, width: 22),
          const SizedBox(width: 10),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isApple ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}