import '../domain/faq_item.dart';

/// Common citizen FAQs on Indian laws, rights, and dispute resolution.
const List<FaqItem> kLegalFaqs = [
  FaqItem(
    id: 'faq_zero_fir',
    category: 'Police & Arrest Rights',
    question: 'Can police refuse my FIR because the incident happened elsewhere?',
    answer:
        'No. Under Section 173 of BNSS 2023, any police station must register '
        'a Zero FIR for cognizable offences and transfer it to the concerned station.',
  ),
  FaqItem(
    id: 'faq_rti_fee',
    category: 'Right to Information',
    question: 'How much does it cost to file an RTI application?',
    answer:
        'The standard Central Government RTI fee is ₹10. Applicants below '
        'the poverty line (BPL) are completely exempt from paying the fee.',
  ),
  FaqItem(
    id: 'faq_consumer_refund',
    category: 'Consumer Rights',
    question: 'What if an online seller refuses a refund for a defective product?',
    answer:
        'Save your invoice and photos, contact the platform Grievance Officer, '
        'call 1915 (National Consumer Helpline), or file on E-Daakhil.',
  ),
  FaqItem(
    id: 'faq_upi_fraud',
    category: 'Cyber Safety',
    question: 'What should I do first if money is stolen via a UPI scam?',
    answer:
        'Call 1930 immediately within the golden hour and report the transaction '
        'on cybercrime.gov.in so banks can freeze the receiving account.',
  ),
  FaqItem(
    id: 'faq_good_samaritan',
    category: 'Traffic Rules',
    question: 'Will police harass me if I help a road accident victim?',
    answer:
        'No. Under Section 134A of the Motor Vehicles Act, Good Samaritans are '
        'legally protected from civil or criminal liability and forced questioning.',
  ),
];
