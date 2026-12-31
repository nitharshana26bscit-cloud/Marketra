import '../../features/rights/domain/legal_topic.dart';

/// Valid UTF-8 Tamil content translations keyed by item ID.
class TamilContent {
  TamilContent._();

  static const Map<String, String> _categoryTitles = {
    'fundamental_rights': 'அடிப்படை உரிமைகள்',
    'police_arrest': 'காவல்துறை & கைது உரிமைகள்',
    'consumer_rights': 'நுகர்வோர் பாதுகாப்பு',
    'cyber_law': 'இணையம் & டிஜிட்டல் உரிமைகள்',
    'women_workplace': 'பெண்கள் & பணியிடம்',
    'rti_act': 'தகவல் அறியும் உரிமை',
  };

  static const Map<String, String> _categorySubtitles = {
    'fundamental_rights': 'இந்திய அரசியலமைப்பு (பகுதி III)',
    'police_arrest': 'BNSS 2023 & அரசியலமைப்பு பாதுகாப்புகள்',
    'consumer_rights': 'நுகர்வோர் பாதுகாப்பு சட்டம், 2019',
    'cyber_law': 'தகவல் தொழில்நுட்ப சட்டம், 2000 & நிதி மோசடி',
    'women_workplace': 'POSH சட்டம் 2013 & குடும்ப பாதுகாப்பு',
    'rti_act': 'RTI சட்டம், 2005 — பொது வெளிப்படைத்தன்மை',
  };

  static const Map<String, String> _topicTitles = {
    'equality_liberty': 'சமத்துவம் & தனிநபர் சுதந்திர உரிமை',
    'free_legal_aid': 'இலவச சட்ட உதவி பெறும் உரிமை',
    'zero_fir': 'FIR & ஜீரோ FIR பதிவு செய்தல்',
    'arrest_safeguards': 'கைது & காவலின் போது உள்ள உரிமைகள்',
    'defective_goods': 'குறைபாடுள்ள பொருட்கள் & நியாயமற்ற வர்த்தகம்',
    'upi_cyber_fraud': 'UPI மோசடி & ஆன்லைன் நிதி மோசடி',
    'posh_act': 'பணியிட பாலியல் துன்புறுத்தல் (POSH)',
    'filing_rti': 'RTI விண்ணப்பம் தாக்கல் செய்வது எப்படி',
  };

  static const Map<String, String> _topicSummaries = {
    'equality_liberty':
        'சட்டத்தின் முன் அனைவரும் சமம்; நியாயமான சட்ட நடைமுறை இன்றி '
        'உங்கள் உயிர் அல்லது தனிநபர் சுதந்திரத்தை யாரும் பறிக்க முடியாது.',
    'free_legal_aid':
        'வழக்கறிஞர் கட்டணம் செலுத்த இயலாதவர்கள், பெண்கள், குழந்தைகள், '
        'SC/ST பிரிவினர் மற்றும் மாற்றுத்திறனாளிகளுக்கு அரசு இலவச சட்ட உதவி வழங்குகிறது.',
    'zero_fir':
        'குற்றம் எங்கு நடந்திருந்தாலும், அருகிலுள்ள எந்த காவல் நிலையத்திலும் '
        'ஜீரோ FIR பதிவு செய்யலாம்; அதன் இலவச நகலைப் பெற உங்களுக்கு உரிமை உண்டு.',
    'arrest_safeguards':
        'கைது செய்யும் போது காரணத்தை உடனடியாகத் தெரிவிக்க வேண்டும்; '
        'வழக்கறிஞரைத் தொடர்பு கொள்ளவும் 24 மணி நேரத்தில் நீதிபதி முன் ஆஜர்படுத்தவும் வேண்டும்.',
    'defective_goods':
        'குறைபாடுள்ள பொருள், மோசமான சேவை அல்லது பணம் திரும்பத் தர மறுத்தால் '
        'பழுதுபார்த்தல், மாற்றம் அல்லது முழுப் பணத்தைத் திரும்பப் பெறக் கோரலாம்.',
    'upi_cyber_fraud':
        'ஆன்லைன் நிதி மோசடி நடந்தவுடன் 1930 என்ற எண்ணில் உடனடியாகப் புகார் '
        'செய்தால் திருடப்பட்ட பணத்தை முடக்க அதிக வாய்ப்பு உள்ளது.',
    'posh_act':
        '10 அல்லது அதற்கு மேற்பட்ட ஊழியர்கள் உள்ள ஒவ்வொரு பணியிடத்திலும் '
        'புகார்களை ரகசியமாக விசாரிக்க உள் குழு (IC) அமைப்பது கட்டாயம்.',
    'filing_rti':
        'எந்த இந்தியக் குடிமகனும் ₹10 கட்டணத்தில் அரசுத் துறைகளிடம் இருந்து '
        'அதிகாரப்பூர்வ தகவல்களையும் கோப்பு நிலையையும் கோரலாம்.',
  };

  static const Map<String, String> _basicRightTitles = {
    'equality_liberty': 'சமத்துவம் & தனிநபர் சுதந்திரம்',
    'zero_fir': 'ஜீரோ FIR பதிவு செய்யும் உரிமை',
    'consumer_redressal': 'நியாயமான தீர்வு & பணம் திரும்பப் பெறுதல்',
    'right_to_information': 'தகவல் அறியும் உரிமை (RTI)',
    'cyber_safety': 'இணைய மோசடியிலிருந்து பாதுகாப்பு',
    'safe_workplace': 'பெண்களுக்குப் பாதுகாப்பான பணியிடம்',
  };

  static const Map<String, String> _consumerTitles = {
    'customer_protection': 'வாடிக்கையாளர் பாதுகாப்பு',
    'refunds': 'பணம் திரும்பப் பெறுதல் (Refunds)',
    'returns': 'பொருள் திரும்ப அளித்தல் & மாற்றம்',
    'complaints': 'புகார் பதிவு செய்தல்',
  };

  static const Map<String, String> _tipTitles = {
    'tip_invoice': 'எப்போதும் ரசீது அல்லது பில் கேளுங்கள்',
    'tip_unboxing': 'பொருள் திறக்கும் வீடியோ பதிவு செய்யுங்கள்',
    'tip_upi_pin': 'பணம் பெற UPI PIN தேவையில்லை',
    'tip_digilocker': 'RC & ஓட்டுநர் உரிமத்தை DigiLocker-ல் வைத்திருங்கள்',
    'tip_written_trail': 'எழுத்துப்பூர்வ ஆதாரத்தை வைத்திருங்கள்',
    'tip_rti_10': 'தாமதமான அரசுப் பணியை RTI மூலம் கண்காணிக்கவும்',
  };

  static String categoryTitle(LegalCategory c, bool isTamil) =>
      isTamil ? (_categoryTitles[c.id] ?? c.title) : c.title;

  static String categorySubtitle(LegalCategory c, bool isTamil) =>
      isTamil ? (_categorySubtitles[c.id] ?? c.subtitle) : c.subtitle;

  static String topicTitle(LegalTopic topic, bool isTamil) =>
      isTamil ? (_topicTitles[topic.id] ?? topic.title) : topic.title;

  static String topicSummary(LegalTopic topic, bool isTamil) =>
      isTamil ? (_topicSummaries[topic.id] ?? topic.summary) : topic.summary;

  static String basicRightTitle(String id, String fallback, bool isTamil) =>
      isTamil ? (_basicRightTitles[id] ?? fallback) : fallback;

  static String consumerTitle(String id, String fallback, bool isTamil) =>
      isTamil ? (_consumerTitles[id] ?? fallback) : fallback;

  static String tipTitle(String id, String fallback, bool isTamil) =>
      isTamil ? (_tipTitles[id] ?? fallback) : fallback;
}
