import 'package:flutter/material.dart';

/// ─── Spacing tokens ────────────────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double section = 48;
}

/// ─── Duration tokens ───────────────────────────────────────────────────────
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration progressBar = Duration(milliseconds: 1200);
  static const Duration stagger = Duration(milliseconds: 150);
}

/// ─── Curve tokens ──────────────────────────────────────────────────────────
class AppCurves {
  AppCurves._();

  static const Curve standard = Curves.easeInOut;
  static const Curve decelerate = Curves.easeOutCubic;
  static const Curve scroll = Curves.easeInOutCubic;
}

/// ─── Radius tokens ─────────────────────────────────────────────────────────
class AppRadius {
  AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 50;
}

/// ─── Section navigation ────────────────────────────────────────────────────
class SectionId {
  SectionId._();

  static const String about = 'about';
  static const String skills = 'skills';
  static const String projects = 'projects';
  static const String contact = 'contact';

  static const List<String> all = [about, skills, projects, contact];

  static String label(String id) {
    switch (id) {
      case about:
        return 'About';
      case skills:
        return 'Skills';
      case projects:
        return 'Projects';
      case contact:
        return 'Contact';
      default:
        return '';
    }
  }

  static IconData icon(String id) {
    switch (id) {
      case about:
        return Icons.person_rounded;
      case skills:
        return Icons.bar_chart_rounded;
      case projects:
        return Icons.work_rounded;
      case contact:
        return Icons.contact_mail_rounded;
      default:
        return Icons.circle;
    }
  }
}
