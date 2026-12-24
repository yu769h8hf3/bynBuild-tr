class TranslationModel {
  final String sourceText;
  final String translatedText;
  final String sourceLang;
  final String targetLang;
  bool isFavorite;

  TranslationModel({
    required this.sourceText,
    required this.translatedText,
    required this.sourceLang,
    required this.targetLang,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() => {
        'sourceText': sourceText,
        'translatedText': translatedText,
        'sourceLang': sourceLang,
        'targetLang': targetLang,
        'isFavorite': isFavorite,
      };

  factory TranslationModel.fromJson(Map<String, dynamic> json) =>
      TranslationModel(
        sourceText: json['sourceText'],
        translatedText: json['translatedText'],
        sourceLang: json['sourceLang'],
        targetLang: json['targetLang'],
        isFavorite: json['isFavorite'] ?? false,
      );
}