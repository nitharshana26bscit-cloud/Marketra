import '../domain/basic_right.dart';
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
    reference: OfficialSource(
      label: 'Ministry of Home Affairs',
      url: 'https://www.mha.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_rti_fee',
    category: 'Right to Information',
    question: 'How much does it cost to file an RTI application?',
    answer:
        'The standard Central Government RTI fee is ₹10. Applicants below '
        'the poverty line (BPL) are completely exempt from the fee.',
    reference: OfficialSource(
      label: 'RTI Online Portal',
      url: 'https://rtionline.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_consumer_refund',
    category: 'Consumer Rights',
    question: 'What if an online seller refuses a refund for a defective product?',
    answer:
        'Save your invoice and photos, contact the platform Grievance Officer, '
        'call 1915 (National Consumer Helpline), or file on E-Daakhil.',
    reference: OfficialSource(
      label: 'National Consumer Helpline',
      url: 'https://consumerhelpline.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_upi_fraud',
    category: 'Cyber Safety',
    question: 'What should I do first if money is stolen via a UPI scam?',
    answer:
        'Call 1930 immediately within the golden hour and report the transaction '
        'on cybercrime.gov.in so banks can freeze the receiving account.',
    reference: OfficialSource(
      label: 'National Cyber Crime Portal',
      url: 'https://cybercrime.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_posh_workplace',
    category: "Women's Rights",
    question: 'Where can a woman report workplace sexual harassment?',
    answer:
        'File a written complaint with your office Internal Committee (10+ staff), '
        'the District Local Committee (smaller offices), or online via SHe-Box.',
    reference: OfficialSource(
      label: 'SHe-Box Portal (WCD)',
      url: 'https://shebox.wcd.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_rte_school',
    category: "Children's Rights",
    question: 'Can a school deny admission to a child for missing documents?',
    answer:
        'No. Under the RTE Act, 2009, children aged 6–14 cannot be denied '
        'elementary school admission for lack of age or transfer proof.',
    reference: OfficialSource(
      label: 'NCPCR Child Rights Portal',
      url: 'https://ncpcr.gov.in/',
    ),
  ),
  FaqItem(
    id: 'faq_good_samaritan',
    category: 'Traffic Rules',
    question: 'Will police harass me if I help a road accident victim?',
    answer:
        'No. Under Section 134A of the Motor Vehicles Act, Good Samaritans are '
        'legally protected from civil or criminal liability and forced questioning.',
    reference: OfficialSource(
      label: 'Ministry of Road Transport (MoRTH)',
      url: 'https://morth.nic.in/',
    ),
  ),
];
