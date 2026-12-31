import 'package:material_ui/material_ui.dart';

import '../domain/legal_topic.dart';

/// Curated Indian legal awareness categories and topics for offline access.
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
        summary:
            'Every person in India is entitled to equality before law and '
            'protection of life and personal liberty except according to '
            'procedure established by law.',
        keyRights: [
          'Article 14 guarantees equality before the law and equal protection.',
          'Article 19 protects freedom of speech, assembly, movement, and profession (subject to reasonable restrictions).',
          'Article 21 protects life, dignity, privacy, and fair trial rights.',
          'Article 32 allows approaching the Supreme Court directly for enforcement of Fundamental Rights.',
        ],
        actionSteps: [
          'Document any violation with dates, official orders, or witness details.',
          'Approach the High Court (Article 226) or Supreme Court (Article 32) via writ petition.',
          'Contact NALSA (15100) if you qualify for free legal aid.',
        ],
        helplineNumber: '15100',
      ),
      LegalTopic(
        id: 'free_legal_aid',
        title: 'Right to Free Legal Aid',
        statuteRef: 'Article 39A & Legal Services Authorities Act, 1987',
        summary:
            'Eligible citizens—including women, children, SC/ST members, '
            'persons with disabilities, and low-income individuals—are entitled '
            'to free legal representation.',
        keyRights: [
          'Free advocate and waiver of court fees in eligible cases.',
          'Available at Taluk, District, State (SLSA), and National (NALSA) levels.',
          'Lok Adalats offer speedy, amicable settlement without court fees.',
        ],
        actionSteps: [
          'Call the NALSA helpline 15100 or visit your District Legal Services Authority (DLSA).',
          'Carry identity proof and income/category eligibility documents.',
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
        summary:
            'Police must register an FIR for cognizable offences regardless of '
            'where the incident occurred. A Zero FIR can be filed at any police station.',
        keyRights: [
          'Right to file a Zero FIR at any police station irrespective of territorial jurisdiction.',
          'Right to receive a free copy of the FIR immediately.',
          'Electronic/e-FIR provisions allow reporting subject to signature within 3 days.',
        ],
        actionSteps: [
          'State clear facts (date, time, location, persons involved) in writing.',
          'If the Station House Officer refuses, send the complaint to the Superintendent of Police (SP).',
          'You may also file a complaint before a Judicial Magistrate.',
        ],
        helplineNumber: '112',
      ),
      LegalTopic(
        id: 'arrest_safeguards',
        title: 'Rights During Arrest & Detention',
        statuteRef: 'Article 22 & Sections 35–48, BNSS 2023',
        summary:
            'Strict procedural safeguards protect individuals from arbitrary '
            'arrest and custodial abuse.',
        keyRights: [
          'Right to be informed of the grounds of arrest immediately.',
          'Right to consult and be defended by a legal practitioner of your choice.',
          'Right to be produced before a Magistrate within 24 hours of arrest.',
          'Women generally cannot be arrested after sunset and before sunrise without prior Magistrate permission in exceptional cases.',
        ],
        actionSteps: [
          'Ask for the arresting officer’s name, designation, and arrest memo.',
          'Inform a family member or friend immediately.',
          'Request medical examination if any injury or coercion occurs.',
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
        summary:
            'Consumers have statutory rights against defective products, '
            'deficient services, misleading advertisements, and e-commerce fraud.',
        keyRights: [
          'Right to safety, information, choice, and redressal.',
          'E-commerce platforms must display seller details, return policies, and grievance officer contacts.',
          'Complaints can be filed in the District Commission where the complainant resides or works.',
        ],
        actionSteps: [
          'Preserve invoices, warranty cards, screenshots, and chat transcripts.',
          'Call the National Consumer Helpline (1915) or register on consumerhelpline.gov.in.',
          'File a formal complaint online via the E-Daakhil portal if unresolved.',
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
        summary:
            'Immediate reporting within the golden hour significantly improves '
            'the chance of freezing defrauded funds.',
        keyRights: [
          'Right to freeze suspicious transactions by reporting immediately on 1930.',
          'Unauthorized electronic banking transactions reported within 3 working days carry limited/zero customer liability under RBI rules.',
          'Identity theft and impersonation are punishable offences under Section 66C & 66D of the IT Act.',
        ],
        actionSteps: [
          'Call 1930 immediately and log the incident at cybercrime.gov.in.',
          'Notify your bank’s fraud desk and obtain a complaint reference number.',
          'Preserve transaction IDs, UTR numbers, and scammer phone/URLs.',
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
        summary:
            'Every workplace with 10 or more employees must constitute an '
            'Internal Committee (IC) to address complaints safely and confidentially.',
        keyRights: [
          'Right to a safe working environment across organized and unorganized sectors.',
          'Identity of the complainant and proceedings must remain strictly confidential.',
          'If an employer has fewer than 10 staff, complaints go to the District Local Committee (LC).',
        ],
        actionSteps: [
          'Submit a written complaint to the Internal Committee within 3 months of the incident (extendable up to 6 months).',
          'You may also use the SHe-Box portal or call Women Helpline 181.',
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
        summary:
            'Any Indian citizen can request information held by public '
            'authorities, promoting transparency and accountability.',
        keyRights: [
          'Public Information Officer (PIO) must reply within 30 days.',
          'If the information concerns life or liberty, the reply must come within 48 hours.',
          'BPL (Below Poverty Line) applicants are exempt from the application fee.',
        ],
        actionSteps: [
          'Draft concise, specific questions addressed to the concerned PIO.',
          'Submit online via rtionline.gov.in (for Central Govt) or by post with ₹10 fee.',
          'If no reply arrives within 30 days, file a First Appeal within the next 30 days.',
        ],
      ),
    ],
  ),
];
