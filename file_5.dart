import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/translation_service.dart';
import '../models/translation_model.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _sourceController = TextEditingController();
  String _translatedText = '';
  String _sourceLang = 'ar';
  String _targetLang = 'en';
  bool _isLoading = false;
  
  final List<TranslationModel> _favorites = [];

  void _translateText() async {
    if (_sourceController.text.trim().isEmpty) {
      setState(() {
        _translatedText = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final result = await TranslationService.translate(
      text: _sourceController.text,
      sourceLang: _sourceLang,
      targetLang: _targetLang,
    );

    setState(() {
      _translatedText = result;
      _isLoading = false;
    });
  }

  void _swapLanguages() {
    setState(() {
      final temp = _sourceLang;
      _sourceLang = _targetLang;
      _targetLang = temp;

      final tempText = _sourceController.text;
      _sourceController.text = _translatedText;
      _translatedText = tempText;
    });
  }

  void _saveToFavorites() {
    if (_sourceController.text.isEmpty || _translatedText.isEmpty) return;
    
    setState(() {
      _favorites.add(
        TranslationModel(
          sourceText: _sourceController.text,
          translatedText: _translatedText,
          sourceLang: _sourceLang,
          targetLang: _targetLang,
          isFavorite: true,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تمت الإضافة إلى المفضلة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مترجم الذكي الاحترافي'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(favorites: _favorites),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        Row: Column(
          children: [
            // شريط اختيار اللغات
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                Row: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DropdownButton<String>(
                      value: _sourceLang,
                      underline: const SizedBox(),
                      items: TranslationService.languages.entries.map((entry) {
                        return DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _sourceLang = val!;
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_horiz),
                      onPressed: _swapLanguages,
                    ),
                    DropdownButton<String>(
                      value: _targetLang,
                      underline: const SizedBox(),
                      items: TranslationService.languages.entries.map((entry) {
                        return DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _targetLang = val!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // صندوق إدخال النص الأصلي
            Expanded(
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _sourceController,
                          maxLines: null,
                          expands: true,
                          decoration: const InputDecoration(
                            hintText: 'اكتب النص هنا للترجمة...',
                            border: InputBorder.none,
                          ),
                          onChanged: (val) {
                            _translateText();
                          },
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _sourceController.clear();
                              setState(() {
                                _translatedText = '';
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // صندوق عرض النص المترجم
            Expanded(
              child: Card(
                elevation: 2,
                color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : SingleChildScrollView(
                                child: Text(
                                  _translatedText.isEmpty
                                      . ? 'الترجمة ستظهر هنا...'
                                      : _translatedText,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: _translatedText.isEmpty
                                        ? Colors.grey
                                        : Theme.of(context).colorScheme.onSurface,
                                  ),
                                ),
                              ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () {
                              if (_translatedText.isNotEmpty) {
                                Clipboard.setData(
                                    ClipboardData(text: _translatedText));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('تم نسخ الترجمة')),
                                );
                              }
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.star_border),
                            onPressed: _saveToFavorites,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}