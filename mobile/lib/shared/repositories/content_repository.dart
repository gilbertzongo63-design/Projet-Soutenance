import '../models/app_models.dart';
import '../services/mock_content_service.dart';

abstract class ContentRepository {
  String get appName;
  String get userName;
  String get welcomeName;
  String get userSubtitle;
  String get welcomeMessage;
  String get communitySummary;

  List<ImpactStat> homeStats();
  List<QuickActionItem> quickActions();
  List<ActivityEntry> recentActivities();
  ImpactSummary historySummary();
  List<HistorySectionData> historySections();
  List<ProfileMetric> profileMetrics();
  List<BadgeItem> badges();
  List<SettingItem> settings();
  List<LeaderboardEntry> leaderboard();
  List<ChallengeItem> challenges();
  List<FeedPost> posts();
}

class MockContentRepository implements ContentRepository {
  const MockContentRepository({
    required MockContentService service,
  }) : _service = service;

  final MockContentService _service;

  @override
  String get appName => _service.appName();

  @override
  String get communitySummary => _service.communitySummary();

  @override
  String get userName => _service.userName();

  @override
  String get userSubtitle => _service.userSubtitle();

  @override
  String get welcomeMessage => _service.welcomeMessage();

  @override
  String get welcomeName => _service.welcomeName();

  @override
  List<BadgeItem> badges() => _service.badges();

  @override
  List<ChallengeItem> challenges() => _service.challenges();

  @override
  ImpactSummary historySummary() => _service.historySummary();

  @override
  List<HistorySectionData> historySections() => _service.historySections();

  @override
  List<ImpactStat> homeStats() => _service.homeStats();

  @override
  List<LeaderboardEntry> leaderboard() => _service.leaderboard();

  @override
  List<FeedPost> posts() => _service.posts();

  @override
  List<ProfileMetric> profileMetrics() => _service.profileMetrics();

  @override
  List<QuickActionItem> quickActions() => _service.quickActions();

  @override
  List<ActivityEntry> recentActivities() => _service.recentActivities();

  @override
  List<SettingItem> settings() => _service.settings();
}
