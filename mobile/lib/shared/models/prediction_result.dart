class PredictionResult {
  const PredictionResult({
    required this.itemName,
    required this.category,
    required this.confidence,
    required this.disposalBin,
    required this.recommendation,
    required this.source,
    this.ocrText,
  });

  final String itemName;
  final String category;
  final double confidence;
  final String disposalBin;
  final String recommendation;
  final String source;
  final String? ocrText;

  bool get isRecyclable => category.toLowerCase() == 'recyclable';

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      itemName: json['item_name'] as String? ?? 'Objet inconnu',
      category: json['category'] as String? ?? 'non_recyclable',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
      disposalBin: json['disposal_bin'] as String? ?? 'bac noir',
      recommendation: json['recommendation'] as String? ?? 'Aucune recommandation.',
      source: json['source'] as String? ?? 'unknown',
      ocrText: json['ocr_text'] as String?,
    );
  }
}
