import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alu_internship_connect_ltd/core/routing/routes.dart';
import '../../../../services/firebase_service.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    final auth = firebaseService.auth;
    final firestore = firebaseService.firestore;

    await Future.delayed(const Duration(milliseconds: 500));

    final user = auth.currentUser;

    if (user == null) {
      if (mounted) {
        context.go(AppRoutes.login);
      }
      return;
    }

    try {
      final doc = await firestore.collection('users').doc(user.uid).get();
      final data = doc.data();
      final role = data?['role'] as String?;
      final isVerified = data?['isVerified'] as bool? ?? false;

      if (mounted) {
        if (role == 'admin' && !isVerified) {
          context.go(AppRoutes.startupVerification);
        } else {
          context.go(AppRoutes.home);
        }
      }
    } catch (e) {
      if (mounted) {
        context.go(AppRoutes.home);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading your experience...'),
          ],
        ),
      ),
    );
  }
}
