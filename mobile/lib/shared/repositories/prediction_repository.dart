import '../models/prediction_result.dart';
import '../services/backend_api_service.dart';

class PredictionRepository {
  const PredictionRepository({
    required BackendApiService apiService,
  }) : _apiService = apiService;

  final BackendApiService _apiService;

  String get apiBaseUrl => _apiService.baseUrl;

  Future<PredictionResult> getMockPrediction() {
    return _apiService.fetchMockPrediction();
  }

  Future<PredictionResult> predictImage({
    required List<int> bytes,
    required String filename,
    String? contentType,
  }) {
    return _apiService.predictImage(
      bytes: bytes,
      filename: filename,
      contentType: contentType,
    );
  }
}
