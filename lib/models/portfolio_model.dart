import 'package:flutter/foundation.dart';

/// Represents the personal information section of the portfolio.
@immutable
class PersonalInfo {
  final String name;
  final String title;
  final String email;
  final String github;
  final String linkedin;
  final String avatarUrl;
  final String bio;

  const PersonalInfo({
    required this.name,
    required this.title,
    required this.email,
    required this.github,
    required this.linkedin,
    required this.avatarUrl,
    required this.bio,
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    return PersonalInfo(
      name: json['name'] as String? ?? '',
      title: json['title'] as String? ?? '',
      email: json['email'] as String? ?? '',
      github: json['github'] as String? ?? '',
      linkedin: json['linkedin'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonalInfo &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          email == other.email;

  @override
  int get hashCode => name.hashCode ^ email.hashCode;
}

/// A single skill with name and proficiency percentage (0-100).
@immutable
class Skill {
  final String name;
  final int percentage;

  const Skill({
    required this.name,
    required this.percentage,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String? ?? 'Unknown',
      percentage: (json['percentage'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Skill &&
          runtimeType == other.runtimeType &&
          name == other.name;

  @override
  int get hashCode => name.hashCode;
}

/// A portfolio project entry.
@immutable
class Project {
  final String id;
  final String name;
  final String description;
  final List<String> technologies;
  final String icon;
  final String color;
  final String link;

  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.technologies,
    required this.icon,
    required this.color,
    required this.link,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Unnamed',
      description: json['description'] as String? ?? '',
      technologies: (json['technologies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          <String>[],
      icon: json['icon'] as String? ?? 'folder',
      color: json['color'] as String? ?? '#607D8B',
      link: json['link'] as String? ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Project && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// Root portfolio data model.
@immutable
class Portfolio {
  final PersonalInfo personalInfo;
  final List<Skill> skills;
  final List<Project> projects;

  const Portfolio({
    required this.personalInfo,
    required this.skills,
    required this.projects,
  });

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    return Portfolio(
      personalInfo: PersonalInfo.fromJson(
        json['personal_info'] as Map<String, dynamic>? ?? <String, dynamic>{},
      ),
      skills: (json['skills'] as List<dynamic>?)
              ?.map((s) => Skill.fromJson(s as Map<String, dynamic>))
              .toList() ??
          <Skill>[],
      projects: (json['projects'] as List<dynamic>?)
              ?.map((p) => Project.fromJson(p as Map<String, dynamic>))
              .toList() ??
          <Project>[],
    );
  }
}
