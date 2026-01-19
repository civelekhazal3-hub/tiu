// ekran11.dart
import 'package:flutter/material.dart';

// ---------- MODEL ----------
enum GVisibility { kisilerim, herkeseAcik, hicKimse }

class SharingPrefs {
  GVisibility? choice;
  bool privateMode = false; // "sadece belirlediğin arkadaş(lar)ın" modu
  List<String> selectedContacts = [];
  String invitedCodename = '';
}

// ---------- EKRAN 11 ----------
class Ekran11 extends StatefulWidget {
  const Ekran11({super.key});

  @override
  State<Ekran11> createState() => _Ekran11State();
}

class _Ekran11State extends State<Ekran11> {
  final SharingPrefs prefs = SharingPrefs();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hediye Sepeti Görünürlüğü')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          Text(
            'Hediye sepetini kimler görsün istersin?',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _optionTile(
            title: 'Kişilerim',
            subtitle: 'Telefon rehberinden seçtiğin kişiler görebilsin.',
            icon: Icons.group,
            onTap: () => _handleChoice(GVisibility.kisilerim),
          ),
          _optionTile(
            title: 'Herkese Açık',
            subtitle: 'Türkiye’deki herkes görebilsin.',
            icon: Icons.public,
            onTap: () => _handleChoice(GVisibility.herkeseAcik),
          ),
          _optionTile(
            title: 'Hiç kimse',
            subtitle: 'Sadece sen görebil.',
            icon: Icons.lock,
            onTap: () => _handleChoice(GVisibility.hicKimse),
          ),

          const SizedBox(height: 20),

          // 🔹 Yeni: Sevgiline özel buton
          if (prefs.choice == GVisibility.kisilerim && !prefs.privateMode) 
            _specialGiftButton(),

          const SizedBox(height: 16),
          const Divider(),
          _Summary(prefs: prefs),
        ],
      ),
    );
  }

  Widget _optionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Future<void> _handleChoice(GVisibility c) async {
    prefs.choice = c;

    // "Kişilerim" seçildiyse önce rehberden seçim
    if (c == GVisibility.kisilerim) {
      final picked = await Navigator.push<List<String>>(
        context,
        MaterialPageRoute(builder: (_) => const _SimKisilerSecPage()),
      );
      if (picked != null) prefs.selectedContacts = picked;
    }

    // Her üç seçenek için de "Özel sepet ister misin?" sorusu
    final wantPrivate = await _askPrivate();
    prefs.privateMode = wantPrivate == true;

    if (prefs.privateMode) {
      // Özel mod: arama/kod adı ekranı
      final code = await Navigator.push<String>(
        context,
        MaterialPageRoute(builder: (_) => const _OzelDavetAraPage()),
      );
      if (code != null) prefs.invitedCodename = code;
    }

    // Akış tamam → EKRAN 12'YE GEÇ
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Ekran12(prefs: prefs)),
    );
  }

  Future<bool?> _askPrivate() {
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Özel Sepet?'),
        content: const Text(
          'Sadece sen ve belirlediğin arkadaş(lar)ın arasında, '
          'birbirinizin hesabını görebileceğiniz özel bir hediye sepeti oluşturmak ister misin?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hayır')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Evet')),
        ],
      ),
    );
  }

  // 🔹 Sevgiline özel hediye butonu
  Widget _specialGiftButton() {
    return Card(
      color: Colors.pink[50],
      child: ListTile(
        leading: const Icon(Icons.favorite, color: Colors.pink),
        title: const Text(
          'Sevgiline Özel Hediye Sepeti Oluştur',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: const Text(
          'Bu sepet sadece seçtiğin kişi tarafından görülebilir.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.pink),
        onTap: () async {
          final wantPrivate = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Özel Sepet Oluştur'),
              content: const Text(
                'Bu sepet yalnızca seçtiğin kişi tarafından görülebilir. Onaylıyor musun?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hayır')),
                ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Evet')),
              ],
            ),
          );
          if (wantPrivate == true) {
            setState(() {
              prefs.privateMode = true;
            });
          }
        },
      ),
    );
  }
}

// ---------- ÖZET GÖRÜNÜM (EKRAN 11 altı bilgi) ----------
class _Summary extends StatelessWidget {
  final SharingPrefs prefs;
  const _Summary({required this.prefs});

  @override
  Widget build(BuildContext context) {
    String choiceStr = switch (prefs.choice) {
      GVisibility.kisilerim => 'Kişilerim',
      GVisibility.herkeseAcik => 'Herkese Açık',
      GVisibility.hicKimse => 'Hiç kimse',
      _ => '—',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Seçim: $choiceStr'),
        Text('Özel sepet: ${prefs.privateMode ? "Evet" : "Hayır"}'),
        if (prefs.selectedContacts.isNotEmpty)
          Wrap(spacing: 8, children: prefs.selectedContacts.map((e) => Chip(label: Text(e))).toList()),
        if (prefs.invitedCodename.isNotEmpty)
          Text('Davet: ${prefs.invitedCodename}'),
      ],
    );
  }
}

// ---------- ALT SAYFA: Rehber Seçimi (demo/list) ----------
class _SimKisilerSecPage extends StatefulWidget {
  const _SimKisilerSecPage({super.key});
  @override
  State<_SimKisilerSecPage> createState() => _SimKisilerSecPageState();
}

class _SimKisilerSecPageState extends State<_SimKisilerSecPage> {
  final List<String> contacts = ['Ayşe', 'Mehmet', 'Zeynep', 'Ahmet', 'Can', 'Elif'];
  final Set<String> picked = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kişilerini Seç')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (_, i) {
          final name = contacts[i];
          final sel = picked.contains(name);
          return CheckboxListTile(
            value: sel,
            title: Text(name),
            onChanged: (_) {
              setState(() => sel ? picked.remove(name) : picked.add(name));
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton(
            onPressed: () => Navigator.pop(context, picked.toList()),
            child: const Text('Devam'),
          ),
        ),
      ),
    );
  }
}

// ---------- ALT SAYFA: Özel Davet / Arama ----------
class _OzelDavetAraPage extends StatefulWidget {
  const _OzelDavetAraPage({super.key});
  @override
  State<_OzelDavetAraPage> createState() => _OzelDavetAraPageState();
}

class _OzelDavetAraPageState extends State<_OzelDavetAraPage> {
  final TextEditingController c = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arkadaş Ara / Kod Adı')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Özel sepet için arkadaşının kullanıcı adını / kod adını yaz:'),
            const SizedBox(height: 12),
            TextField(
              controller: c,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'ör: turuncu_ali19',
                prefixIcon: Icon(Icons.search),
              ),
              onSubmitted: (_) => _finish(),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: _finish, child: const Text('İstek Gönder')),
          ],
        ),
      ),
    );
  }

  void _finish() {
    Navigator.pop(context, c.text.trim());
  }
}

// ---------- EKRAN 12 (PLACEHOLDER) ----------
class Ekran12 extends StatelessWidget {
  final SharingPrefs prefs;
  const Ekran12({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ekran 12')),
      body: Center(
        child: Text(
          'Ekran 12 (örnek)\n'
          'Seçim: ${prefs.choice}\n'
          'Özel: ${prefs.privateMode}\n'
          'Kişiler: ${prefs.selectedContacts.join(", ")}\n'
          'Davet: ${prefs.invitedCodename}',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}