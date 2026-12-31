import '../../rights/domain/basic_right.dart';
import '../domain/complaint_step.dart';

/// Easy-to-follow general steps for preparing and submitting a complaint
/// in India.
const List<ComplaintStep> kComplaintSteps = [
  ComplaintStep(
    stepNumber: 1,
    title: 'Gather Your Proof',
    summary:
        'Collect all documents and digital evidence before writing your '
        'complaint so nothing is missing later.',
    checklist: [
      'Save bills, invoices, order IDs, or bank/UPI transaction receipts.',
      'Take clear screenshots of chats, emails, call logs, or defective items.',
      'Keep copies (never hand over original receipts unless required).',
    ],
  ),
  ComplaintStep(
    stepNumber: 2,
    title: 'Write Down Clear Facts',
    summary:
        'Keep your story short, factual, and in date order—avoid emotional '
        'language so officials can act quickly.',
    checklist: [
      'Mention what happened, when (date & time), and where.',
      'Name the seller, platform, or office involved and the exact amount.',
      'State clearly what resolution you want (refund, replacement, or action).',
    ],
  ),
  ComplaintStep(
    stepNumber: 3,
    title: 'Contact the Seller or Officer First',
    summary:
        'Many issues resolve faster when you send a polite written complaint '
        'to customer support or the Grievance Officer first.',
    checklist: [
      'Send an email or support ticket and ask for a written complaint number.',
      'Give a reasonable deadline (for example, 7–15 days) to reply.',
      'Save their reply—or proof that they did not reply—for escalation.',
    ],
  ),
  ComplaintStep(
    stepNumber: 4,
    title: 'Submit on the Right Official Portal',
    summary:
        'If there is no resolution, file your complaint on the appropriate '
        'Indian government portal or helpline.',
    checklist: [
      'Consumer & marketplace disputes: call 1915 or use consumerhelpline.gov.in / E-Daakhil.',
      'Online or UPI fraud: call 1930 and report at cybercrime.gov.in.',
      'Central government service delays: file on CPGRAMS (pgportal.gov.in).',
    ],
    officialSource: OfficialSource(
      label: 'National Consumer Helpline',
      url: 'https://consumerhelpline.gov.in/',
    ),
  ),
  ComplaintStep(
    stepNumber: 5,
    title: 'Save Your Reference ID & Follow Up',
    summary:
        'Always note your docket or acknowledgement number to track progress '
        'or escalate if needed.',
    checklist: [
      'Download or screenshot the submission receipt with the date.',
      'Log the issue in Marketra’s Disputes tab to track its status.',
      'If a consumer grievance remains unresolved, file a formal case on E-Daakhil.',
    ],
    officialSource: OfficialSource(
      label: 'E-Daakhil Consumer Portal',
      url: 'https://edaakhil.nic.in/',
    ),
  ),
];
