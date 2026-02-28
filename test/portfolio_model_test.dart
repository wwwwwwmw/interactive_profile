import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:interactive_portfolio/models/portfolio_model.dart';

void main() {
  group('Portfolio Model JSON Parsing', () {
    const testJson = '''
    {
      "personal_info": {
        "name": "Test User",
        "title": "Developer",
        "email": "test@test.com",
        "github": "https://github.com/test",
        "linkedin": "https://linkedin.com/in/test",
        "avatar_url": "https://example.com/avatar.png",
        "bio": "A test bio"
      },
      "skills": [
        { "name": "Flutter", "percentage": 90 },
        { "name": "Dart", "percentage": 85 }
      ],
      "projects": [
        {
          "id": "proj_1",
          "name": "Test Project",
          "description": "A test project",
          "technologies": ["Flutter", "Dart"],
          "icon": "code",
          "color": "#4CAF50",
          "link": "https://github.com/test/project"
        }
      ]
    }
    ''';

    late Portfolio portfolio;

    setUp(() {
      final Map<String, dynamic> jsonMap =
          json.decode(testJson) as Map<String, dynamic>;
      portfolio = Portfolio.fromJson(jsonMap);
    });

    test('PersonalInfo parses correctly', () {
      expect(portfolio.personalInfo.name, 'Test User');
      expect(portfolio.personalInfo.title, 'Developer');
      expect(portfolio.personalInfo.email, 'test@test.com');
      expect(portfolio.personalInfo.github, 'https://github.com/test');
      expect(portfolio.personalInfo.avatarUrl, 'https://example.com/avatar.png');
      expect(portfolio.personalInfo.bio, 'A test bio');
    });

    test('Skills parse correctly', () {
      expect(portfolio.skills.length, 2);
      expect(portfolio.skills[0].name, 'Flutter');
      expect(portfolio.skills[0].percentage, 90);
      expect(portfolio.skills[1].name, 'Dart');
      expect(portfolio.skills[1].percentage, 85);
    });

    test('Projects parse correctly', () {
      expect(portfolio.projects.length, 1);
      final project = portfolio.projects[0];
      expect(project.id, 'proj_1');
      expect(project.name, 'Test Project');
      expect(project.description, 'A test project');
      expect(project.technologies, ['Flutter', 'Dart']);
      expect(project.icon, 'code');
      expect(project.color, '#4CAF50');
      expect(project.link, 'https://github.com/test/project');
    });

    test('No null values in parsed data', () {
      expect(portfolio.personalInfo.name, isNotNull);
      expect(portfolio.personalInfo.email, isNotNull);
      expect(portfolio.skills, isNotEmpty);
      expect(portfolio.projects, isNotEmpty);
      expect(portfolio.projects[0].technologies, isNotEmpty);
    });
  });
}
