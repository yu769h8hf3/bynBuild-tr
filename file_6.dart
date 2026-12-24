import 'package:flutter/material.dart';
import '../models/translation_model.dart';
import '../services/translation_service.dart';

class FavoritesScreen extends StatelessWidget {
  final List<TranslationModel> favorites;

  const FavoritesScreen({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الترجمات المفضلة'),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'لا توجد ترجمات مفضلة محفوظة بعد.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final item = favorites[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                      item.sourceText,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(item.translatedText),
                        const SizedBox(height: 8),
                        Text(
                          '${TranslationService.languages[item.sourceLang]} ➔ ${TranslationService.languages[item.targetLang]}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        favorites.removeAt(index);
                        (context as Element).markNeedsBuild();
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}