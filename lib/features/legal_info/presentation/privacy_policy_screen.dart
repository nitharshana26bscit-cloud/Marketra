import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';

/// Privacy Policy page explaining how Marketra handles account credentials,
/// saved bookmarks, and marketplace dispute records.
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = AppStrings.of(context);

    final sections = s.isTamil
        ? const [
            (
              '1. கணக்கு & கடவுச்சொல் பாதுகாப்பு',
              'பதிவு செய்யும் போது உங்கள் பெயர், மின்னஞ்சல் மற்றும் கடவுச்சொல் '
                  'சேகரிக்கப்படுகின்றன. கடவுச்சொற்கள் ஒருபோதும் சாதாரண '
                  'உரையாக (plain text) சேமிக்கப்படுவதில்லை; அவை PBKDF2-SHA256 '
                  'மூலம் உடனடியாக பாதுகாக்கப்படுகின்றன.'
            ),
            (
              '2. சேமித்தவை & புகார் பதிவுகள்',
              'நீங்கள் சேமிக்கும் சட்டத் தலைப்புகள், குறிப்புகள் மற்றும் சந்தை '
                  'புகார் பதிவுகள் உங்கள் பயன்பாட்டிற்காக மட்டுமே வைக்கப்படுகின்றன.'
            ),
            (
              '3. அதிகாரப்பூர்வ இணைப்புகள்',
              'மார்க்கெட்ரா .gov.in மற்றும் .nic.in போன்ற அதிகாரப்பூர்வ இந்திய '
                  'அரசு இணையதள இணைப்புகளை மட்டுமே வழங்குகிறது. வெளி '
                  'இணையதளங்களைத் திறக்கும்போது அவற்றின் தனியுரிமைக் கொள்கை பொருந்தும்.'
            ),
          ]
        : const [
            (
              '1. Account & Password Security',
              'When you create an account, Marketra collects your name and '
                  'email address. Your password is never stored in plain text—it '
                  'is immediately salted and hashed using PBKDF2-HMAC-SHA256.'
            ),
            (
              '2. Bookmarks & Dispute Records',
              'Your bookmarked legal topics, tips, official references, and '
                  'marketplace dispute records are stored solely to help you '
                  'organize and revisit your information.'
            ),
            (
              '3. External Official Portals',
              'Marketra provides links to official Indian government portals '
                  '(.gov.in and .nic.in). When you visit external websites, their '
                  'respective privacy policies apply.'
            ),
          ];

    return Scaffold(
      appBar: AppBar(title: Text(s.privacyPolicy)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              s.isTamil
                  ? 'மார்க்கெட்ரா உங்கள் தனியுரிமையை மதிக்கிறது.'
                  : 'Marketra respects your privacy and keeps account handling secure.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...sections.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section.$1,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        section.$2,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
