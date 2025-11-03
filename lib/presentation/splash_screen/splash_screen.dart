import 'dart:async';

import 'package:flutter/material.dart';
import 'package:silvercare/services/supabase_service.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Use a post-frame callback to ensure the build context is available
    // and to check the authentication status after the main initialization is likely complete.
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkAuthStatus());
  }

  Future<void> _checkAuthStatus() async {
    print('Checking authentication status...');
    // Add a small delay to ensure Supabase has initialized from main.dart
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      final isAuthenticated = SupabaseService.instance.isAuthenticated;
      print('User is authenticated: $isAuthenticated');

      if (isAuthenticated) {
        print('Navigating to Home Dashboard...');
        Navigator.pushReplacementNamed(context, AppRoutes.homeDashboard);
      } else {
        print('Navigating to Sign In screen...');
        Navigator.pushReplacementNamed(context, AppRoutes.signIn);
      }
    } else {
      print('Splash screen unmounted before auth check could complete.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4CAF50),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(26),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.health_and_safety,
                  color: Color(0xFF4CAF50),
                  size: 60,
                ),
              ),

              const SizedBox(height: 40),

              // App Name
              Text(
                'SilverCare+',
                style: GoogleFonts.inter(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 8),

              // Tagline
              Text(
                'Your Healthcare Companion',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.white.withAlpha(230),
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 80),

              // Loading Indicator
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              const SizedBox(height: 24),

              // Status Message
              Text(
                'Initializing SilverCare+...',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.white.withAlpha(204),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 100),

              // Footer
              Text(
                'Empowering seniors with smart healthcare technology',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.white.withAlpha(179),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
