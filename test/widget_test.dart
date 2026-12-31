import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marketra/app/app.dart';

void main() {
  testWidgets('Marketra renders home screen, search, and helplines', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MarketraApp());

    expect(find.text('Marketra'), findsOneWidget);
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
