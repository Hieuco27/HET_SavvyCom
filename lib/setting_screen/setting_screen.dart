import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:het_app/core/app_theme.dart';
import 'package:het_app/setting_screen/setting_controller.dart';
import 'package:het_app/core/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(SettingController());
    final SettingController controller = Get.find<SettingController>();

    final Size size = MediaQuery.of(context).size;
    // Header occupies top area with background.svg
    double headerHeight = size.height * 0.20;
    if (headerHeight < 180) headerHeight = 180;

    const double avatarRadius = 56;

    return Scaffold(
      backgroundColor: const Color(0xFF0F1118),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              _Header(height: headerHeight),
              const Expanded(child: _BodySimple()),
            ],
          ),
          // Avatar nằm giữa giao điểm header (background.svg) và body đen
          Positioned(
            top: headerHeight - avatarRadius,
            left: 0,
            right: 0,
            child: const _CenterAvatar(radius: avatarRadius),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.height});
  final double height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // Container(
          //   decoration: const BoxDecoration(
          //     gradient: LinearGradient(
          //       colors: <Color>[
          //         Color(0xFFFFC66F),
          //         Color(0xFFFFA95C),
          //       ],
          //       begin: Alignment.topCenter,
          //       end: Alignment.bottomCenter,
          //     ),
          //   ),
          // ),
          Positioned.fill(
            child: Image.asset(
              'assets/image/background.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                // Hàng back + logout sát đỉnh safe area
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () => Navigator.of(context).maybePop(),
                      child: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () => _showLogoutDialog(context),
                      child: Row(
                        children: const <Widget>[
                          Text(
                            'Logout',
                            style: TextStyle(
                              color: Color.fromARGB(255, 255, 17, 0),
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.logout,
                            color: Color.fromARGB(255, 255, 17, 0),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple body: black background with upgrade + support actions.
class _BodySimple extends StatelessWidget {
  const _BodySimple();

  @override
  Widget build(BuildContext context) {
    final SettingController controller = Get.find<SettingController>();
    final String displayName = controller.displayName ?? '';
    return Obx(() {
      final bool isLoggedIn = controller.currentUser.value != null;
      final String displayName = controller.displayName ?? '';
      return ClipPath(
        // clipper: _BodyCurveClipper(),
        child: Container(
          width: double.infinity,
          color: const Color(0xFF0F1118),
          padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Chỉ chừa khoảng trống khi đã đăng nhập (để avatar lấn xuống)
              // Khi chưa đăng nhập thì đẩy lên sát phía trên
              SizedBox(height: isLoggedIn ? 30 : 15),
              // Hiển thị displayName khi đã đăng nhập
              if (isLoggedIn && displayName.isNotEmpty)
                Text(
                  displayName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
               const SizedBox(height: 16),
              const _UpgradeCard(),
              // Hiển thị nút đăng nhập nếu chưa đăng nhập
              if (!isLoggedIn) ...[
                const SizedBox(height: 20),
                _SocialButton.google(
                  onPressed: () => controller.signInWithGoogle(),
                ),
                const SizedBox(height: 16),
                _SocialButton.apple(
                  onPressed: () => controller.signInWithApple(),
                ),
                const SizedBox(height: 10),
              ],

              const SizedBox(height: 16),
              _ActionButton(
                label: 'Help & Support',
                onTap: () => _showSnackbar(context, 'Help & Support tapped'),
              ),
              const SizedBox(height: 12),
              _ActionButton(
                label: 'Restore Purchases',
                onTap: () => _showSnackbar(context, 'Restore Purchases tapped'),
              ),
              const Spacer(),
              const _Footer(),
            ],
          ),
        ),
      );
    });
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }
}

/// Đường cong đen phía trên body – cong nhiều hơn.
// class _BodyCurveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final Path path = Path();
//     // Bắt đầu ngoài màn hình để tạo cảm giác cong mềm hơn
//     path.moveTo(0, 0);
//     path.lineTo(0, 40);
//     path.quadraticBezierTo(
//       size.width * 0.25,
//       80, // điểm cong thấp hơn để cong nhiều
//       size.width * 0.5,
//       70,
//     );
//     path.quadraticBezierTo(size.width * 0.75, 60, size.width, 80);
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// }

 /// Avatar nằm ngay giữa đường cong của header và body.
class _CenterAvatar extends StatelessWidget {
  const _CenterAvatar({required this.radius});
  final double radius;

  @override
  Widget build(BuildContext context) {
    final SettingController controller = Get.find<SettingController>();

    return Obx(() {
      final bool isLoggedIn = controller.currentUser.value != null;
      // Ẩn avatar nếu chứ đăng nhập
      if (!isLoggedIn) return const SizedBox.shrink();
      final String? photoUrl = controller.photoUrl;
      return Center(
        child: Container(
          width: radius * 2,
          height: radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFFFC147), width: 1),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: radius,
            backgroundColor: Colors.white,
            backgroundImage: photoUrl != null && photoUrl.isNotEmpty
                ? NetworkImage(photoUrl)
                : const AssetImage('assets/image/Logo.png') as ImageProvider,
          ),
        ),
      );
    });
  }
}

void _showLogoutDialog(BuildContext context) {
  final SettingController controller = Get.find<SettingController>();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Logout', style: TextStyle(color: Colors.black)),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              controller.signOut();
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}

class _UpgradeCard extends StatelessWidget {
  const _UpgradeCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Upgrade to PRO tapped',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          duration: Duration(seconds: 1),
        ),
      ),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: AppGradientsUpgradeToPro.gradientUpgradeToPro,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: <Widget>[
            Container(
              width: 45,
              height: 45,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black,
              ),
              child: Center(
                child: SizedBox(
                  width: 25,
                  height: 25,
                  child: SvgPicture.asset(
                    'assets/image/upgrade2.svg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  Text(
                    'Upgrade to PRO',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Unlock full Potential of HET',
                    style: TextStyle(
                      color: Color.fromARGB(179, 34, 34, 34),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Center(
                child: SizedBox(
                  width: 25,
                  height: 25,
                  child: SvgPicture.asset(
                    'assets/image/upgrade.svg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF2B2E35),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton.apple({required this.onPressed})
    : label = 'Continue with Apple',
      assetPath = 'assets/image/apple.svg',
      borderColor = AppColors.borderLogin,
      iconColor = Colors.white;

  const _SocialButton.google({required this.onPressed})
    : label = 'Continue with Google',
      assetPath = 'assets/image/google.svg',
      borderColor = AppColors.borderLogin,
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
      height: 50,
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
            SvgPicture.asset(assetPath, height: 20, color: iconColor),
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

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 8),
      child: Text(
        'Term & Privacy\n1.90.0(1222)',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70, fontSize: 12),
      ),
    );
  }
}
