import 'package:flutter/material.dart';

class StartupVerificationScreen extends StatelessWidget {
  const StartupVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Startup Verification Screen',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
