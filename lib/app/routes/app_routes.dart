import 'package:material_ui/material_ui.dart';

import '../../features/about/presentation/about_us_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/registration_screen.dart';
import '../../features/children_rights/presentation/children_rights_screen.dart';
import '../../features/complaint_guidance/presentation/complaint_guidance_screen.dart';
import '../../features/consumer/presentation/consumer_complaint_guide_screen.dart';
import '../../features/consumer/presentation/consumer_rights_screen.dart';
import '../../features/cyber_safety/presentation/cyber_safety_screen.dart';
import '../../features/helplines/presentation/helplines_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/legal_info/presentation/legal_disclaimer_screen.dart';
import '../../features/legal_info/presentation/privacy_policy_screen.dart';
import '../../features/legal_tips/presentation/legal_tips_screen.dart';
import '../../features/profile/presentation/profile_settings_screen.dart';
import '../../features/rights/domain/legal_topic.dart';
import '../../features/rights/presentation/basic_rights_screen.dart';
import '../../features/rights/presentation/faqs_screen.dart';
import '../../features/rights/presentation/search_screen.dart';
import '../../features/rights/presentation/topic_detail_screen.dart';
import '../../features/rights/presentation/topic_list_screen.dart';
import '../../features/traffic_rules/presentation/traffic_rules_screen.dart';
import '../../features/welcome/presentation/welcome_screen.dart';
import '../../features/women_rights/presentation/women_rights_screen.dart';

/// Centralized named route definitions for Marketra.
class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String search = '/search';
  static const String basicRights = '/basic-rights';
  static const String consumerRights = '/consumer-rights';
  static const String consumerComplaintGuide = '/consumer-complaint-guide';
  static const String womenRights = '/women-rights';
  static const String childrenRights = '/children-rights';
  static const String cyberSafety = '/cyber-safety';
  static const String trafficRules = '/traffic-rules';
  static const String legalTips = '/legal-tips';
  static const String complaintGuidance = '/complaint-guidance';
  static const String faqs = '/faqs';
  static const String profileSettings = '/profile-settings';
  static const String aboutUs = '/about';
  static const String privacyPolicy = '/privacy-policy';
  static const String legalDisclaimer = '/legal-disclaimer';
  static const String topicList = '/topics';
  static const String topicDetail = '/topic-detail';
  static const String helplines = '/helplines';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcome:
        return MaterialPageRoute<void>(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
      case login:
        return MaterialPageRoute<void>(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case register:
        return MaterialPageRoute<void>(
          builder: (_) => const RegistrationScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute<void>(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case search:
        return MaterialPageRoute<void>(
          builder: (_) => const SearchScreen(),
          settings: settings,
        );
      case basicRights:
        return MaterialPageRoute<void>(
          builder: (_) => const BasicRightsScreen(),
          settings: settings,
        );
      case consumerRights:
        return MaterialPageRoute<void>(
          builder: (_) => const ConsumerRightsScreen(),
          settings: settings,
        );
      case consumerComplaintGuide:
        return MaterialPageRoute<void>(
          builder: (_) => const ConsumerComplaintGuideScreen(),
          settings: settings,
        );
      case womenRights:
        return MaterialPageRoute<void>(
          builder: (_) => const WomenRightsScreen(),
          settings: settings,
        );
      case childrenRights:
        return MaterialPageRoute<void>(
          builder: (_) => const ChildrenRightsScreen(),
          settings: settings,
        );
      case cyberSafety:
        return MaterialPageRoute<void>(
          builder: (_) => const CyberSafetyScreen(),
          settings: settings,
        );
      case trafficRules:
        return MaterialPageRoute<void>(
          builder: (_) => const TrafficRulesScreen(),
          settings: settings,
        );
      case legalTips:
        return MaterialPageRoute<void>(
          builder: (_) => const LegalTipsScreen(),
          settings: settings,
        );
      case complaintGuidance:
        return MaterialPageRoute<void>(
          builder: (_) => const ComplaintGuidanceScreen(),
          settings: settings,
        );
      case faqs:
        return MaterialPageRoute<void>(
          builder: (_) => const FaqsScreen(),
          settings: settings,
        );
      case profileSettings:
        return MaterialPageRoute<void>(
          builder: (_) => const ProfileSettingsScreen(),
          settings: settings,
        );
      case aboutUs:
        return MaterialPageRoute<void>(
          builder: (_) => const AboutUsScreen(),
          settings: settings,
        );
      case privacyPolicy:
        return MaterialPageRoute<void>(
          builder: (_) => const PrivacyPolicyScreen(),
          settings: settings,
        );
      case legalDisclaimer:
        return MaterialPageRoute<void>(
          builder: (_) => const LegalDisclaimerScreen(),
          settings: settings,
        );
      case topicList:
        final category = settings.arguments as LegalCategory;
        return MaterialPageRoute<void>(
          builder: (_) => TopicListScreen(category: category),
          settings: settings,
        );
      case topicDetail:
        final topic = settings.arguments as LegalTopic;
        return MaterialPageRoute<void>(
          builder: (_) => TopicDetailScreen(topic: topic),
          settings: settings,
        );
      case helplines:
        return MaterialPageRoute<void>(
          builder: (_) => const HelplinesScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
    }
  }
}
