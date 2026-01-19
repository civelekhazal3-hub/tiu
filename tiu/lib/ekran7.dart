 // lib/ekran7.dart
import 'package:flutter/material.dart';
import 'gender.dart';

class Ekran7 extends StatelessWidget {
  final Gender gender;
  final List<String> categories;

  const Ekran7({
    super.key,
    required this.gender,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    final g = gender == Gender.kadin ? 'Kadın' : 'Erkek';
    return Scaffold(
      appBar: AppBar(title: const Text('Sana Özel')),
      body: ListView.separated(
        itemCount: categories.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (ctx, i) => ListTile(
          leading: const Icon(Icons.star_border),
          title: Text('${categories[i]} – $g'),
          subtitle: const Text('Örnek öneri listesi'),
        ),
      ),
    );
  }
}