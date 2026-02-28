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
      name: json['name'] as String,
      title: json['title'] as String,
      email: json['email'] as String,
      github: json['github'] as String,
      linkedin: json['linkedin'] as String,
      avatarUrl: json['avatar_url'] as String,
      bio: json['bio'] as String,
    );
  }
}

class Skill {
  final String name;
  final int percentage;

  const Skill({
    required this.name,
    required this.percentage,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String,
      percentage: json['percentage'] as int,
    );
  }
}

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
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      technologies: List<String>.from(json['technologies'] as List),
      icon: json['icon'] as String,
      color: json['color'] as String,
      link: json['link'] as String,
    );
  }
}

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
        json['personal_info'] as Map<String, dynamic>,
      ),
      skills: (json['skills'] as List)
          .map((s) => Skill.fromJson(s as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List)
          .map((p) => Project.fromJson(p as Map<String, dynamic>))
          .toList(),
    );
  }
}
