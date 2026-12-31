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
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return AppStateScope(
          appState: _appState,
          child: MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            locale: _appState.isTamil ? const Locale('ta') : const Locale('en'),
            supportedLocales: const [Locale('en'), Locale('ta')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _appState.darkMode ? ThemeMode.dark : ThemeMode.light,
            builder: (context, child) {
              if (!_appState.largeTextEnabled || child == null) {
                return child ?? const SizedBox.shrink();
              }
              final mediaQuery = MediaQuery.of(context);
              return MediaQuery(
                data: mediaQuery.copyWith(
                  textScaler: const TextScaler.linear(1.15),
                ),
                child: child,
              );
            },
            initialRoute: AppRoutes.welcome,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          ),
        );
      },
    );
  }
}
