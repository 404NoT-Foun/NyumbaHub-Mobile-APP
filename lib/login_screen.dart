import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nyumba_hub/signup_screen.dart'; // Import the sign up screen

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                "Welcome Back!",
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Log in to continue managing your properties.",
                style: GoogleFonts.nunito(color: Colors.grey[700], fontSize: 16),
              ),
              const SizedBox(height: 40),

              // Email and Password Fields
              _buildTextField(label: "Email", icon: Icons.email_outlined),
              const SizedBox(height: 20),
              _buildTextField(label: "Password", icon: Icons.lock_outline, obscureText: true),
              const SizedBox(height: 40),

              // Login Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Implement Email/Password Login Logic
                    print("Login button pressed!");
                  },
                  child: Text("LOGIN", style: GoogleFonts.nunito(fontWeight: FontWeight.bold, fontSize: 18)),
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

              // Social Login Buttons
              _buildSocialLoginButton(
                onPressed: () {
                  // TODO: Implement Google Sign-In Logic
                  print("Google Sign-In pressed");
                },
                label: "Sign in with Google",
                assetName: 'assets/google_logo.png'
              ),
              const SizedBox(height: 15),
              _buildSocialLoginButton(
                onPressed: () {
                  // TODO: Implement Apple Sign-In Logic
                  print("Apple Sign-In pressed");
                },
                label: "Sign in with Apple",
                assetName: 'assets/apple_logo.png',
                isApple: true,
              ),
              const SizedBox(height: 30),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?", style: GoogleFonts.nunito()),
                  TextButton(
                    onPressed: () {
                      // Navigate to the Sign Up Screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpScreen()),
                      );
                    },
                    child: Text("Sign Up", style: GoogleFonts.nunito(fontWeight: FontWeight.bold, color: Colors.blue)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Helper for Email/Password text fields
  Widget _buildTextField({required String label, required IconData icon, bool obscureText = false}) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.nunito(color: Colors.grey[600]),
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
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