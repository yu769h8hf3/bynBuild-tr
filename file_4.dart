import 'dart:convert';
import 'package:http/http.dart' as http;

class TranslationService {
  static Future<String> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    if (text.trim().isEmpty) return '';

    try {
      final url = Uri.parse(
        'https://api.mymemory.translated.net/get?q=${Uri.encodeComponent(text)}&langpair=$sourceLang|$targetLang',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['responseStatus'] == 200) {
          return data['responseData']['translatedText'] ?? 'خطأ في الترجمة';
        } else {
          return 'فشل الاتصال بخدمة الترجمة';
        }
      } else {
        return 'خطأ في الخادم: ${response.statusCode}';
      }
    } catch (e) {
      return 'حدث خطأ شبكي: $e';
    }
  }

  static final Map<String, String> languages = {
    'ar': 'العربية',
    'en': 'الإنجليزية',
    'es': 'الإسبانية',
    'fr': 'الفرنسية',
    'de': 'الألمانية',
    'tr': 'التركية',
    'it': 'الإيطالية',
  };
}