import '../models/app_models.dart';
import '../repositories/content_repository.dart';

class MockApiService {
  const MockApiService({
    required ContentRepository repository,
  }) : _repository = repository;

  final ContentRepository _repository;

  Future<List<ActivityEntry>> fetchRecentActivities() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return _repository.recentActivities();
  }

  Future<List<HistorySectionData>> fetchHistorySections() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return _repository.historySections();
  }

  Future<List<ChallengeItem>> fetchChallenges() async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return _repository.challenges();
  }
}
