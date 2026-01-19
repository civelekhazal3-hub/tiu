 import 'package:flutter/material.dart';
import 'package:tiu/ekran8.dart';
import 'package:tiu/home_screen.dart';

void main() {
  runApp(const TIUApp());
}

/// Uygulama temeli — her yerde turuncu tema
class TIUApp extends StatelessWidget {
  const TIUApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TIU',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.orange.shade50,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            minimumSize: const Size(140, 44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // DÜZELTME: WidgetStateProperty -> MaterialStateProperty
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.all(Colors.orange),
        ),
        // DÜZELTME: WidgetStatePropertyAll -> MaterialStatePropertyAll
        switchTheme: const SwitchThemeData(
          thumbColor: MaterialStatePropertyAll(Colors.orange),
          trackColor: MaterialStatePropertyAll(Color(0x33FF9800)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 1                                   */
/* -------------------------------------------------------------------------- */

class Ekran1 extends StatelessWidget {
  const Ekran1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.card_giftcard, size: 96, color: Colors.orange),
              const SizedBox(height: 16),
              Text(
                'TIU’ya Hoş Geldiniz',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.orange.shade800,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Hediye göndermeyi ve almayı kolaylaştıran mini pazarın ✨',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Ekran2()),
                ),
                child: const Text('Devam Et'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 2                                   */
/* -------------------------------------------------------------------------- */

class Ekran2 extends StatefulWidget {
  const Ekran2({super.key});
  @override
  State<Ekran2> createState() => _Ekran2State();
}

class _Ekran2State extends State<Ekran2> {
  final _form = GlobalKey<FormState>();
  final _adSoyad = TextEditingController();
  final _adres = TextEditingController();
  final _kartNo = TextEditingController();
  final _cvv = TextEditingController();
  final _sk = TextEditingController(); // son kullanma (AA/YY)
  bool kvkkOkundu = false;

  @override
  void dispose() {
    _adSoyad.dispose();
    _adres.dispose();
    _kartNo.dispose();
    _cvv.dispose();
    _sk.dispose();
    super.dispose();
  }

  void _devam() {
    if (!_form.currentState!.validate()) return;
    if (!kvkkOkundu) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Devam etmek için Gizlilik Politikasını onaylayın.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bilgiler kaydedildi')),
    );
    Navigator.push(context, MaterialPageRoute(builder: (_) => const Ekran3()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hesap Aç'), actions: const [SizedBox(width: 8)]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.info_outline, color: Colors.orange),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Adres yanlış girilirse siparişiniz askıda kalır (onaylanmaz).',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 12),
            Form(
              key: _form,
              child: Column(
                children: [
                  TextFormField(
                    controller: _adSoyad,
                    decoration: const InputDecoration(labelText: 'Ad Soyad'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Zorunlu alan' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _adres,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Adres (İl / İlçe / Mahalle / Açık Adres)',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 10) ? 'Lütfen detaylı adres yazın' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _kartNo,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Kart Numarası'),
                    validator: (v) =>
                        (v == null || v.replaceAll(' ', '').length < 12) ? 'Geçerli kart girin' : null,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _sk,
                          keyboardType: TextInputType.datetime,
                          decoration: const InputDecoration(labelText: 'SKT (AA/YY)'),
                          validator: (v) => (v == null || v.trim().length < 4) ? 'Zorunlu' : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _cvv,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'CVV'),
                          validator: (v) => (v == null || v.trim().length < 3) ? 'Zorunlu' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(
                        value: kvkkOkundu,
                        onChanged: (v) => setState(() => kvkkOkundu = v ?? false),
                      ),
                      const Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'Gizlilik Politikası',
                            style: TextStyle(
                              color: Colors.orange,
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w600,
                            ),
                            children: [
                              TextSpan(
                                text:
                                    ' ve KVKK aydınlatma metnini okudum, anladım ve kabul ediyorum.',
                                style: TextStyle(
                                  color: Colors.black87,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(onPressed: _devam, child: const Text('Devam Et')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GizlilikPolitikasiSheet extends StatelessWidget {
  const GizlilikPolitikasiSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * .75,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                height: 5,
                width: 56,
                decoration: BoxDecoration(
                  color: Colors.orange.shade200,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 8),
              const Text('Gizlilik Politikası',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const Divider(),
              const Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'TIU, kullanıcı verilerinizi yalnızca sipariş süreçlerini yürütmek, teslimat ve güvenlik doğrulama için kullanır. '
                    'Kart verileri 3D Secure uyumlu aracı sağlayıcı üzerinden işlenir, TIU’da saklanmaz. '
                    'Adres doğrulama amacıyla, yazdığınız adres ile gerçek dünya kayıtlarını eşleştirebiliriz. '
                    'KVKK kapsamındaki haklarınız saklıdır.',
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kapat'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 3                                   */
/* -------------------------------------------------------------------------- */

class Ekran3 extends StatelessWidget {
  const Ekran3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bilgilendirme')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const Text(
              'Bu uygulamada, sizin belirlediğiniz kişiler — vermiş olduğunuz adres sayesinde — '
              'sadece sizin onayınız oldukça size hediye gönderebilir. '
              'Kargonuz dağıtıma çıktığında “Kargo dağıtıma çıktı” bildirimi alırsınız. '
              'Kabul ediyor musunuz?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.35),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: const BorderSide(color: Colors.orange),
                    minimumSize: const Size(120, 44),
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Ekran5()),
                  ),
                  child: const Text('Hayır'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Ekran4()),
                  ),
                  child: const Text('Evet'),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 4                                   */
/* -------------------------------------------------------------------------- */

class Ekran4 extends StatelessWidget {
  const Ekran4({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hediye Sepeti')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Ekran6()),
          ),
          child: const Text('Hediye Sepeti Oluştur'),
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 5                                   */
/* -------------------------------------------------------------------------- */

class Ekran5 extends StatelessWidget {
  const Ekran5({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seçimini Yap')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const Text('Sadece hangisini yapmak istiyorsunuz?',
                style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              icon: const Icon(Icons.card_giftcard),
              label: const Text('Sadece Hediye Almak'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Ekran5a()),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Sadece Hediye Göndermek'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Ekran5b()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ------------------------------- EKRAN 5A ---------------------------------- */

class Ekran5a extends StatelessWidget {
  const Ekran5a({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hediye Al – Sepet Kur')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Önce hediye sepetini oluştur.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Ekran6()),
              ),
              child: const Text('Hediye Sepeti Oluştur'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Arkadaşların sana istek attığı sürece sepetindekileri görebilir.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/* ------------------------------- EKRAN 5B ---------------------------------- */

class Ekran5b extends StatefulWidget {
  const Ekran5b({super.key});
  @override
  State<Ekran5b> createState() => _Ekran5bState();
}

class _Ekran5bState extends State<Ekran5b> {
  final _isim = TextEditingController();
  @override
  void dispose() {
    _isim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hediye Gönder')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Göndermek istediğiniz kişinin adını yazın:'),
            const SizedBox(height: 8),
            TextField(
              controller: _isim,
              decoration: const InputDecoration(
                hintText: 'Örn. Ayşe Yılmaz',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                FocusScope.of(context).unfocus();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('“${_isim.text}” için arama yapılıyor… (örnek)')),
                );
              },
              child: const Text('Ara'),
            ),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 6                                   */
/* -------------------------------------------------------------------------- */

enum Gender { kadin, erkek }

class Ekran6 extends StatefulWidget {
  const Ekran6({super.key});
  @override
  State<Ekran6> createState() => _Ekran6State();
}

class _Ekran6State extends State<Ekran6> {
  Gender? gender;
  final Set<String> secimler = {};

  static const tumKategoriler = <String>[
    'Kozmetik','Elektronik','Giyim','İç Giyim','Spor','Outlet',
    'Saat','Aksesuar','Kitap','Kırtasiye','Ev','Yaşam',
    'Ayakkabı','Çanta','Lüks','Hobi','Müzik','İş yerine özel',
  ];

  void _devam() {
    if (gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen Kadın/Erkek seçin.')),
      );
      return;
    }
    if (secimler.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('En az bir kategori seçin.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Ekran7(
          gender: gender!,
          categories: secimler.toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet Tercihleri')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Text('Önce cinsiyet seçimi (tek seçim):'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<Gender>(
                    value: Gender.kadin,
                    groupValue: gender,
                    title: const Text('Kadın'),
                    activeColor: Colors.orange,
                    onChanged: (v) => setState(() => gender = v),
                  ),
                ),
                Expanded(
                  child: RadioListTile<Gender>(
                    value: Gender.erkek,
                    groupValue: gender,
                    title: const Text('Erkek'),
                    activeColor: Colors.orange,
                    onChanged: (v) => setState(() => gender = v),
                  ),
                ),
              ],
            ),
            const Divider(),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Kategoriler (istediğin kadar):'),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: tumKategoriler.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final k = tumKategoriler[i];
                  final secili = secimler.contains(k);
                  return ListTile(
                    title: Text(k),
                    trailing: Icon(
                      secili ? Icons.check_circle : Icons.circle_outlined,
                      color: secili ? Colors.orange : Colors.grey,
                    ),
                    onTap: () {
                      setState(() {
                        if (secili) {
                          secimler.remove(k);
                        } else {
                          secimler.add(k);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _devam, child: const Text('Devam Et')),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 7                                   */
/* -------------------------------------------------------------------------- */

class Ekran7 extends StatefulWidget {
  final Gender gender;
  final List<String> categories;
  const Ekran7({super.key, required this.gender, required this.categories});

  @override
  State<Ekran7> createState() => _Ekran7State();
}

class _Ekran7State extends State<Ekran7> {
  final List<String> cart = [];

  List<String> _buildSuggestions() {
    final g = widget.gender == Gender.kadin ? 'Kadın' : 'Erkek';
    final List<String> items = [];
    int c = 1;
    for (final cat in widget.categories) {
      for (int i = 0; i < 6; i++) {
        items.add('$cat – $g Öneri ${c++}');
      }
    }
    return items.take(30).toList();
  }

  void addToCart(String item) {
    setState(() => cart.add(item));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sepete eklendi: $item')),
    );
  }

  void _bitti() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Ekran12()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = _buildSuggestions();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sana Özel'),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    builder: (_) => _CartSheet(items: cart),
                  );
                },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 10,
                  top: 10,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 7,
                      backgroundColor: Colors.redAccent,
                      child: Text(
                        cart.length.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Sepetim'),
        ],
        onTap: (i) {
          if (i == 1) {
            showModalBottomSheet(
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              builder: (_) => _CartSheet(items: cart),
            );
          }
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text('Sana Özel', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Seçilen: ${widget.gender == Gender.kadin ? "Kadın" : "Erkek"}, ${widget.categories.join(", ")}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text('Hediye sepeti oluşturuluyor'),
                    ),
                    const SizedBox(height: 4),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                        side: const BorderSide(color: Colors.orange),
                        minimumSize: const Size(80, 32),
                      ),
                      onPressed: _bitti,
                      child: const Text('Bitti'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: suggestions.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final item = suggestions[i];
                return ListTile(
                  leading: const Icon(Icons.star_border),
                  title: Text(item, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: const Text('Sana özel öneri'),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_shopping_cart),
                    onPressed: () => addToCart(item),
                    tooltip: 'Sepete ekle',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CartSheet extends StatelessWidget {
  final List<String> items;
  const _CartSheet({required this.items});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * .6,
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              height: 5,
              width: 56,
              decoration: BoxDecoration(
                color: Colors.orange.shade200,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Sepetim', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            const Divider(),
            if (items.isEmpty)
              const Expanded(child: Center(child: Text('Sepet boş')))
            else
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) => ListTile(
                    title: Text(items[i]),
                    trailing: const Icon(Icons.check, color: Colors.green),
                  ),
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                  EKRAN 12                                  */
/*            (Abonelik kapısı: Kullanıcı / Satıcı planı seçimi)             */
/* -------------------------------------------------------------------------- */

class Ekran12 extends StatefulWidget {
  const Ekran12({super.key});
  @override
  State<Ekran12> createState() => _Ekran12State();
}

class _Ekran12State extends State<Ekran12> {
  int secilenPlan = 0; // 0 = kullanıcı, 1 = satıcı
  bool sozlesmeOnay = false;

  void _devam() {
    if (!sozlesmeOnay) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Devam için sözleşmeyi onaylayın.')),
      );
      return;
    }
    // Ekran 12 bittikten sonra Ekran 11'e geç
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Ekran11()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final turuncuPil = BoxDecoration(
      color: Colors.orange.shade100,
      borderRadius: BorderRadius.circular(999),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('TIU Premium')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: turuncuPil,
                  child: const Text('Abonelik Gerekli',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'TIU’yu aktif kullanmak için aylık abonelik gerekir.',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _PlanTile(
              secili: secilenPlan == 0,
              baslik: 'Kullanıcı Planı',
              altBaslik: 'Alışveriş & hediye alma',
              ucret: '2 USD / ay',
              avantajlar: const [
                'Tüm kategorilerde öneriler',
                'Sepet oluşturma',
                'Temel bildirimler',
              ],
              onTap: () => setState(() => secilenPlan = 0),
            ),
            const SizedBox(height: 12),
            _PlanTile(
              secili: secilenPlan == 1,
              baslik: 'Satıcı Planı',
              altBaslik: 'Ürün yükleme & yönetim',
              ucret: '3 USD / ay',
              avantajlar: const [
                'Ürün ekleme paneli',
                'Kampanya/indirim araçları',
                'Öne çıkarma (kontenjanlı)',
              ],
              onTap: () => setState(() => secilenPlan = 1),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Checkbox(
                  value: sozlesmeOnay,
                  onChanged: (v) => setState(() => sozlesmeOnay = v ?? false),
                ),
                const Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: 'Abonelik şartları',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      ),
                      children: [
                        TextSpan(
                          text: ' ve iptal politikalarını okudum, kabul ediyorum.',
                          style: TextStyle(
                            color: Colors.black87,
                            decoration: TextDecoration.none,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange,
                      side: const BorderSide(color: Colors.orange),
                      minimumSize: const Size.fromHeight(44),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('7 gün deneme başlatıldı (örnek).')),
                      );
                      _devam();
                    },
                    child: const Text('7 Gün Ücretsiz Dene'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _devam,
                    child: Text(
                      secilenPlan == 0 ? 'Aylık 2\$ ile Devam' : 'Aylık 3\$ ile Devam',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanTile extends StatelessWidget {
  final bool secili;
  final String baslik;
  final String altBaslik;
  final String ucret;
  final List<String> avantajlar;
  final VoidCallback onTap;

  const _PlanTile({
    required this.secili,
    required this.baslik,
    required this.altBaslik,
    required this.ucret,
    required this.avantajlar,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: secili ? Colors.orange.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: secili ? Colors.orange : Colors.orange.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              secili ? Icons.radio_button_checked : Icons.radio_button_off,
              color: Colors.orange,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(baslik, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  Text(altBaslik, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 6),
                  ...avantajlar.map((a) => Row(
                        children: [
                          const Icon(Icons.check, size: 16, color: Colors.orange),
                          const SizedBox(width: 6),
                          Expanded(child: Text(a)),
                        ],
                      )),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(ucret, style: const TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   EKRAN 11                                  */
/*     (12'den sonra gelir: görünürlük seçimi + Evet/Hayır + Ara)             */
/* -------------------------------------------------------------------------- */

enum VisibilityChoice11 { herkeseAcik, hicKimse }

class Ekran11 extends StatefulWidget {
  const Ekran11({super.key});
  @override
  State<Ekran11> createState() => _Ekran11State();
}

class _Ekran11State extends State<Ekran11> {
  VisibilityChoice11? _choice;
  bool _showSearch = false;               // “Evet” denirse true
  final TextEditingController _ara = TextEditingController();
  final List<String> _eklenenKisiler = []; // Ara ile eklenenler (simülasyon)

  @override
  void dispose() {
    _ara.dispose();
    super.dispose();
  }

  Future<bool> _soruSor() async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            content: const Text(
              'Sadece sen ve belirlediğin arkadaşların arasında olan, '
              'sadece birbirinizin hesabını görebileceğiniz bir hediye sepeti '
              'oluşturmak ister misiniz?',
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hayır')),
              ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Evet')),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _handleChoice(VisibilityChoice11 c) async {
    final evet = await _soruSor();

    setState(() {
      _choice = c;
      _showSearch = evet; // Evet ise “Ara” butonu görünsün
      if (!evet) _eklenenKisiler.clear();
    });

    if (!evet) {
      if (c == VisibilityChoice11.herkeseAcik) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Görünürlük: Herkese Açık')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Görünürlük: Hiç Kimse')),
        );
      }
    } else {
      // Evet: “Ara” ile kişi eklenebilir (özel liste)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Özel liste için “Ara” butonunu kullan.')),
      );
    }
  }

  void _acAramaSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 16, right: 16, top: 16,
          bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Kişi Ara', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ara,
                    decoration: const InputDecoration(
                      hintText: 'İsim yaz',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onSubmitted: (_) => _ekleKisi(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _ekleKisi, child: const Text('Ekle')),
              ],
            ),
            const SizedBox(height: 12),
            if (_eklenenKisiler.isNotEmpty)
              SizedBox(
                height: 180,
                child: ListView.separated(
                  itemCount: _eklenenKisiler.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) => ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.orange),
                    title: Text(_eklenenKisiler[i]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _ekleKisi() {
    final ad = _ara.text.trim();
    if (ad.isEmpty) return;
    setState(() {
      _eklenenKisiler.add(ad);
      _ara.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('“$ad” eklendi (örnek).')),
    );
  }

  String _durumMetni() {
    switch (_choice) {
      case VisibilityChoice11.herkeseAcik:
        return _showSearch
            ? 'Seçim: Herkese Açık (özel liste için Ara kullanılabilir)'
            : 'Seçim: Herkese Açık';
      case VisibilityChoice11.hicKimse:
        return _showSearch
            ? 'Seçim: Hiç Kimse (özel liste için Ara kullanılabilir)'
            : 'Seçim: Hiç Kimse';
      default:
        return 'Henüz seçim yok';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ekran 11'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Screen80()),
              );
            },
            child: const Text('Ekran 8', style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Hediye sepetini kimler görsün istersin?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _SecimButonu11(
                text: 'Herkese Açık',
                icon: Icons.public,
                selected: _choice == VisibilityChoice11.herkeseAcik,
                onTap: () => _handleChoice(VisibilityChoice11.herkeseAcik),
              ),
              _SecimButonu11(
                text: 'Hiç Kimse',
                icon: Icons.lock_outline,
                selected: _choice == VisibilityChoice11.hicKimse,
                onTap: () => _handleChoice(VisibilityChoice11.hicKimse),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_durumMetni()),
          ),
          const SizedBox(height: 16),

          if (_showSearch)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _acAramaSheet,
                icon: const Icon(Icons.search),
                label: const Text('Ara'),
              ),
            ),
          const SizedBox(height: 18),
          // İstersen buradan da geçebil: (12 -> 11 -> 8 akışı garanti)
          ElevatedButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const Screen80()),
            ),
            child: const Text('Devam (Ekran 8)'),
          ),
        ],
      ),
    );
  }
}

class _SecimButonu11 extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _SecimButonu11({
    required this.text,
    required this.icon,
    required this.selected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.orange.shade50 : Colors.white,
          border: Border.all(color: selected ? Colors.orange : Colors.orange.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.orange),
            const SizedBox(width: 8),
            Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}



/* -------------------------- İstekler listesi (zil) ------------------------- */

class IsteklerEkrani extends StatefulWidget {
  final List<String> istekler;
  const IsteklerEkrani({super.key, required this.istekler});

  @override
  State<IsteklerEkrani> createState() => _IsteklerEkraniState();
}

class _IsteklerEkraniState extends State<IsteklerEkrani> {
  late List<String> _liste;

  @override
  void initState() {
    super.initState();
    _liste = List<String>.from(widget.istekler);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İstekler')),
      body: _liste.isEmpty
          ? const Center(child: Text('Şimdilik istek yok'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _liste.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final ad = _liste[i];
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.orange),
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.orange,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            ad,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => setState(() => _liste.removeAt(i)),
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(Icons.close, size: 18, color: Colors.orange),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

/* ---------------------- Hediye isteği gönder (paket) ----------------------- */

class IstekGonderEkrani extends StatefulWidget {
  const IstekGonderEkrani({super.key});
  @override
  State<IstekGonderEkrani> createState() => _IstekGonderEkraniState();
}

class _IstekGonderEkraniState extends State<IstekGonderEkrani> {
  final _isim = TextEditingController();
  final List<String> gonderilenler = [];

  @override
  void dispose() {
    _isim.dispose();
    super.dispose();
  }

  void _gonder() {
    final ad = _isim.text.trim();
    if (ad.isEmpty) return;
    setState(() {
      gonderilenler.add(ad);
      _isim.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('“$ad” kişisine istek gönderildi (örnek).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İstek Gönder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _isim,
              decoration: const InputDecoration(
                hintText: 'İsim yaz ve gönder',
                prefixIcon: Icon(Icons.person_add_alt_1),
              ),
              onSubmitted: (_) => _gonder(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _gonder, child: const Text('Gönder')),
            const Divider(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Gönderilen İstekler',
                  style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: gonderilenler.isEmpty
                  ? const Center(child: Text('Henüz gönderi yok'))
                  : ListView.builder(
                      itemCount: gonderilenler.length,
                      itemBuilder: (context, i) => ListTile(
                        leading: const Icon(Icons.check_circle, color: Colors.orange),
                        title: Text(gonderilenler[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/* --------------------------- Profil hızlı menü ----------------------------- */

class ProfilHizliMenu extends StatelessWidget {
  const ProfilHizliMenu();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SizedBox(
          height: 280,
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                height: 5,
                width: 56,
                decoration: BoxDecoration(
                  color: Colors.orange.shade200,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Hızlı İşlemler',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.local_shipping_outlined, color: Colors.orange),
                title: const Text('Hediye siparişini takip et'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SiparisTakipEkrani()));
                },
              ),
              ListTile(
                leading: const Icon(Icons.send, color: Colors.orange),
                title: const Text('Sipariş Gönder'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SiparisGonderEkrani()));
                },
              ),
              ListTile(
                leading: const Icon(Icons.history, color: Colors.orange),
                title: const Text('Gönderdiğin siparişler'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const GonderilenlerEkrani()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------------- Takip / Gönder / Geçmiş ekranları ----------------- */

class SiparisTakipEkrani extends StatelessWidget {
  const SiparisTakipEkrani({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Siparişim Nerede?')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.inventory_2_outlined),
            title: Text('Sipariş #12345'),
            subtitle: Text('Paketleniyor • Tahmini teslim: 2-3 gün'),
          ),
          ListTile(
            leading: Icon(Icons.local_shipping_outlined),
            title: Text('Sipariş #12312'),
            subtitle: Text('Kargoda • Tahmini teslim: yarın'),
          ),
          ListTile(
            leading: Icon(Icons.home_outlined),
            title: Text('Sipariş #12298'),
            subtitle: Text('Teslim edildi'),
          ),
        ],
      ),
    );
  }
}

class SiparisGonderEkrani extends StatelessWidget {
  const SiparisGonderEkrani({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sipariş Gönder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Göndereceğin kişiyi seç ve detayları gir.'),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Kişi / Kullanıcı adı',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Not (opsiyonel)',
                prefixIcon: Icon(Icons.edit_outlined),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sipariş oluşturuldu (örnek).')),
              );
            }, child: const Text('Gönder')),
          ],
        ),
      ),
    );
  }
}

class GonderilenlerEkrani extends StatelessWidget {
  const GonderilenlerEkrani({super.key});
  @override
  Widget build(BuildContext context) {
    final liste = List.generate(
      8,
      (i) => 'Kişi ${i + 1} — Ürün ${String.fromCharCode(65 + i)}',
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Gönderilen Siparişler')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: liste.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.person_outline),
          title: Text(liste[i]),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}