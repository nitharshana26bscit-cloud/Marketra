import '../../rights/domain/basic_right.dart';
import '../domain/consumer_guide.dart';

/// Plain-language Indian consumer rights guides covering customer protection,
/// refunds, returns, and complaints with official references.
const List<ConsumerGuide> kConsumerGuides = [
  ConsumerGuide(
    id: 'customer_protection',
    title: 'Customer Protection',
    summary:
        'Under the Consumer Protection Act, 2019, buyers are protected against '
        'unsafe products, hidden charges, and misleading advertisements.',
    keyPoints: [
      'You have the right to clear information on price, quality, expiry, and seller details.',
      'Sellers cannot force unfair terms or refuse bills/invoices.',
      'Applies to both local shops and online marketplaces.',
    ],
    officialReferences: [
      OfficialSource(
        label: 'Dept. of Consumer Affairs',
        url: 'https://consumeraffairs.nic.in/',
      ),
      OfficialSource(
        label: 'Consumer Protection Act, 2019',
        url: 'https://www.indiacode.nic.in/handle/123456789/15256',
      ),
    ],
  ),
  ConsumerGuide(
    id: 'refunds',
    title: 'Refunds',
    summary:
        'You are entitled to a full refund if a product is defective, damaged, '
        'counterfeit, or if a paid service is not delivered as promised.',
    keyPoints: [
      'Keep your invoice, order ID, and UPI/card transaction receipt.',
      'Online marketplaces cannot charge hidden cancellation fees when the fault is the seller’s.',
      'If a bank/UPI payment fails and money is debited, report it to your bank immediately.',
    ],
    officialReferences: [
      OfficialSource(
        label: 'E-Commerce Rules (Consumer Affairs)',
        url: 'https://consumeraffairs.nic.in/',
      ),
    ],
  ),
  ConsumerGuide(
    id: 'returns',
    title: 'Returns & Replacements',
    summary:
        'E-commerce platforms must clearly show their return and replacement '
        'rules before you buy, and cannot refuse returns for wrong or faulty items.',
    keyPoints: [
      'Record an unboxing video for high-value deliveries as proof.',
      'Every online marketplace must display a Grievance Officer name and contact.',
      'No-return policies do not protect sellers who ship defective or fake goods.',
    ],
    officialReferences: [
      OfficialSource(
        label: 'National Consumer Helpline',
        url: 'https://consumerhelpline.gov.in/',
      ),
    ],
  ),
  ConsumerGuide(
    id: 'complaints',
    title: 'Filing Complaints',
    summary:
        'If a seller ignores your request, you can escalate for free through '
        'government portals or file a formal consumer case online.',
    keyPoints: [
      'Step 1: Message the seller/platform Grievance Officer in writing.',
      'Step 2: Call 1915 or log a grievance at consumerhelpline.gov.in.',
      'Step 3: File a formal complaint in your local District Commission via E-Daakhil.',
    ],
    officialReferences: [
      OfficialSource(
        label: 'E-Daakhil Portal',
        url: 'https://edaakhil.nic.in/',
      ),
      OfficialSource(
        label: 'National Consumer Helpline (1915)',
        url: 'https://consumerhelpline.gov.in/',
      ),
    ],
  ),
];
