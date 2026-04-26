import 'package:flutter/widgets.dart';

import '../repositories/auth_repository.dart';
import '../repositories/content_repository.dart';
import '../repositories/prediction_repository.dart';
import 'app_preferences.dart';
import 'auth_controller.dart';

class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.contentRepository,
    required this.authRepository,
    required this.predictionRepository,
    required this.preferencesController,
    required this.authController,
    required super.child,
  });

  final ContentRepository contentRepository;
  final AuthRepository authRepository;
  final PredictionRepository predictionRepository;
  final AppPreferencesController preferencesController;
  final AuthController authController;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope n\'a pas ete trouve dans l\'arbre des widgets.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) {
    return contentRepository != oldWidget.contentRepository ||
        authRepository != oldWidget.authRepository ||
        predictionRepository != oldWidget.predictionRepository ||
        preferencesController != oldWidget.preferencesController ||
        authController != oldWidget.authController;
  }
}
