import '../../rights/domain/basic_right.dart';
import '../domain/cyber_safety_guide.dart';

/// Practical online safety tips and general cybercrime awareness in India.
const List<CyberSafetyGuide> kCyberSafetyGuides = [
  CyberSafetyGuide(
    id: 'upi_payment_safety',
    title: 'UPI & Online Payment Safety',
    lawRef: 'IT Act, 2000 & RBI Zero-Liability Rules',
    summary:
        'You never need to enter your UPI PIN or scan a QR code to receive '
        'money. Scammers often use fake collect requests and screen-sharing apps.',
    safetyTips: [
      'Never share OTPs, UPI PINs, CVV, or bank passwords with anyone—even callers claiming to be bank staff.',
      'Decline unknown UPI "Collect" requests and avoid installing remote screen-sharing apps.',
      'Enable SMS/email transaction alerts and set daily UPI/card spending limits.',
    ],
    officialSources: [
      OfficialSource(
        label: 'National Cyber Crime Portal',
        url: 'https://cybercrime.gov.in/',
      ),
      OfficialSource(
        label: 'RBI Sachet / Awareness',
        url: 'https://www.rbi.org.in/',
      ),
    ],
  ),
  CyberSafetyGuide(
    id: 'phishing_fake_links',
    title: 'Phishing, Fake Links & KYC Scams',
    lawRef: 'Section 66C & 66D • IT Act, 2000',
    summary:
        'Fraudulent SMS, WhatsApp messages, and look-alike websites try to '
        'trick users into entering login credentials or paying fake fees.',
    safetyTips: [
      'Check the domain carefully before logging in; official Indian portals use .gov.in or .nic.in.',
      'Ignore urgent threats claiming your SIM, electricity, or bank KYC will be blocked today.',
      'Use Sanchar Saathi (Chakshu) to report suspected fraud calls and SMS.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Sanchar Saathi (Chakshu)',
        url: 'https://sancharsaathi.gov.in/',
      ),
      OfficialSource(
        label: 'CERT-In Security Advisories',
        url: 'https://www.cert-in.org.in/',
      ),
    ],
  ),
  CyberSafetyGuide(
    id: 'identity_social_safety',
    title: 'Passwords, Social Media & Privacy',
    lawRef: 'Sections 66E & 67 • IT Act, 2000',
    summary:
        'Strong account hygiene protects against account takeovers, '
        'impersonation, and non-consensual sharing of personal images.',
    safetyTips: [
      'Use unique passwords and turn on Two-Factor Authentication (2FA) on email, banking, and social apps.',
      'Keep social profiles private and avoid posting Aadhaar, PAN, boarding passes, or home addresses.',
      'If someone creates a fake profile or threatens you online, save screenshots and URLs as evidence.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Cyber Swachhta Kendra',
        url: 'https://www.csk.gov.in/',
      ),
    ],
  ),
  CyberSafetyGuide(
    id: 'reporting_cybercrime',
    title: 'Reporting Cybercrime (Golden Hour)',
    lawRef: 'Helpline 1930 & cybercrime.gov.in',
    summary:
        'Fast reporting within the first few hours gives banks and police the '
        'best chance to freeze stolen funds before they are withdrawn.',
    safetyTips: [
      'Call 1930 immediately for any online financial fraud and note the acknowledgement number.',
      'File a detailed complaint on cybercrime.gov.in with transaction IDs, UTRs, and screenshots.',
      'Inform your bank’s fraud desk in writing within 3 working days for unauthorized transactions.',
    ],
    officialSources: [
      OfficialSource(
        label: 'National Cyber Crime Portal',
        url: 'https://cybercrime.gov.in/',
      ),
    ],
  ),
];
