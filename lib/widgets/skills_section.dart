import 'package:flutter/material.dart';
import '../models/portfolio_model.dart';
import '../utils/constants.dart';
import 'skill_progress_bar.dart';

class SkillsSection extends StatelessWidget {
  final List<Skill> skills;

  const SkillsSection({super.key, required this.skills});

  static const List<Color> _skillColors = [
    Color(0xFF4CAF50),
    Color(0xFF2196F3),
    Color(0xFFFF9800),
    Color(0xFF9C27B0),
    Color(0xFFF44336),
    Color(0xFF00BCD4),
    Color(0xFF795548),
    Color(0xFF607D8B),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bar_chart_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                'Skills & Expertise',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          ...List.generate(skills.length, (index) {
            return SkillProgressBar(
              skillName: skills[index].name,
              percentage: skills[index].percentage,
              color: _skillColors[index % _skillColors.length],
              delay: Duration(
                  milliseconds: AppDurations.stagger.inMilliseconds * index),
            );
          }),
        ],
      ),
    );
  }
}
