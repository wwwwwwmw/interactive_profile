import 'package:flutter_test/flutter_test.dart';
import 'package:interactive_portfolio/main.dart';

void main() {
  testWidgets('PortfolioApp renders without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());

    // Let all animations and futures complete
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // App should render the portfolio data
    expect(find.byType(PortfolioApp), findsOneWidget);

    // Verify personal info rendered
    expect(find.text('Nguyen Van An'), findsOneWidget);

    // Verify skills section rendered
    expect(find.text('Skills & Expertise'), findsOneWidget);
    expect(find.text('Flutter / Dart'), findsOneWidget);

    // Verify projects section rendered
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('DevTask Manager'), findsOneWidget);

    // Verify contact section rendered
    expect(find.text('Get In Touch'), findsOneWidget);
  });
}
