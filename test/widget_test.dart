import 'package:flutter_test/flutter_test.dart';
import 'package:marketra/app/app.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'Marketra welcome, home navigation, search, saved items, and disputes',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MarketraApp());

      // Welcome screen assertions
      expect(find.text('Marketra'), findsOneWidget);
      expect(find.text('legal awareness made simple'), findsOneWidget);

      // Enter Home screen
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // Quick Navigation cards on Home
      expect(find.text('Quick Navigation'), findsOneWidget);
      expect(find.text('Legal Topics'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(find.text('Saved Items'), findsOneWidget);
      expect(find.text('Dispute Records'), findsOneWidget);

      // Navigate to Search screen
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'RTI Application');
      await tester.pump();
      expect(find.text('Search Results (1)'), findsOneWidget);
      expect(find.text('How to File an RTI Application'), findsOneWidget);

      // Return to Home
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Navigate to Saved tab
      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Saved Items (1)'), findsOneWidget);
      expect(find.text('Filing an FIR & Zero FIR'), findsOneWidget);

      // Navigate to Disputes tab
      await tester.tap(find.text('Disputes'));
      await tester.pumpAndSettle();
      expect(find.text('Marketplace Disputes'), findsOneWidget);
      expect(find.text('Delayed E-Commerce Refund'), findsOneWidget);

      // Navigate to Topics tab
      await tester.tap(find.text('Topics'));
      await tester.pumpAndSettle();
      expect(find.text('Fundamental Rights'), findsOneWidget);
    },
  );
}
