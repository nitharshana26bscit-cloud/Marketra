import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';

/// Legal Disclaimer page clarifying that Marketra offers general legal
/// information and is not a substitute for advice from a qualified legal
/// professional.
class LegalDisclaimerScreen extends StatelessWidget {
  const LegalDisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = AppStrings.of(context);

    final points = s.isTamil
        ? const [
            (
              'பொது சட்ட விழிப்புணர்வு மட்டுமே',
              'மார்க்கெட்ரா இந்தியச் சட்டங்கள், உரிமைகள் மற்றும் புகார் '
                  'நடைமுறைகள் பற்றிய பொதுவான தகவல்களை மட்டுமே வழங்குகிறது. '
                  'இது தகுதியான வழக்கறிஞரின் சட்ட ஆலோசனைக்கு மாற்றாகாது.'
            ),
            (
              'வழக்கறிஞர்-வாடிக்கையாளர் உறவு இல்லை',
              'இந்தச் செயலியைப் பயன்படுத்துவதால் எந்த வழக்கறிஞர்-வாடிக்கையாளர் '
                  'உறவும் உருவாகாது. உங்கள் குறிப்பிட்ட வழக்கிற்குத் தகுதியான '
                  'சட்ட நிபுணர் அல்லது NALSA (15100) உதவியை நாடவும்.'
            ),
            (
              'சட்ட மாற்றங்கள் & அதிகாரப்பூர்வ ஆதாரங்கள்',
              'சட்டங்களும் அரசு நடைமுறைகளும் மாநிலம் மற்றும் நேரத்தைப் பொறுத்து '
                  'மாறக்கூடும். எப்போதும் இணைக்கப்பட்டுள்ள .gov.in / .nic.in '
                  'அதிகாரப்பூர்வ தளங்களில் சரிபார்க்கவும்.'
            ),
          ]
        : const [
            (
              'General Legal Information Only',
              'Marketra offers general legal information and educational '
                  'awareness about Indian laws. It is not a substitute for '
                  'advice from a qualified legal professional.'
            ),
            (
              'No Advocate–Client Relationship',
              'Using this application does not create an advocate–client '
                  'relationship. For advice tailored to your specific case, '
                  'consult a qualified advocate or contact NALSA (15100).'
            ),
            (
              'Verify Official Updates',
              'Laws, court procedures, and government portals may change over '
                  'time or vary by state. Always confirm current requirements '
                  'on the linked official .gov.in and .nic.in portals.'
            ),
          ];

    return Scaffold(
      appBar: AppBar(title: Text(s.legalDisclaimerTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.shade200),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.gavel_rounded,
                  color: Colors.amber.shade900,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.isTamil
                        ? 'இந்த செயலி பொது சட்ட தகவல்களை மட்டுமே வழங்குகிறது; '
                            'தகுதியான சட்ட நிபுணரின் ஆலோசனைக்கு மாற்றாகாது.'
                        : 'This app offers general legal information and is not '
                            'a substitute for advice from a qualified legal '
                            'professional.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.amber.shade900,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...points.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        point.$1,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        point.$2,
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
