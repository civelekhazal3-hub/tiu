 import 'package:flutter/material.dart';

class Ekran5B extends StatefulWidget {
  const Ekran5B({super.key});

  @override
  State<Ekran5B> createState() => _Ekran5BState();
}

class _Ekran5BState extends State<Ekran5B> {
  final TextEditingController kisiController = TextEditingController();
  List<String> sahteSonuc = [];

  void ara() {
    final q = kisiController.text.trim();
    if (q.isEmpty) {
      setState(() => sahteSonuc = []);
    } else {
      // Şimdilik demo sonuç
      setState(() => sahteSonuc = [
        '$q • (İstanbul)',
        '${q}_1 • (Ankara)',
        '${q}_2 • (İzmir)',
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kime göndermek istiyorsun?')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: kisiController,
              decoration: InputDecoration(
                labelText: 'Göndermek istediğiniz kişinin adı',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: ara,
                ),
              ),
              onSubmitted: (_) => ara(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: sahteSonuc.isEmpty
                  ? const Center(child: Text('Kişi adı yazıp arayın'))
                  : ListView.separated(
                      itemCount: sahteSonuc.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (_, i) => ListTile(
                        title: Text(sahteSonuc[i]),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          // Seçilen kişinin hediye sepetini görme — şimdilik uyarı
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${sahteSonuc[i]} sepeti açılıyor...')),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}