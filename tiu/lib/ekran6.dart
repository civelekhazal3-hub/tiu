 import 'package:flutter/material.dart';

class Ekran6 extends StatelessWidget {
  final List<String> secimler;
  const Ekran6({super.key, required this.secimler});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bilgilendirme')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Arkadaşların sana istek attığı sürece hediye sepetindekilerini görebilirler.',
              style: TextStyle(fontSize: 16, height: 1.4),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Seçtiğin kategoriler:',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: secimler.length,
                itemBuilder: (_, i) => ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(secimler[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}