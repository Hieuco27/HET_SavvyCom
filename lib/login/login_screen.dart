import 'dart:io';
import 'package:flutter/material.dart';
import 'package:het_app/core/app_theme.dart';
import 'package:het_app/login/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = LoginController();

    return Scaffold(
      body: Stack(
        children: <Widget>[
          _Background(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 72),
                  const _LogoArea(),
                  const SizedBox(height: 56),
                  Text('Login', style: Theme.of(context).textTheme.titleLarge),
                  // if (!Platform.isAndroid) _SocialButton.apple(onPressed: controller.signInWithApple),
                  // if (!Platform.isAndroid) const SizedBox(height: 16),
                  const SizedBox(height: 32),
                  // _SocialButton.apple(onPressed: controller.signInWithApple),
                  // const SizedBox(height: 16),
                  // _SocialButton.google(onPressed: controller.signInWithGoogle),
                  if (!Platform.isAndroid)
                    _SocialButton.apple(onPressed: controller.signInWithApple),
                  if (!Platform.isAndroid) const SizedBox(height: 16),

                  _SocialButton.google(onPressed: controller.signInWithGoogle),
                  const SizedBox(height: 50),
                  _GetStartedButton(onPressed: controller.goToHome),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Background extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      color: AppColors.background,
      child: Stack(
        children: <Widget>[
          // Triangle at top left
          Positioned(
            top: 0,
            left: 0,
            child: CustomPaint(
              size: Size(size.width * 0.5, size.height * 0.3),
              painter: _TrianglePainter(
                color: const Color.fromARGB(255, 22, 22, 36),
                isTopLeft: true,
              ),
            ),
          ),
          // Triangle at bottom right
          Positioned(
            bottom: 0,
            right: 0,
            child: CustomPaint(
              size: Size(size.width * 0.5, size.height * 0.3),
              painter: _TrianglePainter(
                color: const Color.fromARGB(255, 22, 22, 36),
                isTopLeft: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  final bool isTopLeft;

  _TrianglePainter({required this.color, required this.isTopLeft});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    if (isTopLeft) {
      // Triangle from top-left corner
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(0, size.height);
      path.close();
    } else {
      // Triangle from bottom-right corner
      path.moveTo(size.width, size.height);
      path.lineTo(size.width, 0);
      path.lineTo(0, size.height);
      path.close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LogoArea extends StatelessWidget {
  const _LogoArea();

  @override
  Widget build(BuildContext context) {
    return Center(
      // Logo image from assets. Replace path if your logo is in a different location.
      child: Image.asset('assets/image/Logo.png', height: 140),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton.apple({required this.onPressed})
    : label = 'Continue with Apple',
      assetPath = 'assets/image/apple.png',
      borderColor = const Color.fromARGB(255, 122, 122, 122),
      iconColor = Colors.white;

  const _SocialButton.google({required this.onPressed})
    : label = 'Continue with Google',
      assetPath = 'assets/image/google.png',
      borderColor = const Color.fromARGB(255, 122, 122, 122),
      iconColor = null;

  final String label;
  final String assetPath;
  final Color borderColor;
  final Color? iconColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: borderColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(assetPath, height: 20, color: iconColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _GetStartedButton extends StatelessWidget {
  const _GetStartedButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[
              AppColors.gradientStart,
              Color.from(alpha: 1, red: 0.941, green: 0.643, blue: 0.475),
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'GET STARTED',
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: AppColors.buttonText),
          ),
        ),
      ),
    );
  }
}
