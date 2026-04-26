import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/prediction_result.dart';

class BackendApiService {
  BackendApiService({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? resolveBaseUrl();

  final http.Client _client;
  final String _baseUrl;

  static String resolveBaseUrl() {
    const configuredBaseUrl = String.fromEnvironment('API_BASE_URL');
    if (configuredBaseUrl.isNotEmpty) {
      return configuredBaseUrl;
    }

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000';
    }

    return 'http://127.0.0.1:8000';
  }

  String get baseUrl => _baseUrl;

  Future<PredictionResult> fetchMockPrediction() async {
    final uri = Uri.parse('$_baseUrl/api/prediction/mock');
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw BackendApiException(
        'Le backend a repondu avec le code ${response.statusCode}.',
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return PredictionResult.fromJson(json);
  }

  Future<PredictionResult> predictImage({
    required List<int> bytes,
    required String filename,
    String? contentType,
  }) async {
    final uri = Uri.parse('$_baseUrl/api/predict');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: filename,
        ),
      );

    if (contentType != null && contentType.isNotEmpty) {
      request.headers['x-file-content-type'] = contentType;
    }

    try {
      final streamedResponse = await _client.send(request);
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode != 200) {
        throw BackendApiException(
          'Prediction impossible. Code backend: ${response.statusCode}.',
        );
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PredictionResult.fromJson(json);
    } on http.ClientException catch (error) {
      throw BackendApiException(
        'Connexion impossible vers $_baseUrl. Sur telephone reel, utilisez l\'IP locale du PC via --dart-define=API_BASE_URL=http://ADRESSE_IP_PC:8000. Detail: ${error.message}',
      );
    } on Exception catch (error) {
      throw BackendApiException(
        'Backend inaccessible sur $_baseUrl. Verifiez FastAPI, le Wi-Fi commun, et l\'adresse API_BASE_URL. Detail: $error',
      );
    }
  }
}

class BackendApiException implements Exception {
  const BackendApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
