import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:interactive_portfolio/main.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  testWidgets('PortfolioApp renders without errors', (WidgetTester tester) async {
    // Disable VisibilityDetector timer so it doesn't leave pending timers.
    VisibilityDetectorController.instance.updateInterval = Duration.zero;

    // Use a larger surface so the sliver layout has room
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());

    // Let all animations and futures complete
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // App should render the portfolio data
    expect(find.byType(PortfolioApp), findsOneWidget);

    // Verify personal info rendered (inside SliverAppBar header)
    expect(find.text('Nguyen Van An'), findsOneWidget);

    // Verify section nav rendered
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Projects'), findsWidgets);

    // Verify skills section rendered
    expect(find.text('Skills & Expertise'), findsOneWidget);
    expect(find.text('Flutter / Dart'), findsOneWidget);
  });
}
