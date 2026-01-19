import 'package:flutter/material.dart';
import 'ekran_sepet_basarili.dart';

class Ekran12 extends StatefulWidget {
  const Ekran12({super.key});

  @override
  State<Ekran12> createState() => _Ekran12State();
}

class _Ekran12State extends State<Ekran12>
    with SingleTickerProviderStateMixin {
  bool _loading = false;

  // Yeni: Ürün ekleme + belge kontrol
  bool _planSecildi = false;
  bool _urunEklendi = false;
  bool _belgeYuklendi = false;
  String _urunAdi = '';
  String _urunFiyati = '';

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _sepetOlustur() async {
    setState(() => _loading = true);

    /// ⛓️ BACKEND ÇAĞRISI (simülasyon)
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const SepetBasariliEkrani(),
      ),
    );
  }

  void _urunEkleDialog() {
    final urunAdiController = TextEditingController(text: _urunAdi);
    final urunFiyatiController = TextEditingController(text: _urunFiyati);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ürün Ekle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: urunAdiController,
              decoration: const InputDecoration(
                labelText: 'Ürün Adı',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: urunFiyatiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Fiyat (₺)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _urunAdi = urunAdiController.text.trim();
                _urunFiyati = urunFiyatiController.text.trim();
                _urunEklendi = _urunAdi.isNotEmpty && _urunFiyati.isNotEmpty;
              });
              Navigator.pop(context);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  void _belgeYukleDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Gerekli İzin/Belge Yükle'),
        content: const Text(
          'Trendyol veya platform gereklilikleri için gerekli izin/ belgeyi yükleyin.\n\n'
          'Bu örnekte simülasyon olarak “Yükle” tuşuna basmak yeterli.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _belgeYuklendi = true;
              });
              Navigator.pop(context);
            },
            child: const Text('Yükle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool _canCreateBasket = _urunEklendi && _belgeYuklendi;

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text('Hediye Sepeti'),
        backgroundColor: Colors.orange,
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_loading) ...[
                  RotationTransition(
                    turns: _animController,
                    child: const Icon(
                      Icons.shopping_basket,
                      size: 80,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Hediye sepetin oluşturuluyor...',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Lütfen bekle',
                    style: TextStyle(fontSize: 16),
                  ),
                ] else ...[
                  const Icon(
                    Icons.card_giftcard,
                    size: 100,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Hediye sepetini oluşturmaya hazırsın 🎁',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Plan Seç
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _planSecildi = true;
                      });
                    },
                    child: const Text('Satıcı Planı Seç'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                  ),

                  const SizedBox(height: 12),
                  if (_planSecildi) ...[
                    ElevatedButton(
                      onPressed: _urunEkleDialog,
                      child: Text(_urunEklendi
                          ? 'Ürün Düzenle: $_urunAdi'
                          : 'Ürün Ekle'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _belgeYukleDialog,
                      child: Text(_belgeYuklendi
                          ? 'Belge Yüklendi ✅'
                          : 'Gerekli İzin/Belge Yükle'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),

          // SAĞ ALT BUTON
          Positioned(
            right: 20,
            bottom: 20,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Sepeti Oluştur'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _canCreateBasket ? Colors.orange : Colors.grey,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: _canCreateBasket && !_loading ? _sepetOlustur : null,
            ),
          ),
        ],
      ),
    );
  }
}