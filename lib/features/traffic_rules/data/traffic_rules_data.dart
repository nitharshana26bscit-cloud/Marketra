import '../../rights/domain/basic_right.dart';
import '../domain/traffic_rule_guide.dart';

/// Curated Indian traffic rules and road safety guides with official sources.
const List<TrafficRuleGuide> kTrafficRulesGuides = [
  TrafficRuleGuide(
    id: 'helmets_seatbelts',
    title: 'Helmets, Seatbelts & Two-Wheeler Safety',
    lawRef: 'Sections 129 & 194B • Motor Vehicles Act, 1988 (Amended 2019)',
    summary:
        'Wearing an ISI-marked helmet on two-wheelers (both rider and pillion) '
        'and seatbelts in four-wheelers is mandatory across India.',
    safetyPoints: [
      'Both the rider and pillion passenger above 4 years must wear a BIS/ISI-certified helmet.',
      'All car occupants—front and rear—must wear seatbelts while the vehicle is moving.',
      'Never use a mobile phone while driving except hands-free navigation mounted safely.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Ministry of Road Transport (MoRTH)',
        url: 'https://morth.nic.in/',
      ),
      OfficialSource(
        label: 'Parivahan Sewa Portal',
        url: 'https://parivahan.gov.in/',
      ),
    ],
  ),
  TrafficRuleGuide(
    id: 'speed_drink_driving',
    title: 'Speed Limits & Zero Drink-Driving',
    lawRef: 'Sections 183 & 185 • Motor Vehicles Act, 1988',
    summary:
        'Driving above posted speed limits or under the influence of alcohol '
        'or drugs endangers lives and carries heavy fines or imprisonment.',
    safetyPoints: [
      'Blood alcohol limit is 30 mg per 100 ml of blood; exceeding it is a punishable offence.',
      'Slow down near schools, hospitals, pedestrian crossings, and intersections.',
      'Always give way to ambulances, fire engines, and emergency vehicles.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Ministry of Road Transport (MoRTH)',
        url: 'https://morth.nic.in/',
      ),
    ],
  ),
  TrafficRuleGuide(
    id: 'documents_echallan',
    title: 'Vehicle Documents & e-Challan',
    lawRef: 'Central Motor Vehicles Rules & IT Act, 2000',
    summary:
        'Drivers must carry a valid Driving Licence, Registration Certificate (RC), '
        'Insurance, and PUC—digital copies in DigiLocker or mParivahan are legally valid.',
    safetyPoints: [
      'Official digital documents in DigiLocker or mParivahan are accepted at par with originals.',
      'Check or pay pending traffic fines only on the official Parivahan e-Challan portal.',
      'Beware of fake WhatsApp/SMS challan links asking for card or UPI details.',
    ],
    officialSources: [
      OfficialSource(
        label: 'Parivahan e-Challan',
        url: 'https://echallan.parivahan.gov.in/',
      ),
      OfficialSource(
        label: 'Parivahan Sewa Portal',
        url: 'https://parivahan.gov.in/',
      ),
    ],
  ),
  TrafficRuleGuide(
    id: 'good_samaritan',
    title: 'Good Samaritan Law & Road Accidents',
    lawRef: 'Section 134A • Motor Vehicles (Amendment) Act, 2019',
    summary:
        'Anyone who helps a road accident victim in good faith is legally '
        'protected from civil or criminal liability and police harassment.',
    safetyPoints: [
      'Good Samaritans cannot be forced to reveal personal details or stay at the hospital.',
      'Call 112 (Emergency) or 1033 (National Highway Helpline) immediately after an accident.',
      'Hospitals must provide emergency medical care without demanding upfront payment.',
    ],
    officialSources: [
      OfficialSource(
        label: 'NHAI Highway Helpline (1033)',
        url: 'https://nhai.gov.in/',
      ),
    ],
  ),
];
