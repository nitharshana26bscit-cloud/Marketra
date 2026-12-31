import '../domain/basic_right.dart';

/// Short, easy-to-understand basic rights in India with official `.gov.in`
/// and `.nic.in` source links.
const List<BasicRight> kBasicRights = [
  BasicRight(
    id: 'equality_liberty',
    title: 'Equality & Personal Liberty',
    lawRef: 'Articles 14, 19 & 21 • Constitution of India',
    explanation:
        'Every person is equal before the law. No one can take away your life '
        'or freedom except through a fair legal process.',
    sources: [
      OfficialSource(
        label: 'Constitution of India (Legislative Dept.)',
        url: 'https://legislative.gov.in/constitution-of-india/',
      ),
      OfficialSource(
        label: 'NALSA Free Legal Aid',
        url: 'https://nalsa.gov.in/',
      ),
    ],
  ),
  BasicRight(
    id: 'zero_fir',
    title: 'Right to File a Zero FIR',
    lawRef: 'Section 173 • BNSS, 2023',
    explanation:
        'You can report a serious crime at any police station in India, even if '
        'it happened in another area, and get a free copy of the FIR.',
    sources: [
      OfficialSource(
        label: 'Ministry of Home Affairs',
        url: 'https://www.mha.gov.in/',
      ),
    ],
  ),
  BasicRight(
    id: 'consumer_redressal',
    title: 'Fair Deal & Refunds',
    lawRef: 'Consumer Protection Act, 2019',
    explanation:
        'If a seller or marketplace delivers defective goods or refuses a '
        'valid refund, you can file a complaint online from your home district.',
    sources: [
      OfficialSource(
        label: 'National Consumer Helpline',
        url: 'https://consumerhelpline.gov.in/',
      ),
      OfficialSource(
        label: 'E-Daakhil Consumer Portal',
        url: 'https://edaakhil.nic.in/',
      ),
    ],
  ),
  BasicRight(
    id: 'right_to_information',
    title: 'Right to Information (RTI)',
    lawRef: 'RTI Act, 2005',
    explanation:
        'Any Indian citizen can ask government offices for public records and '
        'receive a reply within 30 days (or 48 hours for life or liberty).',
    sources: [
      OfficialSource(
        label: 'RTI Online Portal',
        url: 'https://rtionline.gov.in/',
      ),
    ],
  ),
  BasicRight(
    id: 'cyber_safety',
    title: 'Protection Against Cyber Fraud',
    lawRef: 'IT Act, 2000 & RBI Guidelines',
    explanation:
        'Reporting UPI or online banking fraud immediately on 1930 helps freeze '
        'stolen funds and limits your liability when reported promptly.',
    sources: [
      OfficialSource(
        label: 'National Cyber Crime Portal',
        url: 'https://cybercrime.gov.in/',
      ),
    ],
  ),
  BasicRight(
    id: 'safe_workplace',
    title: 'Safe Workplace for Women',
    lawRef: 'POSH Act, 2013',
    explanation:
        'Women have the right to a harassment-free workplace. Offices with 10+ '
        'staff must have an Internal Committee to handle complaints confidentially.',
    sources: [
      OfficialSource(
        label: 'SHe-Box Portal (WCD)',
        url: 'https://shebox.wcd.gov.in/',
      ),
    ],
  ),
];
