 import 'package:flutter/material.dart';
import 'ekran6.dart';

class Ekran5 extends StatefulWidget {
  const Ekran5({super.key});

  @override
  State<Ekran5> createState() => _Ekran5State();
}

class _Ekran5State extends State<Ekran5> {
  final List<String> kategoriler = [
    'Kadın','Erkek','Kozmetik','Elektronik','Giyim','Outlet','Spor',
    'Kırtasiye','Kitap','Ev & Yaşam','Ayakkabı','Çanta','Lüks','Hobi',
    'Müzik','İş yerine özel','Saat & Aksesuar','İç giyim',
  ];
  final Set<String> secimler = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gelmesini istediğin hediyeleri sırala')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Gelmesini istediğin hediyeleri sırala:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8, runSpacing: 8,
                  children: kategoriler.map((k) {
                    final secili = secimler.contains(k);
                    return FilterChip(
                      label: Text(k),
                      selected: secili,
                      onSelected: (_) {
                        setState(() {
                          if (secili) {
                            secimler.remove(k);
                          } else {
                            secimler.add(k);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: secimler.isNotEmpty ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Ekran6(secimler: secimler.toList())),
                  );
                } : null,
                child: const Text('Devam'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}