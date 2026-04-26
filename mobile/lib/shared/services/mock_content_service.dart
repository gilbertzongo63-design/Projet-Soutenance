import '../data/mock_data.dart';
import '../models/app_models.dart';

class MockContentService {
  const MockContentService._();

  static const MockContentService instance = MockContentService._();

  String appName() => MockData.appName;
  String userName() => MockData.userName;
  String welcomeName() => MockData.welcomeName;
  String userSubtitle() => MockData.userSubtitle;
  String welcomeMessage() => MockData.welcomeMessage;
  String communitySummary() => MockData.communitySummary;
  List<ImpactStat> homeStats() => MockData.homeStats;
  List<QuickActionItem> quickActions() => MockData.quickActions;
  List<ActivityEntry> recentActivities() => MockData.recentActivities;
  ImpactSummary historySummary() => MockData.historySummary;
  List<HistorySectionData> historySections() => MockData.historySections;
  List<ProfileMetric> profileMetrics() => MockData.profileMetrics;
  List<BadgeItem> badges() => MockData.badges;
  List<SettingItem> settings() => MockData.settings;
  List<LeaderboardEntry> leaderboard() => MockData.leaderboard;
  List<ChallengeItem> challenges() => MockData.challenges;
  List<FeedPost> posts() => MockData.posts;
}
