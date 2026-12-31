import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/state/app_state.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root widget for the Marketra legal awareness application.
class MarketraApp extends StatefulWidget {
  const MarketraApp({super.key});

  @override
  State<MarketraApp> createState() => _MarketraAppState();
}

class _MarketraAppState extends State<MarketraApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      appState: _appState,
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.welcome,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
