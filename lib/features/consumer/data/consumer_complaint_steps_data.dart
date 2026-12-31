import '../../rights/domain/basic_right.dart';

/// A step in filing a formal consumer complaint in India, including official
/// sources and when the process may vary.
class ConsumerComplaintStep {
  const ConsumerComplaintStep({
    required this.stepNumber,
    required this.title,
    required this.summary,
    required this.details,
    required this.whenItVaries,
    required this.officialSources,
  });

  final int stepNumber;
  final String title;
  final String summary;
  final List<String> details;
  final String whenItVaries;
  final List<OfficialSource> officialSources;
}

/// Current step-by-step guidance for filing consumer complaints in India
/// under the Consumer Protection Act, 2019.
const List<ConsumerComplaintStep> kConsumerComplaintSteps = [
  ConsumerComplaintStep(
    stepNumber: 1,
    title: 'Send Written Notice to Seller / Platform',
    summary:
        'Before approaching a government portal, notify the seller or '
        'e-commerce platform in writing and give them a chance to resolve it.',
    details: [
      'Include your order/invoice number, date of purchase, defect details, and requested remedy (refund, replacement, or repair).',
      'For online marketplaces, escalate to the platform’s Grievance Officer—mandatory under the Consumer Protection (E-Commerce) Rules, 2020.',
    ],
    whenItVaries:
        'For urgent safety hazards, perishable goods, or suspected fraud, you '
        'do not need to wait weeks—document the refusal and escalate sooner.',
    officialSources: [
      OfficialSource(
        label: 'Dept. of Consumer Affairs',
        url: 'https://consumeraffairs.nic.in/',
      ),
    ],
  ),
  ConsumerComplaintStep(
    stepNumber: 2,
    title: 'Register on National Consumer Helpline (1915 / INGRAM)',
    summary:
        'Log a pre-litigation grievance for free so the government helpline '
        'can mediate with the company.',
    details: [
      'Call 1915 (toll-free) or submit online at consumerhelpline.gov.in with your invoice and complaint summary.',
      'You will receive a docket number to track the company’s response.',
    ],
    whenItVaries:
        'Sector-specific complaints may be routed to dedicated regulators: '
        'banking/UPI to RBI Ombudsman, telecom to TRAI, insurance to IRDAI, or '
        'housing to your State RERA.',
    officialSources: [
      OfficialSource(
        label: 'National Consumer Helpline (1915)',
        url: 'https://consumerhelpline.gov.in/',
      ),
    ],
  ),
  ConsumerComplaintStep(
    stepNumber: 3,
    title: 'Identify the Correct Consumer Commission',
    summary:
        'If mediation fails, file a formal legal complaint in the Consumer '
        'Disputes Redressal Commission based on the value paid for goods/services.',
    details: [
      'District Commission: value of goods or services paid does not exceed ₹50 lakh.',
      'State Commission: value paid is above ₹50 lakh and up to ₹2 crore.',
      'National Commission (NCDRC): value paid exceeds ₹2 crore.',
    ],
    whenItVaries:
        'Jurisdiction is based on the amount actually paid as consideration—not '
        'the compensation claimed—and you may file where you reside, work, or '
        'where the seller operates.',
    officialSources: [
      OfficialSource(
        label: 'NCDRC Official Portal',
        url: 'https://ncdrc.nic.in/',
      ),
      OfficialSource(
        label: 'Consumer Protection Act, 2019',
        url: 'https://www.indiacode.nic.in/handle/123456789/15256',
      ),
    ],
  ),
  ConsumerComplaintStep(
    stepNumber: 4,
    title: 'File Online via E-Daakhil (or e-Jagriti)',
    summary:
        'Submit your complaint, affidavit, and supporting proof digitally '
        'without needing to visit the commission in person.',
    details: [
      'Register on edaakhil.nic.in, upload your complaint, index, memo of parties, and supporting bills/chats.',
      'Pay the prescribed court fee online (no fee for claims up to ₹5 lakh in District Commissions).',
    ],
    whenItVaries:
        'Portal rollout and fee slabs can vary slightly as states transition '
        'from E-Daakhil to the unified e-Jagriti system, and some commissions '
        'still accept physical filing at the filing counter.',
    officialSources: [
      OfficialSource(
        label: 'E-Daakhil Filing Portal',
        url: 'https://edaakhil.nic.in/',
      ),
    ],
  ),
  ConsumerComplaintStep(
    stepNumber: 5,
    title: 'Attend Hearing, Mediation & Track Orders',
    summary:
        'Follow your case status, participate in court-referred mediation if '
        'offered, and track orders online.',
    details: [
      'You can argue your own case in person or via video conferencing without hiring an advocate.',
      'Check cause lists and daily orders online through the official Confonet / NCDRC portals.',
    ],
    whenItVaries:
        'Video-conferencing availability, mediation schedules, and limitation '
        'condonation (normally 2 years from the cause of action) depend on the '
        'specific District or State Commission.',
    officialSources: [
      OfficialSource(
        label: 'NCDRC / Confonet Case Status',
        url: 'https://ncdrc.nic.in/',
      ),
    ],
  ),
];
