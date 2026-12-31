import 'package:material_ui/material_ui.dart';

import '../domain/basic_right.dart';
import '../domain/legal_topic.dart';

/// Curated Indian legal awareness categories and topics in plain English,
/// each labeled with its jurisdiction and official government source.
const List<LegalCategory> kLegalCategories = [
  LegalCategory(
    id: 'fundamental_rights',
    title: 'Fundamental Rights',
    subtitle: 'Constitution of India (Part III)',
    icon: Icons.account_balance_rounded,
    accentColor: Color(0xFF1E40AF),
    topics: [
      LegalTopic(
        id: 'equality_liberty',
        title: 'Right to Equality & Personal Liberty',
        statuteRef: 'Articles 14, 19 & 21, Constitution of India',
        jurisdiction: 'Central • All of India (Supreme & High Courts)',
        officialSource: OfficialSource(
          label: 'Constitution of India (Legislative Dept.)',
          url: 'https://legislative.gov.in/constitution-of-india/',
        ),
        summary:
            'In plain terms, the law treats everyone equally and protects your '
            'life, privacy, and freedom. No authority can detain you or take '
            'away your liberty without following a fair legal process.',
        keyRights: [
          'Article 14 guarantees equal treatment before the law for every person.',
          'Article 19 protects free speech, peaceful assembly, movement, and choosing a profession.',
          'Article 21 protects life, dignity, privacy, and a fair trial.',
          'Article 32 lets you approach the Supreme Court directly if these rights are violated.',
        ],
        actionSteps: [
          'Write down what happened with dates, official orders, and witness names.',
          'Approach the High Court (Article 226) or Supreme Court (Article 32) through a writ petition.',
          'Call NALSA (15100) if you need free legal representation.',
        ],
        helplineNumber: '15100',
      ),
      LegalTopic(
        id: 'free_legal_aid',
        title: 'Right to Free Legal Aid',
        statuteRef: 'Article 39A & Legal Services Authorities Act, 1987',
        jurisdiction: 'Central • Pan-India (NALSA / SLSA / DLSA)',
        officialSource: OfficialSource(
          label: 'National Legal Services Authority (NALSA)',
          url: 'https://nalsa.gov.in/',
        ),
        summary:
            'If you cannot afford a lawyer, the government must provide one '
            'for free. Women, children, SC/ST citizens, persons with '
            'disabilities, and low-income earners are automatically eligible.',
        keyRights: [
          'Free advocate and waiver of court fees in eligible cases.',
          'Available at Taluk, District, State (SLSA), and National (NALSA) levels.',
          'Lok Adalats help settle disputes quickly and amicably without court fees.',
        ],
        actionSteps: [
          'Call the NALSA helpline 15100 or visit your District Legal Services Authority (DLSA).',
          'Carry identity proof and income or category eligibility documents.',
        ],
        helplineNumber: '15100',
      ),
    ],
  ),
  LegalCategory(
    id: 'police_arrest',
    title: 'Police & Arrest Rights',
    subtitle: 'BNSS 2023 & Constitutional Safeguards',
    icon: Icons.gavel_rounded,
    accentColor: Color(0xFF991B1B),
    topics: [
      LegalTopic(
        id: 'zero_fir',
        title: 'Filing an FIR & Zero FIR',
        statuteRef: 'Section 173, Bharatiya Nagarik Suraksha Sanhita (BNSS), 2023',
        jurisdiction: 'Central • All of India (Police Stations & Magistrates)',
        officialSource: OfficialSource(
          label: 'Ministry of Home Affairs (Criminal Laws)',
          url: 'https://www.mha.gov.in/',
        ),
        summary:
            'For serious (cognizable) crimes, police must register your FIR. '
            'Even if the incident happened in another city or area, you can '
            'file a Zero FIR at the nearest police station.',
        keyRights: [
          'Right to file a Zero FIR at any police station regardless of location.',
          'Right to receive a free copy of the FIR immediately.',
          'Electronic/e-FIRs can be submitted online and signed within 3 days.',
        ],
        actionSteps: [
          'Write down clear facts: date, time, place, and who was involved.',
          'If the police officer refuses to file it, send the complaint to the Superintendent of Police (SP).',
          'You may also file a complaint directly before a Judicial Magistrate.',
        ],
        helplineNumber: '112',
      ),
      LegalTopic(
        id: 'arrest_safeguards',
        title: 'Rights During Arrest & Detention',
        statuteRef: 'Article 22 & Sections 35–48, BNSS 2023',
        jurisdiction: 'Central • All of India',
        officialSource: OfficialSource(
          label: 'India Code (BNSS, 2023)',
          url: 'https://www.indiacode.nic.in/',
        ),
        summary:
            'Police must follow strict rules when arresting someone. You have '
            'the right to know why you are being arrested, speak to a lawyer, '
            'and appear before a Magistrate within 24 hours.',
        keyRights: [
          'Right to be told the reason for arrest immediately.',
          'Right to consult and be defended by a lawyer of your choice.',
          'Right to be produced before a Magistrate within 24 hours of arrest.',
          'Women generally cannot be arrested between sunset and sunrise without prior Magistrate permission.',
        ],
        actionSteps: [
          'Ask for the arresting officer’s name, rank, and written arrest memo.',
          'Inform a family member or friend immediately.',
          'Request a medical examination if there is any injury or coercion.',
        ],
        helplineNumber: '112',
      ),
    ],
  ),
  LegalCategory(
    id: 'consumer_rights',
    title: 'Consumer Protection',
    subtitle: 'Consumer Protection Act, 2019',
    icon: Icons.shopping_bag_rounded,
    accentColor: Color(0xFF047857),
    topics: [
      LegalTopic(
        id: 'defective_goods',
        title: 'Defective Goods & Unfair Trade',
        statuteRef: 'Consumer Protection Act, 2019',
        jurisdiction: 'Central • Pan-India (District / State / National Commissions)',
        officialSource: OfficialSource(
          label: 'Department of Consumer Affairs',
          url: 'https://consumeraffairs.nic.in/',
        ),
        summary:
            'If a product is faulty, a service is poor, or an online seller '
            'refuses a valid refund, the law lets you demand a repair, '
            'replacement, or refund without hiring an expensive lawyer.',
        keyRights: [
          'Right to safety, honest pricing, clear choices, and fair redressal.',
          'E-commerce sites must show seller details, return rules, and a Grievance Officer contact.',
          'You can file a consumer case in the District Commission where you live or work.',
        ],
        actionSteps: [
          'Save bills, warranty cards, order screenshots, and support chats.',
          'Call 1915 or log a complaint on consumerhelpline.gov.in.',
          'If unresolved, file a formal case online on the E-Daakhil portal.',
        ],
        helplineNumber: '1915',
      ),
    ],
  ),
  LegalCategory(
    id: 'cyber_law',
    title: 'Cyber & Digital Rights',
    subtitle: 'IT Act, 2000 & Financial Fraud',
    icon: Icons.security_rounded,
    accentColor: Color(0xFF6D28D9),
    topics: [
      LegalTopic(
        id: 'upi_cyber_fraud',
        title: 'UPI Scam & Online Financial Fraud',
        statuteRef: 'Information Technology Act, 2000 & RBI Zero-Liability Guidelines',
        jurisdiction: 'Central • All of India (Cyber Cells & RBI)',
        officialSource: OfficialSource(
          label: 'National Cyber Crime Reporting Portal',
          url: 'https://cybercrime.gov.in/',
        ),
        summary:
            'Online scams, fake links, and identity theft are crimes under '
            'Indian law. Reporting fraud immediately on 1930 helps freeze '
            'stolen money before scammers withdraw it.',
        keyRights: [
          'Right to freeze suspicious transfers by calling 1930 right away.',
          'Unauthorized bank/UPI debits reported within 3 working days carry zero or limited customer liability.',
          'Identity theft and online impersonation are punishable under Sections 66C & 66D of the IT Act.',
        ],
        actionSteps: [
          'Call 1930 immediately and submit details on cybercrime.gov.in.',
          'Alert your bank’s fraud desk and keep the complaint reference number.',
          'Save transaction IDs, UTR numbers, and scammer phone numbers or links.',
        ],
        helplineNumber: '1930',
      ),
    ],
  ),
  LegalCategory(
    id: 'women_workplace',
    title: 'Women & Workplace',
    subtitle: 'POSH Act 2013 & Domestic Safety',
    icon: Icons.shield_rounded,
    accentColor: Color(0xFFBE185D),
    topics: [
      LegalTopic(
        id: 'posh_act',
        title: 'Workplace Sexual Harassment (POSH)',
        statuteRef: 'Sexual Harassment of Women at Workplace Act, 2013',
        jurisdiction: 'Central • Pan-India (Workplace IC / District LC)',
        officialSource: OfficialSource(
          label: 'SHe-Box Portal (Ministry of WCD)',
          url: 'https://shebox.wcd.gov.in/',
        ),
        summary:
            'Every workplace in India with 10 or more staff must have an '
            'Internal Committee to investigate harassment complaints safely '
            'and privately.',
        keyRights: [
          'Right to a safe workplace across both organized and unorganized jobs.',
          'Your identity and complaint details must be kept strictly confidential.',
          'Smaller offices (under 10 staff) are covered by the District Local Committee.',
        ],
        actionSteps: [
          'Submit a written complaint to the Internal Committee within 3 months (extendable to 6 months).',
          'You can also file online via SHe-Box or call Women Helpline 181.',
        ],
        helplineNumber: '181',
      ),
    ],
  ),
  LegalCategory(
    id: 'rti_act',
    title: 'Right to Information',
    subtitle: 'RTI Act, 2005 — Public Transparency',
    icon: Icons.description_rounded,
    accentColor: Color(0xFFB45309),
    topics: [
      LegalTopic(
        id: 'filing_rti',
        title: 'How to File an RTI Application',
        statuteRef: 'Sections 6 & 7, Right to Information Act, 2005',
        jurisdiction: 'Central & State • Public Authorities across India',
        officialSource: OfficialSource(
          label: 'RTI Online Portal (DoPT)',
          url: 'https://rtionline.gov.in/',
        ),
        summary:
            'Any Indian citizen can ask government departments for official '
            'records, status updates, or public spending details for a small '
            '₹10 fee.',
        keyRights: [
          'The Public Information Officer (PIO) must reply within 30 days.',
          'If the request involves life or liberty, the reply must arrive within 48 hours.',
          'Below Poverty Line (BPL) applicants pay no fee.',
        ],
        actionSteps: [
          'Write short, specific questions for the concerned Public Information Officer.',
          'Apply online at rtionline.gov.in (Central Govt) or by post with ₹10.',
          'If there is no reply in 30 days, file a First Appeal within the next 30 days.',
        ],
      ),
    ],
  ),
];
