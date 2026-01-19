 import 'package:flutter/material.dart';

class Ekran4b extends StatelessWidget {
  const Ekran4b({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seçimini Yap')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ne yapmak istiyorsun?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  // TODO: “Sadece Hediye Göndermek” akışı
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sadece hediye göndermek (placeholder)')),
                  );
                },
                child: const Text('Sadece Hediye Göndermek istiyorum'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // TODO: “Sadece Hediye Almak” akışı
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sadece hediye almak (placeholder)')),
                  );
                },
                child: const Text('Sadece Hediye Almak istiyorum'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}