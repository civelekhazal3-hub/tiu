 // lib/ekran5a.dart
import 'package:flutter/material.dart';
import 'gender.dart';
import 'ekran7.dart';

class Ekran5a extends StatefulWidget {
  const Ekran5a({super.key});

  @override
  State<Ekran5a> createState() => _Ekran5aState();
}

class _Ekran5aState extends State<Ekran5a> {
  Gender? _gender;                    //
  final Set<String> _selected = {};   // Çoklu seçim
  final ScrollController _scroll = ScrollController();

  static const List<String> _allCategories = [
    'Kozmetik','Elektronik','Giyim','İç Giyim','Spor','Outlet',
    'Saat','Aksesuar','Kitap','Kırtasiye','Ev','Yaşam',
    'Ayakkabı','Çanta','Lüks','Hobi','Müzik','İş yerine özel',
  ];

  bool get _isValid => _gender != null && _selected.isNotEmpty;

  void _toggleCat(String c) {
    setState(() {
      _selected.contains(c) ? _selected.remove(c) : _selected.add(c);
    });
  }

  void _clear() => setState(_selected.clear);

  void _continue() {
    if (!_isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen cinsiyet ve en az bir kategori seçin.')),
      );
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Ekran7(
          gender: _gender!,                   // <-- İSİM VE TİP UYUMLU
          categories: _selected.toList(),     // <-- İSİM VE TİP UYUMLU
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orange = Colors.orange;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hediye Al – Sepet Kur'),
        actions: [
          IconButton(
            tooltip: 'Seçimleri temizle',
            onPressed: _selected.isEmpty ? null : _clear,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Scrollbar(
        controller: _scroll,
        child: SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.card_giftcard, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  'Hediye sepetini oluştur',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: orange.shade800, fontWeight: FontWeight.w800),
                ),
              ]),
              const SizedBox(height: 8),
              const Text('Cinsiyet seç ve ilgilendiğin kategorileri işaretle.'),

              const SizedBox(height: 16),
              Card(
                elevation: 0,
                color: Colors.orange.shade50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    RadioListTile<Gender>(
                      value: Gender.kadin,
                      groupValue: _gender,
                      activeColor: orange,
                      title: const Text('Kadın'),
                      secondary: const Icon(Icons.female),
                      onChanged: (v) => setState(() => _gender = v),
                    ),
                    const Divider(height: 1),
                    RadioListTile<Gender>(
                      value: Gender.erkek,
                      groupValue: _gender,
                      activeColor: orange,
                      title: const Text('Erkek'),
                      secondary: const Icon(Icons.male),
                      onChanged: (v) => setState(() => _gender = v),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),
              Row(children: [
                const Icon(Icons.category_outlined, color: Colors.orange),
                const SizedBox(width: 8),
                Text('Kategoriler (çoklu seçim)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 8),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _allCategories.map((c) {
                  final sel = _selected.contains(c);
                  return FilterChip(
                    label: Text(c),
                    selected: sel,
                    showCheckmark: true,
                    selectedColor: Colors.orange.shade100,
                    checkmarkColor: Colors.orange.shade900,
                    side: BorderSide(color: sel ? Colors.orange : Colors.grey.shade300),
                    onSelected: (_) => _toggleCat(c),
                  );
                }).toList(),
              ),

              if (_selected.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text('Seçilenler:',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selected.map((c) => Chip(
                    label: Text(c),
                    backgroundColor: Colors.orange.shade50,
                    onDeleted: () => _toggleCat(c),
                    deleteIconColor: Colors.orange,
                  )).toList(),
                ),
              ],

              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: Colors.orange),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Arkadaşların sana istek attığı sürece hediye sepetindekileri görebilir.',
                        style: TextStyle(height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Devam Et'),
                  onPressed: _isValid ? _continue : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}