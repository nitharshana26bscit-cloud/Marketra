import 'package:flutter_test/flutter_test.dart';
import 'package:marketra/app/app.dart';
import 'package:marketra/core/security/password_hasher.dart';
import 'package:marketra/core/state/app_state.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('PasswordHasher', () {
    test('hashes password with random salt and never stores plain text', () {
      const secret = 'Marketra2026';
      final hash1 = PasswordHasher.hashPassword(secret);
      final hash2 = PasswordHasher.hashPassword(secret);

      expect(hash1.startsWith('pbkdf2_sha256\$10000\$'), isTrue);
      expect(hash1.contains(secret), isFalse);
      expect(hash1, isNot(equals(hash2)));
      expect(PasswordHasher.verifyPassword(secret, hash1), isTrue);
      expect(PasswordHasher.verifyPassword('WrongPass1', hash1), isFalse);
    });
  });

  testWidgets(
    'Registration screen creates account with hashed password and enters Home',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MarketraApp());

      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();

      expect(find.text('Join Marketra'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Aarav Sharma');
      await tester.enterText(fields.at(1), 'Aarav@Example.com');
      await tester.enterText(fields.at(2), 'SecurePass1');

      await tester.tap(find.widgetWithText(FilledButton, 'Create Account'));
      await tester.pumpAndSettle();

      // Navigated to HomeScreen with personalized greeting
      expect(find.text('Welcome, Aarav Sharma'), findsOneWidget);

      // Verify stored account uses salted hash, never plain text
      final context = tester.element(find.text('Quick Navigation'));
      final user = AppStateScope.of(context).currentUser!;
      expect(user.email, equals('aarav@example.com'));
      expect(user.passwordHash.contains('SecurePass1'), isFalse);
      expect(
        PasswordHasher.verifyPassword('SecurePass1', user.passwordHash),
        isTrue,
      );

      // Sign out and test LoginScreen validation, error message, and success
      await tester.tap(find.byTooltip('Sign Out'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome Back'), findsOneWidget);

      // Empty submit shows validation errors
      await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
      await tester.pump();
      expect(find.text('Please enter your email address.'), findsOneWidget);
      expect(find.text('Please enter your password.'), findsOneWidget);

      // Wrong password shows helpful error message
      final loginFields = find.byType(TextFormField);
      await tester.enterText(loginFields.at(0), 'aarav@example.com');
      await tester.enterText(loginFields.at(1), 'WrongPass1');
      await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
      await tester.pump();
      expect(
        find.text(
          'Incorrect email or password. Please check your details or create an account.',
        ),
        findsOneWidget,
      );

      // Correct password signs in and navigates to Home
      await tester.enterText(loginFields.at(1), 'SecurePass1');
      await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome, Aarav Sharma'), findsOneWidget);
    },
  );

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

      // Quick Navigation & Dashboard sections on Home
      expect(find.text('Marketplace Disputes Summary'), findsOneWidget);
      expect(find.text('Total Logged: 2 • Disputed Value: ₹3999'), findsOneWidget);
      expect(find.text('Quick Navigation'), findsOneWidget);
      expect(find.text('Legal Topics'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(find.text('Saved Items'), findsOneWidget);
      expect(find.text('Dispute Records'), findsOneWidget);

      // Navigate to Search screen
      await tester.drag(find.byType(ListView).first, const Offset(0, -150));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();

      // Search Legal Topics
      await tester.enterText(find.byType(TextField), 'RTI Application');
      await tester.pump();
      expect(find.text('Legal Topics (1)'), findsOneWidget);
      expect(find.text('How to File an RTI Application'), findsOneWidget);

      // Search FAQs & Dispute Records together
      await tester.enterText(find.byType(TextField), 'Refund');
      await tester.pump();
      expect(find.text('FAQs (1)'), findsOneWidget);
      expect(find.text('Dispute Records (1)'), findsOneWidget);
      expect(find.text('Delayed E-Commerce Refund'), findsOneWidget);

      // Empty state when nothing matches
      await tester.enterText(find.byType(TextField), 'xyznonexistent');
      await tester.pump();
      expect(find.text('No results found for "xyznonexistent"'), findsOneWidget);
      expect(find.text('Clear Search'), findsOneWidget);

      // Return to Home and scroll to Basic Rights & Legal Awareness Categories
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Basic Rights'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Basic Rights'), findsOneWidget);
      expect(find.text('Equality & Personal Liberty'), findsOneWidget);

      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();
      expect(find.text('Basic Rights in India'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('RTI Online Portal'), 200);
      await tester.drag(find.byType(ListView), const Offset(0, -150));
      await tester.pumpAndSettle();
      expect(find.text('RTI Online Portal'), findsOneWidget);

      await tester.tap(find.text('RTI Online Portal'));
      await tester.pump();
      expect(
        find.text('Copied official link: https://rtionline.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Consumer Rights section
      await tester.scrollUntilVisible(
        find.text('Consumer Rights'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Consumer Rights'));
      await tester.pumpAndSettle();
      expect(find.text('Customer Protection'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Refunds'), 200);
      expect(find.text('Refunds'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('E-Daakhil Portal'), 200);
      await tester.drag(find.byType(ListView), const Offset(0, -150));
      await tester.pumpAndSettle();
      expect(find.text('Filing Complaints'), findsOneWidget);
      await tester.tap(find.text('E-Daakhil Portal'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://edaakhil.nic.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Women's Rights section
      await tester.scrollUntilVisible(
        find.text("Women's Rights"),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text("Women's Rights"));
      await tester.pumpAndSettle();
      expect(find.text('Women Helpline: 181 (24×7)'), findsOneWidget);
      expect(find.text('Constitutional Guarantees'), findsOneWidget);
      expect(find.text('National Commission for Women'), findsOneWidget);

      await tester.tap(find.text('National Commission for Women'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://www.ncw.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Children's Rights section
      await tester.scrollUntilVisible(
        find.text("Children's Rights"),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text("Children's Rights"));
      await tester.pumpAndSettle();
      expect(find.text('Childline India: 1098 (24×7)'), findsOneWidget);
      expect(find.text('Right to Free & Compulsory Education'), findsOneWidget);
      expect(find.text('NCPCR Child Rights Portal'), findsOneWidget);

      await tester.tap(find.text('NCPCR Child Rights Portal'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://ncpcr.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Cyber Safety section
      await tester.scrollUntilVisible(
        find.text('Cyber Safety'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Cyber Safety'));
      await tester.pumpAndSettle();
      expect(find.text('Cyber Crime Helpline: 1930 (24×7)'), findsOneWidget);
      expect(find.text('UPI & Online Payment Safety'), findsOneWidget);
      expect(find.text('National Cyber Crime Portal'), findsOneWidget);

      await tester.tap(find.text('National Cyber Crime Portal'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://cybercrime.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Traffic Rules & Road Safety section
      await tester.scrollUntilVisible(
        find.text('Traffic Rules & Road Safety'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Traffic Rules & Road Safety'));
      await tester.pumpAndSettle();
      expect(
        find.text('Highway Helpline: 1033 • Emergency: 112'),
        findsOneWidget,
      );
      expect(find.text('Helmets, Seatbelts & Two-Wheeler Safety'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -120));
      await tester.pumpAndSettle();
      expect(find.text('Parivahan Sewa Portal'), findsOneWidget);

      await tester.tap(find.text('Parivahan Sewa Portal'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://parivahan.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Legal Tips section
      await tester.scrollUntilVisible(
        find.text('Legal Tips'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Legal Tips'));
      await tester.pumpAndSettle();
      expect(find.text('Everyday Legal Tips'), findsOneWidget);
      expect(find.text('Always Ask for a Bill or Invoice'), findsOneWidget);
      expect(find.text('National Consumer Helpline'), findsOneWidget);

      await tester.tap(find.text('National Consumer Helpline'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://consumerhelpline.gov.in/'),
        findsOneWidget,
      );

      // Bookmark the first Legal Tip and its Official Reference
      await tester.tap(find.byTooltip('Bookmark tip').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Bookmark reference').first);
      await tester.pumpAndSettle();

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Complaint Guidance section
      await tester.scrollUntilVisible(
        find.text('Complaint Guidance'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Complaint Guidance'));
      await tester.pumpAndSettle();
      expect(find.text('Gather Your Proof'), findsOneWidget);
      expect(find.text('Write Down Clear Facts'), findsOneWidget);

      // Open India Consumer Complaint Guide
      await tester.tap(find.text('India Consumer Complaint Guide'));
      await tester.pumpAndSettle();
      expect(find.text('Filing a Consumer Complaint'), findsOneWidget);
      expect(
        find.text('Send Written Notice to Seller / Platform'),
        findsOneWidget,
      );
      expect(
        find.textContaining('When this may vary:'),
        findsWidgets,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open FAQs section
      await tester.scrollUntilVisible(
        find.text('FAQs'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('FAQs'));
      await tester.pumpAndSettle();
      expect(find.text('Frequently Asked Questions'), findsOneWidget);

      // Filter by Consumer Rights category and expand FAQ
      await tester.tap(find.widgetWithText(ChoiceChip, 'Consumer Rights'));
      await tester.pumpAndSettle();
      const consumerQuestion =
          'What if an online seller refuses a refund for a defective product?';
      expect(find.text(consumerQuestion), findsOneWidget);
      await tester.tap(find.text(consumerQuestion));
      await tester.pumpAndSettle();
      expect(find.text('National Consumer Helpline'), findsOneWidget);

      await tester.tap(find.text('National Consumer Helpline'));
      await tester.pumpAndSettle();
      expect(
        find.text('Copied official link: https://consumerhelpline.gov.in/'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Legal Awareness Categories'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Legal Awareness Categories'), findsOneWidget);

      // Navigate to Saved tab and open a topic detail to verify jurisdiction & official source
      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Saved Items (3)'), findsOneWidget);
      expect(find.text('Legal Topics (1)'), findsOneWidget);
      expect(find.text('Legal Tips (1)'), findsOneWidget);
      expect(find.text('Filing an FIR & Zero FIR'), findsOneWidget);
      expect(find.text('Always Ask for a Bill or Invoice'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Official References (1)'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Official References (1)'), findsOneWidget);
      expect(find.text('https://consumerhelpline.gov.in/'), findsOneWidget);

      await tester.drag(find.byType(ListView).first, const Offset(0, 300));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Filing an FIR & Zero FIR'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Jurisdiction: Central • All of India (Police Stations & Magistrates)',
        ),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(find.text('Official Source'), 200);
      expect(find.text('Official Source'), findsOneWidget);
      expect(
        find.text('Ministry of Home Affairs (Criminal Laws)'),
        findsOneWidget,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Navigate to Disputes tab
      await tester.tap(find.text('Disputes'));
      await tester.pumpAndSettle();
      expect(find.text('Marketplace Disputes'), findsOneWidget);
      expect(find.text('Delayed E-Commerce Refund'), findsOneWidget);

      // Navigate to Topics tab
      await tester.tap(find.text('Topics'));
      await tester.pumpAndSettle();
      expect(find.text('Fundamental Rights'), findsOneWidget);

      // Open Legal Helplines and verify official source & last checked date
      await tester.tap(find.byTooltip('Legal Helplines'));
      await tester.pumpAndSettle();
      expect(find.text('Legal Helplines'), findsOneWidget);
      expect(find.text('NALSA Free Legal Aid'), findsOneWidget);
      expect(find.text('Source: NALSA (nalsa.gov.in)'), findsOneWidget);
      expect(find.text('Checked: 31 Dec 2026'), findsWidgets);

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Profile & Settings and update profile + preferences
      await tester.tap(find.byTooltip('Profile & Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Profile & Settings'), findsOneWidget);
      expect(find.text('Citizen User'), findsOneWidget);

      await tester.tap(find.byTooltip('Edit Profile'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, 'Meera Nair');
      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();
      expect(find.text('Meera Nair'), findsOneWidget);

      await tester.tap(find.text('Dark Mode'));
      await tester.pumpAndSettle();
      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.themeMode, equals(ThemeMode.dark));

      // Open About Us from Profile & Settings
      await tester.scrollUntilVisible(find.text('About Us'), 200);
      await tester.tap(find.text('About Us'));
      await tester.pumpAndSettle();
      expect(find.text('Making Legal Awareness Easier'), findsOneWidget);
      expect(
        find.text('Organizing Marketplace Dispute Records'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Privacy Policy
      await tester.scrollUntilVisible(find.text('Privacy Policy'), 200);
      await tester.tap(find.text('Privacy Policy'));
      await tester.pumpAndSettle();
      expect(find.text('1. Account & Password Security'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();

      // Open Legal Disclaimer
      await tester.scrollUntilVisible(find.text('Legal Disclaimer'), 200);
      await tester.tap(find.text('Legal Disclaimer'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'This app offers general legal information and is not a substitute '
          'for advice from a qualified legal professional.',
        ),
        findsOneWidget,
      );
      expect(find.text('General Legal Information Only'), findsOneWidget);
    },
  );

  testWidgets(
    'Tamil and English language selection translates app labels and content',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MarketraApp());

      // Switch to Tamil on WelcomeScreen
      await tester.tap(find.text('தமிழ்'));
      await tester.pumpAndSettle();

      expect(find.text('மார்க்கெட்ரா'), findsOneWidget);
      expect(
        find.text('சட்ட விழிப்புணர்வு எளிமையாக்கப்பட்டது'),
        findsOneWidget,
      );
      expect(find.text('தொடங்கவும்'), findsOneWidget);

      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.locale, equals(const Locale('ta')));

      // Enter HomeScreen in Tamil
      await tester.tap(find.text('தொடங்கவும்'));
      await tester.pumpAndSettle();

      expect(find.text('விரைவு வழிசெலுத்தல்'), findsOneWidget);
      expect(find.text('முகப்பு'), findsOneWidget);
      expect(find.text('தலைப்புகள்'), findsOneWidget);
      expect(find.text('சேமித்தவை'), findsWidgets);
      expect(find.text('புகார்கள்'), findsOneWidget);

      // Switch back to English via Profile & Settings
      await tester.tap(find.byTooltip('சுயவிவரம் & அமைப்புகள்'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('விருப்ப மொழி'),
        200,
      );
      await tester.tap(find.text('விருப்ப மொழி'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      expect(find.text('Preferred Language'), findsOneWidget);
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).locale,
        equals(const Locale('en')),
      );
    },
  );
}
