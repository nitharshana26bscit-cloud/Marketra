/// Core application constants and Indian legal helpline directory data.
class AppConstants {
  AppConstants._();

  static const String appName = 'Marketra';
  static const String appTagline = 'Know Your Rights • Legal Awareness India';
  static const String legalDisclaimer =
      'Educational information only. Marketra summarizes Indian laws for '
      'public awareness and does not constitute formal legal advice. '
      'For case-specific guidance, consult a qualified advocate or NALSA.';
}

/// Represents an official Indian emergency or legal aid helpline.
class LegalHelpline {
  const LegalHelpline({
    required this.name,
    required this.number,
    required this.description,
    required this.availability,
  });

  final String name;
  final String number;
  final String description;
  final String availability;
}

/// Official national helplines in India.
const List<LegalHelpline> kIndiaLegalHelplines = [
  LegalHelpline(
    name: 'NALSA Free Legal Aid',
    number: '15100',
    description:
        'National Legal Services Authority helpline for free legal aid and advice.',
    availability: 'National Toll-Free',
  ),
  LegalHelpline(
    name: 'Emergency Response (ERSS)',
    number: '112',
    description: 'Single emergency number for Police, Fire, and Ambulance.',
    availability: '24×7 Pan-India',
  ),
  LegalHelpline(
    name: 'National Cyber Crime Helpline',
    number: '1930',
    description:
        'Report online financial fraud, UPI scams, and cybercrime immediately.',
    availability: '24×7 Pan-India',
  ),
  LegalHelpline(
    name: 'Women Helpline',
    number: '181',
    description:
        'Support for women facing domestic violence, harassment, or distress.',
    availability: '24×7 Pan-India',
  ),
  LegalHelpline(
    name: 'National Consumer Helpline',
    number: '1915',
    description:
        'Grievance redressal for defective goods, unfair trade, and e-commerce.',
    availability: 'Mon–Sun (National)',
  ),
  LegalHelpline(
    name: 'Childline India',
    number: '1098',
    description: 'Emergency assistance for children in need of care and protection.',
    availability: '24×7 Pan-India',
  ),
];
