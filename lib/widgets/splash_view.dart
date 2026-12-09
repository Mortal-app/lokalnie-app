import 'package:flutter/material.dart';

import '../app_info.dart';
import 'lokalnie_pin_mark.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: scheme.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LokalniePinMark(),
              const SizedBox(height: 24),
              Text(
                AppInfo.name,
                style: TextStyle(
                  color: scheme.onPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppInfo.tagline,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: scheme.onPrimary.withValues(alpha: 0.78),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
