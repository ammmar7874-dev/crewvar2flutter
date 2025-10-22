import 'package:crewavarapp/cotrollers/auth_controller.dart';
import 'package:crewavarapp/view/dashboard_webview_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  final AuthService _authService = AuthService();

  Future<void> _handleGoogleLogin(BuildContext context) async {
    final user = await _authService.signInWithGoogle();
    if (user != null) {
      // Sign-in success → go to dashboard of that user
      Get.off(() => DashboardWebView(user: user));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Google Sign-In failed, try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 80, color: Colors.deepPurple),
            SizedBox(height: 20),
            Text(
              'Welcome to Crewvar App',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(Icons.login, color: Colors.white),
              label: Text(
                'Sign in with Google',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () => _handleGoogleLogin(context),
            ),
          ],
        ),
      ),
    );
  }
}
