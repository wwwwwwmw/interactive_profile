import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/portfolio_model.dart';
import '../utils/constants.dart';

class HeaderSection extends StatelessWidget {
  final PersonalInfo info;

  const HeaderSection({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cs.primary,
            cs.primary.withValues(alpha: 0.7),
            cs.secondary,
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.xxl, horizontal: AppSpacing.xxl),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            // ── Avatar with Hero + cached image ──────────────────
            Hero(
              tag: 'avatar',
              child: GestureDetector(
                onTap: () => _showAvatarFullScreen(context),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: info.avatarUrl,
                        width: 112,
                        height: 112,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const CircleAvatar(
                          radius: 56,
                          child: Icon(Icons.person,
                              size: 56, color: Colors.grey),
                        ),
                        errorWidget: (context, url, error) =>
                            const CircleAvatar(
                          radius: 56,
                          child: Icon(Icons.person,
                              size: 56, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              info.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              info.title,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl, vertical: AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Text(
                info.bio,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.95),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  // ── Full-screen avatar with blur overlay + scale ────────────────────────
  void _showAvatarFullScreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.transparent,
        barrierDismissible: true,
        transitionDuration: AppDurations.medium,
        reverseTransitionDuration: AppDurations.fast,
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(
            opacity: animation,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Blur overlay
                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: Container(
                        color: Colors.black.withValues(alpha: 0.6)),
                  ),
                  // Scaled avatar
                  Center(
                    child: ScaleTransition(
                      scale: CurvedAnimation(
                          parent: animation, curve: AppCurves.decelerate),
                      child: Hero(
                        tag: 'avatar',
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: info.avatarUrl,
                            width: 240,
                            height: 240,
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                const CircleAvatar(
                              radius: 120,
                              child: Icon(Icons.person,
                                  size: 120, color: Colors.grey),
                            ),
                            errorWidget: (context, url, error) =>
                                const CircleAvatar(
                              radius: 120,
                              child: Icon(Icons.person,
                                  size: 120, color: Colors.grey),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
