import 'package:flutter/material.dart';
import '../auth/auth_service.dart';

class LoginScreen extends StatelessWidget {
  final Color bgColor = const Color(0xFF344E41); // Dark green
  final Color accentColor = const Color(0xFF588157); // Button green
  final Color textColor = const Color(0xFFDAD7CD); // Off-white
  final Color cardColor = const Color(0xFF3A5A40); // Medium green

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud, size: 100, color: textColor),
              const SizedBox(height: 32),
              Text(
                'Welcome to Weather App',
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Sign in to continue',
                style: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.login),
                label: Text('Continue with Google'),
                onPressed: () async {
                  await AuthService.signInWithGoogle();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
