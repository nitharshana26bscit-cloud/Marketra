import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';

/// About Us page explaining Marketra's purpose: making Indian legal awareness
/// easier to understand and helping users organize marketplace dispute records.
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(s.aboutUs)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.balance_rounded,
                      size: 38,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    s.appName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.tagline,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _MissionCard(
            icon: Icons.menu_book_rounded,
            color: const Color(0xFF1E40AF),
            title: s.isTamil
                ? 'சட்ட விழிப்புணர்வை எளிமையாக்குதல்'
                : 'Making Legal Awareness Easier',
            description: s.isTamil
                ? 'இந்திய அரசியலமைப்பு உரிமைகள், நுகர்வோர் பாதுகாப்பு, '
                    'பெண்கள் & குழந்தைகள் உரிமைகள், இணையப் பாதுகாப்பு மற்றும் '
                    'போக்குவரத்து விதிகளை எளிய தமிழ் மற்றும் ஆங்கிலத்தில் '
                    'அதிகாரப்பூர்வ .gov.in ஆதாரங்களுடன் வழங்குகிறது.'
                : 'Marketra breaks down Indian laws—Fundamental Rights, Consumer '
                    'Protection, Women’s & Children’s Rights, Cyber Safety, and '
                    'Traffic Rules—into clear, everyday language backed by '
                    'official Indian government sources.',
          ),
          const SizedBox(height: 12),
          _MissionCard(
            icon: Icons.receipt_long_rounded,
            color: const Color(0xFF047857),
            title: s.isTamil
                ? 'சந்தை புகார் பதிவுகளை ஒழுங்குபடுத்துதல்'
                : 'Organizing Marketplace Dispute Records',
            description: s.isTamil
                ? 'விற்பனையாளர் விவரங்கள், தொகை, தேதி, குறிப்புகள் மற்றும் '
                    'புகார் நிலையை (திறந்தவை, மேல்முறையீடு, தீர்க்கப்பட்டவை) '
                    'ஒரே இடத்தில் சேமித்து 1915 அல்லது E-Daakhil மூலம் '
                    'பின்தொடர உதவுகிறது.'
                : 'Keep all your consumer and online marketplace issues '
                    'organized in one place—track seller details, disputed '
                    'amounts, notes, and resolution statuses (Open, Escalated, '
                    'Resolved) for easy follow-up on 1915 or E-Daakhil.',
          ),
          const SizedBox(height: 16),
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
                  Icons.info_outline_rounded,
                  color: Colors.amber.shade900,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.legalDisclaimer,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.amber.shade900,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
