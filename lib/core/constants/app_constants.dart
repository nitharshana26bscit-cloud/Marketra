/// Core application constants and verified Indian legal helpline directory data.
class AppConstants {
  AppConstants._();

  static const String appName = 'Marketra';
  static const String appTagline = 'Know Your Rights • Legal Awareness India';
  static const String legalDisclaimer =
      'Educational information only. Marketra summarizes Indian laws for '
      'public awareness and does not constitute formal legal advice. '
      'For case-specific guidance, consult a qualified advocate or NALSA.';
}

/// Represents a verified official Indian emergency or legal aid helpline.
class LegalHelpline {
  const LegalHelpline({
    required this.name,
    required this.number,
    required this.description,
    required this.availability,
    required this.sourceLabel,
    required this.sourceUrl,
    required this.lastChecked,
  });

  final String name;
  final String number;
  final String description;
  final String availability;
  final String sourceLabel;
  final String sourceUrl;
  final String lastChecked;
}

/// Verified official national helplines in India from government sources.
const List<LegalHelpline> kIndiaLegalHelplines = [
  LegalHelpline(
    name: 'NALSA Free Legal Aid',
    number: '15100',
    description:
        'National Legal Services Authority helpline for free legal aid and advice.',
    availability: 'National Toll-Free',
    sourceLabel: 'NALSA (nalsa.gov.in)',
    sourceUrl: 'https://nalsa.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'Emergency Response (ERSS)',
    number: '112',
    description: 'Single emergency number for Police, Fire, and Ambulance.',
    availability: '24×7 Pan-India',
    sourceLabel: 'Ministry of Home Affairs (112.gov.in)',
    sourceUrl: 'https://112.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'National Cyber Crime Helpline',
    number: '1930',
    description:
        'Report online financial fraud, UPI scams, and cybercrime immediately.',
    availability: '24×7 Pan-India',
    sourceLabel: 'I4C / MHA (cybercrime.gov.in)',
    sourceUrl: 'https://cybercrime.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'Women Helpline',
    number: '181',
    description:
        'Support for women facing domestic violence, harassment, or distress.',
    availability: '24×7 Pan-India',
    sourceLabel: 'Ministry of Women & Child Dev. (wcd.gov.in)',
    sourceUrl: 'https://wcd.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'National Consumer Helpline',
    number: '1915',
    description:
        'Grievance redressal for defective goods, unfair trade, and e-commerce.',
    availability: 'Mon–Sun (National)',
    sourceLabel: 'Dept. of Consumer Affairs (consumerhelpline.gov.in)',
    sourceUrl: 'https://consumerhelpline.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'Childline India',
    number: '1098',
    description: 'Emergency assistance for children in need of care and protection.',
    availability: '24×7 Pan-India',
    sourceLabel: 'Ministry of Women & Child Dev. (wcd.gov.in)',
    sourceUrl: 'https://wcd.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
  LegalHelpline(
    name: 'National Highway Helpline',
    number: '1033',
    description: 'Emergency medical and road assistance on National Highways.',
    availability: '24×7 Pan-India',
    sourceLabel: 'NHAI (nhai.gov.in)',
    sourceUrl: 'https://nhai.gov.in/',
    lastChecked: '31 Dec 2026',
  ),
];
