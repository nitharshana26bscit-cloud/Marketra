import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root widget for the Marketra legal awareness application.
class MarketraApp extends StatelessWidget {
  const MarketraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.welcome,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
