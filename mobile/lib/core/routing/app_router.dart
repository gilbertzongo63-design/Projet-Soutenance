import 'package:flutter/material.dart';

import '../../features/auth/presentation/auth_page.dart';
import '../../features/community/presentation/community_page.dart';
import '../../features/history/presentation/history_page.dart';
import '../../features/more/presentation/help_about_page.dart';
import '../../features/more/presentation/notifications_page.dart';
import '../../features/more/presentation/recycling_centers_page.dart';
import '../../features/more/presentation/rewards_page.dart';
import '../../features/more/presentation/scan_detail_page.dart';
import '../../features/more/presentation/settings_page.dart';
import '../../features/more/presentation/sorting_guides_page.dart';
import '../../features/profile/presentation/profile_page.dart';
import '../../features/result/presentation/non_recyclable_result_page.dart';
import '../../features/result/presentation/recyclable_result_page.dart';
import '../../shared/models/app_models.dart';
import '../../shared/models/prediction_result.dart';
import '../../shared/widgets/main_shell.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final prediction = settings.arguments is PredictionResult
        ? settings.arguments as PredictionResult
        : null;
    final activityEntry = settings.arguments is ActivityEntry
        ? settings.arguments as ActivityEntry
        : null;

    switch (settings.name) {
      case AppRoutes.root:
      case AppRoutes.auth:
        return _page(settings, const AuthPage());
      case AppRoutes.home:
        return _page(settings, const MainShell(initialIndex: 0));
      case AppRoutes.scanner:
        return _page(settings, const MainShell(initialIndex: 1));
      case AppRoutes.upcycle:
        return _page(settings, const MainShell(initialIndex: 2));
      case AppRoutes.points:
        return _page(settings, const MainShell(initialIndex: 3));
      case AppRoutes.impact:
        return _page(settings, const MainShell(initialIndex: 4));
      case AppRoutes.history:
        return _page(settings, const HistoryPage());
      case AppRoutes.community:
        return _page(settings, const CommunityPage());
      case AppRoutes.profile:
        return _page(settings, const ProfilePage());
      case AppRoutes.scanDetail:
        return _page(
          settings,
          ScanDetailPage(entry: activityEntry),
        );
      case AppRoutes.settings:
        return _page(settings, const SettingsPage());
      case AppRoutes.recyclingCenters:
        return _page(settings, const RecyclingCentersPage());
      case AppRoutes.sortingGuides:
        return _page(settings, const SortingGuidesPage());
      case AppRoutes.rewards:
        return _page(settings, const RewardsPage());
      case AppRoutes.notifications:
        return _page(settings, const NotificationsPage());
      case AppRoutes.helpAbout:
        return _page(settings, const HelpAboutPage());
      case AppRoutes.recyclableResult:
        return _page(
          settings,
          RecyclableResultPage(prediction: prediction),
        );
      case AppRoutes.nonRecyclableResult:
        return _page(
          settings,
          NonRecyclableResultPage(prediction: prediction),
        );
      default:
        return _page(
          settings,
          Scaffold(
            body: Center(
              child: Text('Route inconnue: ${settings.name}'),
            ),
          ),
        );
    }
  }

  static MaterialPageRoute<dynamic> _page(
    RouteSettings settings,
    Widget child,
  ) {
    return MaterialPageRoute<dynamic>(
      settings: settings,
      builder: (_) => child,
    );
  }

  const AppRouter._();
}
