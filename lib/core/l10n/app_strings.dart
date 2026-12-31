import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../state/app_state.dart';

/// Bilingual UI strings (English & valid UTF-8 Tamil) for Marketra.
class AppStrings {
  const AppStrings({required this.isTamil});

  final bool isTamil;

  static AppStrings of(BuildContext context) {
    final isTamil = AppStateScope.of(context).isTamil;
    return AppStrings(isTamil: isTamil);
  }

  String t(String en, String ta) => isTamil ? ta : en;

  String get appName => t(AppConstants.appName, 'மார்க்கெட்ரா');
  String get tagline =>
      t('legal awareness made simple', 'சட்ட விழிப்புணர்வு எளிமையாக்கப்பட்டது');
  String get taglineTitle =>
      t('Legal awareness made simple', 'சட்ட விழிப்புணர்வு எளிமையாக்கப்பட்டது');
  String get knowYourRightsIndia => t(
        'Know your rights under Indian law',
        'இந்திய சட்டத்தின் கீழ் உங்கள் உரிமைகளை அறியுங்கள்',
      );
  String get legalDisclaimer => t(
        AppConstants.legalDisclaimer,
        'கல்வி மற்றும் விழிப்புணர்வு தகவல்கள் மட்டுமே. மார்க்கெட்ரா இந்தியச் '
        'சட்டங்களைப் பொது விழிப்புணர்வுக்காகச் சுருக்கமாகத் தருகிறது; இது '
        'முறையான சட்ட ஆலோசனையாகாது. தனிப்பட்ட வழக்கு ஆலோசனைக்குத் தகுதியான '
        'வழக்கறிஞர் அல்லது NALSA-வை அணுகவும்.',
      );

  // Welcome & Auth
  String get getStarted => t('Get Started', 'தொடங்கவும்');
  String get createAccount => t('Create Account', 'கணக்கை உருவாக்கவும்');
  String get signIn => t('Sign In', 'உள்நுழையவும்');
  String get signOut => t('Sign Out', 'வெளியேறு');
  String get signedOut => t('Signed out', 'வெளியேறப்பட்டது');
  String get alreadyHaveAccount =>
      t('Already have an account? Sign In', 'ஏற்கனவே கணக்கு உள்ளதா? உள்நுழையவும்');
  String get dontHaveAccount =>
      t("Don't have an account? Create one", 'கணக்கு இல்லையா? புதிய கணக்கு உருவாக்கவும்');
  String get welcomeBack => t('Welcome Back', 'மீண்டும் வருக');
  String get joinMarketra => t('Join Marketra', 'மார்க்கெட்ராவில் இணையுங்கள்');
  String get fullName => t('Full Name', 'முழுப் பெயர்');
  String get emailAddress => t('Email Address', 'மின்னஞ்சல் முகவரி');
  String get password => t('Password', 'கடவுச்சொல்');

  // Bottom Navigation & Shell
  String get navHome => t('Home', 'முகப்பு');
  String get navTopics => t('Topics', 'தலைப்புகள்');
  String get navSaved => t('Saved', 'சேமித்தவை');
  String get navDisputes => t('Disputes', 'புகார்கள்');
  String get profileAndSettings =>
      t('Profile & Settings', 'சுயவிவரம் & அமைப்புகள்');
  String get searchLegalGuides =>
      t('Search Legal Guides', 'சட்ட வழிகாட்டிகளைத் தேடு');
  String get legalHelplines =>
      t('Legal Helplines', 'சட்ட உதவி எண்கள்');

  // Dashboard
  String get searchPlaceholder => t(
        'Search rights, BNSS, RTI, cyber fraud...',
        'உரிமைகள், BNSS, RTI, இணைய மோசடி தேடுங்கள்...',
      );
  String get disputesSummary =>
      t('Marketplace Disputes Summary', 'சந்தை புகார்கள் சுருக்கம்');
  String get manage => t('Manage', 'நிர்வகி');
  String get statusOpen => t('Open', 'திறந்தவை');
  String get statusEscalated => t('Escalated', 'மேல்முறையீடு');
  String get statusResolved => t('Resolved', 'தீர்க்கப்பட்டவை');
  String get quickNavigation => t('Quick Navigation', 'விரைவு வழிசெலுத்தல்');
  String get legalTopics => t('Legal Topics', 'சட்டத் தலைப்புகள்');
  String get search => t('Search', 'தேடல்');
  String get savedItems => t('Saved Items', 'சேமித்தவை');
  String get disputeRecords => t('Dispute Records', 'புகார் பதிவுகள்');
  String get findLawsAndRights =>
      t('Find laws & rights', 'சட்டங்கள் & உரிமைகள்');
  String get indiaLegalAidHelplines =>
      t('India Legal Aid & Helplines', 'இந்திய சட்ட உதவி & அவசர எண்கள்');
  String get helplineBannerSub => t(
        '112 Emergency • 1930 Cyber • 15100 NALSA',
        '112 அவசரம் • 1930 சைபர் • 15100 NALSA',
      );
  String get basicRights => t('Basic Rights', 'அடிப்படை உரிமைகள்');
  String get basicRightsInIndia =>
      t('Basic Rights in India', 'இந்தியாவில் அடிப்படை உரிமைகள்');
  String get consumerRights => t('Consumer Rights', 'நுகர்வோர் உரிமைகள்');
  String get womensRights => t("Women's Rights", 'பெண்கள் உரிமைகள்');
  String get childrensRights => t("Children's Rights", 'குழந்தைகள் உரிமைகள்');
  String get cyberSafety => t('Cyber Safety', 'இணையப் பாதுகாப்பு');
  String get trafficRulesTitle =>
      t('Traffic Rules & Road Safety', 'போக்குவரத்து விதிகள் & சாலை பாதுகாப்பு');
  String get legalTips => t('Legal Tips', 'சட்ட குறிப்புகள்');
  String get everydayLegalTips =>
      t('Everyday Legal Tips', 'தினசரி சட்ட குறிப்புகள்');
  String get complaintGuidance =>
      t('Complaint Guidance', 'புகார் வழிகாட்டல்');
  String get faqs => t('FAQs', 'கேள்வி-பதில்கள்');
  String get faqsTitle =>
      t('Frequently Asked Questions', 'அடிக்கடி கேட்கப்படும் கேள்விகள்');
  String get legalAwarenessCategories =>
      t('Legal Awareness Categories', 'சட்ட விழிப்புணர்வு பிரிவுகள்');
  String get seeAll => t('See all', 'அனைத்தும்');
  String get browseAll => t('Browse all', 'அனைத்தையும் பார்');

  // Topic Detail & Rights
  String get yourKeyRights => t('Your Key Rights', 'உங்கள் முக்கிய உரிமைகள்');
  String get whatYouCanDo => t('What You Can Do', 'நீங்கள் செய்யக்கூடியவை');
  String get officialSource => t('Official Source', 'அதிகாரப்பூர்வ ஆதாரம்');
  String get jurisdiction => t('Jurisdiction', 'அதிகார வரம்பு');
  String get helpline => t('Helpline', 'உதவி எண்');

  // Saved & Disputes
  String get noSavedItemsYet =>
      t('No Saved Items Yet', 'சேமித்தவை எதுவும் இல்லை');
  String get marketplaceDisputes =>
      t('Marketplace Disputes', 'சந்தை புகார்கள்');
  String get add => t('Add', 'சேர்');
  String get updateStatus => t('Update Status', 'நிலையை மாற்று');

  // Profile & Settings
  String get appPreferences => t('App Preferences', 'செயலி விருப்பங்கள்');
  String get darkMode => t('Dark Mode', 'இருள் பயன்முறை');
  String get darkModeSub => t(
        'Use dark appearance across Marketra',
        'மார்க்கெட்ரா முழுவதும் இருள் தோற்றத்தைப் பயன்படுத்து',
      );
  String get largeReadingText =>
      t('Large Reading Text', 'பெரிய வாசிப்பு எழுத்து');
  String get largeReadingTextSub => t(
        'Increase text size for easier legal reading',
        'சட்ட விவரங்களை எளிதாக வாசிக்க எழுத்து அளவை பெரிதாக்கு',
      );
  String get legalDisputeAlerts =>
      t('Legal & Dispute Alerts', 'சட்ட & புகார் அறிவிப்புகள்');
  String get legalDisputeAlertsSub => t(
        'Reminders for dispute follow-ups and new legal tips',
        'புகார் பின்தொடர்தல் மற்றும் புதிய சட்ட குறிப்புகளுக்கான நினைவூட்டல்கள்',
      );
  String get preferredLanguage =>
      t('Preferred Language', 'விருப்ப மொழி');
  String get selectLanguage =>
      t('Select Language', 'மொழியைத் தேர்ந்தெடுக்கவும்');
  String get editProfile => t('Edit Profile', 'சுயவிவரத்தைத் திருத்து');
  String get saveChanges => t('Save Changes', 'மாற்றங்களைச் சேமி');
  String get guestMode =>
      t('Guest mode • Not signed in', 'விருந்தினர் பயன்முறை • உள்நுழையவில்லை');
  String get aboutUs => t('About Us', 'எங்களைப் பற்றி');
  String get aboutUsSub => t(
        'Marketra mission, legal awareness & dispute tracking',
        'மார்க்கெட்ரா நோக்கம், சட்ட விழிப்புணர்வு & புகார் பதிவுகள்',
      );
  String get privacyPolicy => t('Privacy Policy', 'தனியுரிமைக் கொள்கை');
  String get privacyPolicySub => t(
        'How Marketra handles your account & dispute data',
        'உங்கள் கணக்கு மற்றும் புகார் தகவல்கள் எவ்வாறு பாதுகாக்கப்படுகின்றன',
      );
  String get legalDisclaimerTitle =>
      t('Legal Disclaimer', 'சட்ட மறுப்பு / அறிவிப்பு');
  String get legalDisclaimerSub => t(
        'General legal information • Not formal legal advice',
        'பொது சட்டத் தகவல் மட்டுமே • முறையான சட்ட ஆலோசனை அல்ல',
      );
}
