import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/breakpoints.dart';
import '../widgets/login_form.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < Breakpoints.mobile;
            final isTablet = constraints.maxWidth < Breakpoints.tablet;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : 400,
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isMobile ? 16 : isTablet ? 24 : 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // App logo/branding
                      if (!isMobile) const SizedBox(height: 48),
                      
                      // Logo placeholder
                      Container(
                        height: 80,
                        width: 80,
                        margin: const EdgeInsets.only(bottom: 32),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.chat_bubble_rounded,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 40,
                        ),
                      ),

                      // Login form
                      const LoginForm(),

                      if (!isMobile) const SizedBox(height: 48),
                      
                      // Footer
                      const SizedBox(height: 32),
                      Text(
                        '© 2025 SmartConnect. All rights reserved.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}