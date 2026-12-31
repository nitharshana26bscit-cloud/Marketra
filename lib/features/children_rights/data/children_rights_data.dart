import '../../rights/domain/basic_right.dart';
import '../domain/child_right_guide.dart';

/// Curated children's rights legal awareness guides in India with official sources.
const List<ChildRightGuide> kChildrenRightsGuides = [
  ChildRightGuide(
    id: 'right_to_education',
    title: 'Right to Free & Compulsory Education',
    lawRef: 'Article 21A & RTE Act, 2009',
    summary:
        'Every child aged 6 to 14 in India has a fundamental right to free '
        'and compulsory elementary education in a neighbourhood school.',
    keyPoints: [
      'No child can be denied admission for lack of age or transfer proof.',
      'Private unaided schools reserve 25% of entry-level seats for disadvantaged groups.',
      'Physical punishment and mental harassment of students are strictly prohibited.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Ministry of Education (RTE)',
        url: 'https://www.education.gov.in/',
      ),
      OfficialSource(
        label: 'NCPCR Child Rights Portal',
        url: 'https://ncpcr.gov.in/',
      ),
    ],
  ),
  ChildRightGuide(
    id: 'child_labour_protection',
    title: 'Protection Against Child Labour',
    lawRef: 'Child & Adolescent Labour (Prohibition & Regulation) Act',
    summary:
        'Employment of children under 14 years is prohibited in all '
        'occupations, and adolescents (14–18) are barred from hazardous work.',
    keyPoints: [
      'Violations carry strict fines and imprisonment for employers.',
      'Anyone can report suspected child labour on Childline 1098 or PENCIL.',
      'Rescued children are entitled to rehabilitation and schooling.',
    ],
    officialSources: [
      OfficialSource(
        label: 'PENCIL Portal (Labour Dept.)',
        url: 'https://pencil.gov.in/',
      ),
      OfficialSource(
        label: 'Ministry of Labour & Employment',
        url: 'https://labour.gov.in/',
      ),
    ],
  ),
  ChildRightGuide(
    id: 'pocso_protection',
    title: 'Protection from Sexual Offences (POCSO)',
    lawRef: 'POCSO Act, 2012',
    summary:
        'Provides strong legal protection to all children under 18 against '
        'sexual abuse, harassment, and exploitation.',
    keyPoints: [
      'Child-friendly reporting and recording of statements at home or a safe place.',
      'Identity of the child must never be disclosed in media or public records.',
      'Special POCSO courts handle cases expeditiously; report via 1098 or e-Baal Nidan.',
    ],
    officialSources: [
      OfficialSource(
        label: 'e-Baal Nidan (NCPCR)',
        url: 'https://ebaalnidan.nic.in/',
      ),
    ],
  ),
  ChildRightGuide(
    id: 'juvenile_care_protection',
    title: 'Care, Protection & Missing Children',
    lawRef: 'Juvenile Justice (Care & Protection of Children) Act, 2015',
    summary:
        'Ensures care, shelter, and rehabilitation for children in need of '
        'protection and sets child-friendly standards for juveniles.',
    keyPoints: [
      'Child Welfare Committees (CWC) operate in every district for child safety.',
      'Missing or abandoned children can be reported immediately on 1098 or TrackChild.',
      'Legal adoption is regulated transparently through CARA.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Ministry of Women & Child Dev.',
        url: 'https://wcd.gov.in/',
      ),
      OfficialSource(
        label: 'TrackChild Portal',
        url: 'https://trackthemissingchild.gov.in/',
      ),
    ],
  ),
];
