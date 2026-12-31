import '../../rights/domain/basic_right.dart';
import '../domain/women_right_guide.dart';

/// Curated women's rights legal awareness guides in India with official sources.
const List<WomenRightGuide> kWomenRightsGuides = [
  WomenRightGuide(
    id: 'constitutional_guarantees',
    title: 'Constitutional Guarantees',
    lawRef: 'Articles 14, 15, 21 & 39 • Constitution of India',
    summary:
        'The Constitution guarantees equality to every person and expressly '
        'allows the state to make special provisions for women and children.',
    keyPoints: [
      'Article 14 gives equality before the law and equal protection of the laws.',
      'Article 15(1) bars discrimination on grounds including sex, while Article 15(3) permits special laws and schemes for women.',
      'Article 21 protects life, dignity, and personal liberty; Article 39 directs equal livelihood and equal pay for equal work.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Constitution of India (Legislative Dept.)',
        url: 'https://legislative.gov.in/constitution-of-india/',
      ),
      OfficialSource(
        label: 'National Commission for Women',
        url: 'https://www.ncw.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'domestic_violence',
    title: 'Protection Against Domestic Violence',
    lawRef: 'Protection of Women from Domestic Violence Act, 2005',
    summary:
        'Protects women from physical, emotional, verbal, sexual, and '
        'economic abuse within a domestic relationship.',
    keyPoints: [
      'Right to reside in the shared household without unlawful eviction.',
      'Magistrates can grant protection, residence, and monetary relief orders.',
      'Free support is available via One Stop Centres (Sakhi) and Women Helpline 181.',
    ],
    officialSources: [
      OfficialSource(
        label: 'National Commission for Women',
        url: 'https://www.ncw.gov.in/',
      ),
      OfficialSource(
        label: 'Ministry of Women & Child Dev.',
        url: 'https://wcd.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'workplace_posh',
    title: 'Workplace Safety & Harassment (POSH)',
    lawRef: 'POSH Act, 2013',
    summary:
        'Guarantees a safe, harassment-free workplace for women across '
        'organized and unorganized sectors.',
    keyPoints: [
      'Organizations with 10+ staff must form an Internal Committee (IC).',
      'Smaller workplaces are covered by the District Local Committee (LC).',
      'Complainant identity and inquiry details must stay strictly confidential.',
    ],
    officialSources: [
      OfficialSource(
        label: 'SHe-Box Portal (WCD)',
        url: 'https://shebox.wcd.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'dowry_matrimonial',
    title: 'Dowry & Matrimonial Harassment',
    lawRef: 'Dowry Prohibition Act, 1961 & PWDVA, 2005',
    summary:
        'Demanding, giving, or taking dowry is a criminal offence, and '
        'harassment or cruelty for dowry can be reported to the police, the '
        'National Commission for Women, and the courts.',
    keyPoints: [
      'A direct or indirect demand for dowry is punishable even if no dowry was ultimately paid.',
      'Preserve evidence such as messages, call recordings, emails, witness names, and records of gifts or payments.',
      'You can file a police complaint, approach the NCW, or seek protection, residence, and monetary orders under the Domestic Violence Act.',
    ],
    officialSources: [
      OfficialSource(
        label: 'National Commission for Women',
        url: 'https://www.ncw.gov.in/',
      ),
      OfficialSource(
        label: 'India Code (Central Acts)',
        url: 'https://www.indiacode.nic.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'cyber_harassment',
    title: 'Cyber Harassment, Stalking & Online Abuse',
    lawRef: 'IT Act, 2000 & BNS, 2023',
    summary:
        'Online stalking, threats, blackmail, non-consensual intimate images, '
        'and persistent abusive messages or calls are punishable offences.',
    keyPoints: [
      'Do not delete evidence: screenshot profiles, messages, and URLs and note dates and times before blocking the sender.',
      'Report cybercrime online at cybercrime.gov.in or call 1930; call 112 immediately if you are in danger.',
      'You can also complain to the NCW and ask platforms to remove non-consensual intimate content.',
    ],
    officialSources: [
      OfficialSource(
        label: 'National Cyber Crime Reporting Portal',
        url: 'https://cybercrime.gov.in/',
      ),
      OfficialSource(
        label: 'National Commission for Women',
        url: 'https://www.ncw.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'arrest_police_safeguards',
    title: 'Police & Arrest Safeguards',
    lawRef: 'BNSS, 2023 & Article 39A',
    summary:
        'Special procedural protections apply when women report crimes or '
        'interact with police.',
    keyPoints: [
      'Women generally cannot be arrested after sunset and before sunrise without Magistrate permission.',
      'Statements and searches of women should be conducted by a woman officer.',
      'Women are entitled to free legal aid through NALSA (15100) regardless of income.',
    ],
    officialSources: [
      OfficialSource(
        label: 'NALSA Free Legal Aid',
        url: 'https://nalsa.gov.in/',
      ),
      OfficialSource(
        label: 'Ministry of Home Affairs',
        url: 'https://www.mha.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'maternity_equal_pay',
    title: 'Maternity & Equal Pay Rights',
    lawRef: 'Maternity Benefit Act & Code on Wages',
    summary:
        'Working women are entitled to paid maternity leave and equal '
        'remuneration for work of equal value.',
    keyPoints: [
      'Eligible employees receive up to 26 weeks of paid maternity leave.',
      'Employers cannot dismiss a woman because she is on maternity leave.',
      'No wage discrimination is permitted on grounds of gender.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Ministry of Labour & Employment',
        url: 'https://labour.gov.in/',
      ),
    ],
  ),
  WomenRightGuide(
    id: 'property_inheritance',
    title: 'Property & Inheritance Rights',
    lawRef: 'Hindu Succession Act, 1956 (2005 Amendment)',
    summary:
        'Under Hindu law, daughters have equal rights with sons in joint family '
        'property, and every woman can own, inherit, and manage property in her '
        'own name.',
    keyPoints: [
      'The 2005 amendment made daughters coparceners by birth, with equal shares and responsibilities in Hindu joint family property.',
      'Property a woman earns or inherits is her own; she may sell, gift, or will it as she chooses.',
      'Inheritance under Muslim, Christian, Parsi, and other personal laws differs — check the applicable law or ask NALSA for free advice.',
    ],
    officialSources: [
      OfficialSource(
        label: 'India Code (Central Acts)',
        url: 'https://www.indiacode.nic.in/',
      ),
      OfficialSource(
        label: 'NALSA Free Legal Aid',
        url: 'https://nalsa.gov.in/',
      ),
    ],
  ),
];
