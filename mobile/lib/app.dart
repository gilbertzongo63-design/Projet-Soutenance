import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/auth/presentation/auth_page.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'shared/repositories/auth_repository.dart';
import 'shared/repositories/content_repository.dart';
import 'shared/repositories/prediction_repository.dart';
import 'shared/services/auth_api_service.dart';
import 'shared/services/backend_api_service.dart';
import 'shared/services/mock_content_service.dart';
import 'shared/state/app_preferences.dart';
import 'shared/state/app_scope.dart';
import 'shared/state/auth_controller.dart';
import 'shared/widgets/main_shell.dart';

class EcoRecycleApp extends StatefulWidget {
  const EcoRecycleApp({super.key});

  @override
  State<EcoRecycleApp> createState() => _EcoRecycleAppState();
}

class _EcoRecycleAppState extends State<EcoRecycleApp> {
  late final AppPreferencesController _preferencesController;
  late final AuthController _authController;
  bool _isBootstrapping = true;

  @override
  void initState() {
    super.initState();
    _preferencesController = AppPreferencesController();
    _authController = AuthController();
    _preferencesController.addListener(_handlePreferencesChanged);
    _authController.addListener(_handlePreferencesChanged);
    _restoreSession();
  }

  @override
  void dispose() {
    _preferencesController.removeListener(_handlePreferencesChanged);
    _authController.removeListener(_handlePreferencesChanged);
    _preferencesController.dispose();
    _authController.dispose();
    super.dispose();
  }

  void _handlePreferencesChanged() {
    setState(() {});
  }

  Future<void> _restoreSession() async {
    await _authController.restoreSession();
    if (!mounted) {
      return;
    }
    setState(() {
      _isBootstrapping = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    const repository = MockContentRepository(
      service: MockContentService.instance,
    );
    final authRepository = AuthRepository(
      apiService: AuthApiService(),
    );
    final predictionRepository = PredictionRepository(
      apiService: BackendApiService(),
    );

    return AppScope(
      contentRepository: repository,
      authRepository: authRepository,
      predictionRepository: predictionRepository,
      preferencesController: _preferencesController,
      authController: _authController,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: repository.appName,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: _preferencesController.themeMode,
        locale: _preferencesController.locale,
        supportedLocales: const [
          Locale('fr'),
          Locale('en'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: _isBootstrapping
            ? const _BootstrapPage()
            : _authController.isAuthenticated
                ? const MainShell(initialIndex: 0)
                : const AuthPage(),
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}

class _BootstrapPage extends StatelessWidget {
  const _BootstrapPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
