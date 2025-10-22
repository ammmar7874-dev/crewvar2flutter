import 'package:crewavarapp/cotrollers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'login_screen.dart';

class DashboardWebView extends StatefulWidget {
  final User user; // receive logged in user

  const DashboardWebView({required this.user, Key? key}) : super(key: key);

  @override
  State<DashboardWebView> createState() => _DashboardWebViewState();
}

class _DashboardWebViewState extends State<DashboardWebView> {
  late WebViewController _controller;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();

    // user uid se link create kar rahe hain
    final dashboardUrl = Uri.parse(
      "https://crewvar.com/dashboard?uid=${widget.user.uid}",
    );

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(dashboardUrl);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crewvar Dashboard"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await _authService.signOut();
              Get.offAll(() => LoginScreen());
            },
          ),
        ],
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
