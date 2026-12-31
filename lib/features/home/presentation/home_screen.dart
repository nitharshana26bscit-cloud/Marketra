import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/state/app_state.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import '../../disputes/presentation/disputes_screen.dart';
import '../../rights/presentation/topics_screen.dart';
import '../../saved/presentation/saved_items_screen.dart';

/// Main application shell with bottom navigation and a user-friendly
/// dashboard providing clear access to legal topics, search, saved items,
/// and marketplace dispute records.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final user = appState.currentUser;
    final s = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.appName,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            Text(
              user != null
                  ? (s.isTamil ? 'வருக, ${user.name}' : 'Welcome, ${user.name}')
                  : s.taglineTitle,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: s.searchLegalGuides,
            icon: const Icon(Icons.search_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
          IconButton(
            tooltip: s.legalHelplines,
            icon: const Icon(Icons.support_agent_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.helplines),
          ),
          IconButton(
            tooltip: s.profileAndSettings,
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.profileSettings),
          ),
          if (user == null)
            IconButton(
              tooltip: s.signIn,
              icon: const Icon(Icons.login_rounded),
              onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            )
          else
            IconButton(
              tooltip: s.signOut,
              icon: const Icon(Icons.logout_rounded),
              onPressed: () {
                appState.signOut();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(s.signedOut)),
                );
              },
            ),
        ],
      ),
      body: switch (_selectedIndex) {
        0 => DashboardScreen(onNavigateTab: _selectTab),
        1 => const TopicsScreen(),
        2 => const SavedItemsScreen(),
        3 => const DisputesScreen(),
        _ => DashboardScreen(onNavigateTab: _selectTab),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book_rounded),
            label: s.navTopics,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bookmark_border_rounded),
            selectedIcon: const Icon(Icons.bookmark_rounded),
            label: s.navSaved,
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long_outlined),
            selectedIcon: const Icon(Icons.receipt_long_rounded),
            label: s.navDisputes,
          ),
        ],
      ),
    );
  }
}
