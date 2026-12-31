import 'package:flutter_test/flutter_test.dart';
import 'package:marketra/app/app.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Marketra welcome screen, home screen, search, and helplines', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MarketraApp());

    // Welcome screen assertions
    expect(find.text('Marketra'), findsOneWidget);
    expect(find.text('legal awareness made simple'), findsOneWidget);
    expect(find.byIcon(Icons.balance_rounded), findsOneWidget);

    // Navigate from welcome screen to home screen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Know Your Rights'), findsOneWidget);
    expect(find.text('Fundamental Rights'), findsOneWidget);
    expect(find.text('Police & Arrest Rights'), findsOneWidget);

    // Search for RTI Application
    await tester.enterText(find.byType(TextField), 'RTI Application');
    await tester.pump();
    expect(find.text('Search Results (1)'), findsOneWidget);
    expect(find.text('How to File an RTI Application'), findsOneWidget);

    // Clear search and navigate to Legal Helplines
    await tester.tap(find.byIcon(Icons.clear_rounded));
    await tester.pump();
    await tester.tap(find.byTooltip('Legal Helplines'));
    await tester.pumpAndSettle();

    expect(find.text('Legal Aid & Helplines'), findsOneWidget);
    expect(find.text('NALSA Free Legal Aid'), findsOneWidget);
    expect(find.text('15100'), findsOneWidget);
  });
}
