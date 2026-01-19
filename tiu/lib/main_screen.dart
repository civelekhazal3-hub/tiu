import 'package:flutter/material.dart';


// ==================== MODELLER ====================

class Category {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  Category({required this.id, required this.name, required this.icon, required this.color});
}

class Product {
  final int id;
  final String name;
  final String price;
  final String oldPrice;
  final String discount;
  final IconData icon;
  final double rating;
  final int reviews;
  final String category;
  final String brand;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.icon,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.brand,
    this.isFavorite = false,
  });
}

class Kargo {
  final int id;
  final String from;
  final String status;
  final String statusText;
  final String product;
  final String estimatedDelivery;
  final String trackingNo;
  final int progress;
  final String location;

  Kargo({
    required this.id,
    required this.from,
    required this.status,
    required this.statusText,
    required this.product,
    required this.estimatedDelivery,
    required this.trackingNo,
    required this.progress,
    required this.location,
  });
}

class Istek {
  final int id;
  final String from;
  final String message;
  final String date;
  final String category;

  Istek({required this.id, required this.from, required this.message, required this.date, required this.category});
}

class Arkadas {
  final int id;
  final String name;
  final String avatar;
  final List<String> sepet;

  Arkadas({required this.id, required this.name, required this.avatar, required this.sepet});
}

// ==================== VERİLER ====================

final List<Category> categories = [
  Category(id: 'all', name: 'Tümü', icon: Icons.apps, color: Color(0xFFFF6B35)),
  Category(id: 'elektronik', name: 'Elektronik', icon: Icons.laptop, color: Color(0xFF2196F3)),
  Category(id: 'moda', name: 'Moda', icon: Icons.checkroom, color: Color(0xFFE91E63)),
  Category(id: 'ev', name: 'Ev & Yaşam', icon: Icons.chair, color: Color(0xFF4CAF50)),
  Category(id: 'kozmetik', name: 'Kozmetik', icon: Icons.face_retouching_natural, color: Color(0xFF9C27B0)),
  Category(id: 'spor', name: 'Spor', icon: Icons.fitness_center, color: Color(0xFFFF9800)),
  Category(id: 'aksesuar', name: 'Aksesuar', icon: Icons.watch, color: Color(0xFF00BCD4)),
];

final List<Product> allProducts = [
  Product(id: 1, name: 'Kablosuz Kulaklık', price: '799', oldPrice: '1.299', discount: '38', icon: Icons.headphones, rating: 4.8, reviews: 1250, category: 'elektronik', brand: 'Sony'),
  Product(id: 2, name: 'Akıllı Saat', price: '1.499', oldPrice: '2.199', discount: '32', icon: Icons.watch, rating: 4.6, reviews: 890, category: 'elektronik', brand: 'Samsung', isFavorite: true),
  Product(id: 3, name: 'Bluetooth Hoparlör', price: '649', oldPrice: '999', discount: '35', icon: Icons.speaker, rating: 4.7, reviews: 567, category: 'elektronik', brand: 'JBL'),
  Product(id: 4, name: 'Tablet', price: '4.999', oldPrice: '6.499', discount: '23', icon: Icons.tablet_android, rating: 4.9, reviews: 2100, category: 'elektronik', brand: 'Apple', isFavorite: true),
  Product(id: 5, name: 'Çanta', price: '599', oldPrice: '899', discount: '33', icon: Icons.shopping_bag, rating: 4.7, reviews: 445, category: 'moda', brand: 'Guess'),
  Product(id: 6, name: 'Güneş Gözlüğü', price: '349', oldPrice: '549', discount: '36', icon: Icons.wb_sunny, rating: 4.4, reviews: 320, category: 'moda', brand: 'Ray-Ban', isFavorite: true),
  Product(id: 7, name: 'Cüzdan', price: '299', oldPrice: '449', discount: '33', icon: Icons.wallet, rating: 4.6, reviews: 678, category: 'moda', brand: 'Tommy'),
  Product(id: 8, name: 'Ayakkabı', price: '899', oldPrice: '1.399', discount: '36', icon: Icons.snowshoeing, rating: 4.5, reviews: 1890, category: 'moda', brand: 'Nike'),
  Product(id: 9, name: 'Parfüm Seti', price: '449', oldPrice: '699', discount: '36', icon: Icons.sanitizer, rating: 4.9, reviews: 2340, category: 'kozmetik', brand: 'Chanel', isFavorite: true),
  Product(id: 10, name: 'Cilt Bakım Seti', price: '299', oldPrice: '499', discount: '40', icon: Icons.face, rating: 4.8, reviews: 1567, category: 'kozmetik', brand: 'L\'Oreal'),
  Product(id: 11, name: 'Kahve Makinesi', price: '1.299', oldPrice: '1.899', discount: '32', icon: Icons.coffee, rating: 4.8, reviews: 1234, category: 'ev', brand: 'DeLonghi'),
  Product(id: 12, name: 'Yoga Matı', price: '199', oldPrice: '349', discount: '43', icon: Icons.self_improvement, rating: 4.7, reviews: 678, category: 'spor', brand: 'Nike'),
  Product(id: 13, name: 'Kol Saati', price: '899', oldPrice: '1.299', discount: '31', icon: Icons.watch, rating: 4.8, reviews: 567, category: 'aksesuar', brand: 'Fossil'),
  Product(id: 14, name: 'Bileklik Set', price: '149', oldPrice: '249', discount: '40', icon: Icons.circle_outlined, rating: 4.5, reviews: 345, category: 'aksesuar', brand: 'Pandora'),
];

final List<Kargo> kargolar = [
  Kargo(id: 1, from: 'Ali Yılmaz', status: 'transit', statusText: 'Yolda', product: 'Kablosuz Kulaklık', estimatedDelivery: '17 Ocak 2025', trackingNo: 'TR123456789', progress: 65, location: 'İstanbul Dağıtım Merkezi'),
  Kargo(id: 2, from: 'Ayşe Demir', status: 'preparing', statusText: 'Hazırlanıyor', product: 'Parfüm Seti', estimatedDelivery: '19 Ocak 2025', trackingNo: 'TR987654321', progress: 25, location: 'Satıcıda'),
  Kargo(id: 3, from: 'Mehmet Kaya', status: 'delivered', statusText: 'Teslim Edildi', product: 'Akıllı Saat', estimatedDelivery: '12 Ocak 2025', trackingNo: 'TR456789123', progress: 100, location: 'Teslim Edildi'),
];

final List<Istek> istekler = [
  Istek(id: 1, from: 'Zeynep Ak', message: 'Doğum günüm için sürpriz bekliyorum 🎂', date: '2 saat önce', category: 'Moda'),
  Istek(id: 2, from: 'Can Yılmaz', message: 'Yeni eve taşındım, dekorasyon önerileri?', date: '5 saat önce', category: 'Ev & Yaşam'),
  Istek(id: 3, from: 'Elif Demir', message: 'Spor yapmaya başlıyorum, ekipman lazım', date: '1 gün önce', category: 'Spor'),
  Istek(id: 4, from: 'Burak Kaya', message: 'Teknoloji meraklısıyım 🎧', date: '2 gün önce', category: 'Elektronik'),
];

final List<Arkadas> arkadaslar = [
  Arkadas(id: 1, name: 'Veli Yıldız', avatar: 'V', sepet: ['Kablosuz Kulaklık', 'Akıllı Saat', 'Parfüm Seti']),
  Arkadas(id: 2, name: 'Ayşe Demir', avatar: 'A', sepet: ['Çanta', 'Güneş Gözlüğü', 'Cilt Bakım Seti']),
  Arkadas(id: 3, name: 'Mehmet Kaya', avatar: 'M', sepet: ['Tablet', 'Bluetooth Hoparlör']),
  Arkadas(id: 4, name: 'Zeynep Ak', avatar: 'Z', sepet: ['Yoga Matı', 'Spor Çantası', 'Bileklik Set']),
];

final Map<String, List<Map<String, dynamic>>> urunlerByCategory = {
  'elektronik': [
    {'id': 1, 'name': 'Kablosuz Kulaklık', 'price': '799', 'icon': Icons.headphones, 'brand': 'Sony'},
    {'id': 2, 'name': 'Akıllı Saat', 'price': '1.499', 'icon': Icons.watch, 'brand': 'Samsung'},
    {'id': 3, 'name': 'Bluetooth Hoparlör', 'price': '649', 'icon': Icons.speaker, 'brand': 'JBL'},
    {'id': 4, 'name': 'Tablet', 'price': '4.999', 'icon': Icons.tablet_android, 'brand': 'Apple'},
  ],
  'moda': [
    {'id': 5, 'name': 'Çanta', 'price': '599', 'icon': Icons.shopping_bag, 'brand': 'Guess'},
    {'id': 6, 'name': 'Güneş Gözlüğü', 'price': '349', 'icon': Icons.wb_sunny, 'brand': 'Ray-Ban'},
    {'id': 7, 'name': 'Cüzdan', 'price': '299', 'icon': Icons.wallet, 'brand': 'Tommy'},
    {'id': 8, 'name': 'Ayakkabı', 'price': '899', 'icon': Icons.snowshoeing, 'brand': 'Nike'},
  ],
  'ev': [
    {'id': 9, 'name': 'Dekoratif Mum Seti', 'price': '149', 'icon': Icons.local_fire_department, 'brand': 'Yankee'},
    {'id': 10, 'name': 'Kahve Makinesi', 'price': '1.299', 'icon': Icons.coffee, 'brand': 'DeLonghi'},
  ],
  'kozmetik': [
    {'id': 11, 'name': 'Parfüm Seti', 'price': '449', 'icon': Icons.sanitizer, 'brand': 'Chanel'},
    {'id': 12, 'name': 'Cilt Bakım Seti', 'price': '299', 'icon': Icons.face, 'brand': 'L\'Oreal'},
  ],
  'spor': [
    {'id': 13, 'name': 'Yoga Matı', 'price': '199', 'icon': Icons.self_improvement, 'brand': 'Nike'},
    {'id': 14, 'name': 'Spor Çantası', 'price': '299', 'icon': Icons.sports_handball, 'brand': 'Adidas'},
  ],
  'aksesuar': [
    {'id': 15, 'name': 'Bileklik Set', 'price': '149', 'icon': Icons.circle_outlined, 'brand': 'Pandora'},
    {'id': 16, 'name': 'Kol Saati', 'price': '899', 'icon': Icons.watch, 'brand': 'Fossil'},
  ],
};

// ==================== ANA EKRAN ====================

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  String _selectedCategory = 'all';
  List<Product> _products = List.from(allProducts);

  void _toggleFavorite(int productId) {
    setState(() {
      final product = _products.firstWhere((p) => p.id == productId);
      product.isFavorite = !product.isFavorite;
    });
  }

  List<Product> get _filteredProducts {
    if (_selectedCategory == 'all') return _products;
    return _products.where((p) => p.category == _selectedCategory).toList();
  }

  List<Product> get _favoriteProducts => _products.where((p) => p.isFavorite).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _buildBody()),
      floatingActionButton: _currentIndex == 0 ? _buildFAB(context) : null,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeScreen();
      case 1:
        return FavorilerimScreen(products: _favoriteProducts, onToggleFavorite: _toggleFavorite);
      case 2:
        return const ProfilScreen();
      default:
        return _buildHomeScreen();
    }
  }

  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HediyeSepetiScreen())),
      backgroundColor: const Color(0xFFE91E63),
      icon: const Icon(Icons.card_giftcard, color: Colors.white),
      label: const Text('Hediye Sepetimi Oluştur', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (i) => setState(() => _currentIndex = i),
      selectedItemColor: const Color(0xFFFF6B35),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorilerim'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }

  Widget _buildHomeScreen() {
    return Column(
      children: [
        _buildHeader(),
        _buildQuickActions(),
        _buildCategories(),
        Expanded(child: _buildProductList()),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                Icon(Icons.card_giftcard, size: 28, color: Color(0xFFFF6B35)),
                SizedBox(width: 8),
                Text('Tio', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFFFF6B35))),
              ]),
              Row(children: [
                _buildIconBtn(Icons.notifications_outlined, '3'),
                SizedBox(width: 8),
                _buildIconBtn(Icons.shopping_cart_outlined, '2'),
              ]),
            ],
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Text('Hediye ara...', style: TextStyle(color: Colors.grey)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildIconBtn(IconData icon, String badge) {
    return Stack(children: [
      Container(
        width: 44, height: 44,
        decoration: BoxDecoration(color: Color(0xFFF5F5F5), shape: BoxShape.circle),
        child: Icon(icon, color: Color(0xFF333333)),
      ),
      Positioned(right: 6, top: 6, child: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        child: Text(badge, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
      )),
    ]);
  }

  Widget _buildQuickActions() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(color: Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Expanded(child: _buildQuickAction(Icons.local_shipping, 'Kargolarım', '2 aktif kargo', Color(0xFFFF6B35), () => Navigator.push(context, MaterialPageRoute(builder: (_) => KargolarimScreen())))),
        Container(width: 1, height: 50, color: Color(0xFFEEE)),
        Expanded(child: _buildQuickAction(Icons.favorite, 'İsteklerim', '5 istek bekliyor', Color(0xFFE91E63), () => Navigator.push(context, MaterialPageRoute(builder: (_) => IsteklerimScreen())))),
      ]),
    );
  }

  Widget _buildQuickAction(IconData icon, String title, String subtitle, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color),
          ),
          SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
            Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 11)),
          ])),
          Icon(Icons.chevron_right, color: Colors.grey[300]),
        ]),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (ctx, i) {
          final cat = categories[i];
          final sel = _selectedCategory == cat.id;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat.id),
            child: Container(
              margin: EdgeInsets.only(right: 8),
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: sel ? Color(0xFFFF6B35) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: Row(children: [
                Icon(cat.icon, size: 18, color: sel ? Colors.white : Color(0xFFFF6B35)),
                SizedBox(width: 6),
                Text(cat.name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : Color(0xFFFF6B35))),
              ]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductList() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _buildBanner(),
        SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Popüler Hediyeler', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          Text('${_filteredProducts.length} ürün', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ]),
        SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.65),
          itemCount: _filteredProducts.length,
          itemBuilder: (ctx, i) => _buildProductCard(_filteredProducts[i]),
        ),
        SizedBox(height: 80),
      ]),
    );
  }

  Widget _buildBanner() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(color: Color(0xFFFF6B35), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
            child: Text('ÖZEL FIRSAT', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
          ),
          SizedBox(height: 8),
          Text('Yeni Sezon\nHediyeleri', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.2)),
          SizedBox(height: 6),
          Text('%50\'ye varan indirim', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
          SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Color(0xFFFF6B35), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
            child: Text('Keşfet', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ])),
        Icon(Icons.card_giftcard, size: 80, color: Colors.white.withOpacity(0.3)),
      ]),
    );
  }

  Widget _buildProductCard(Product p) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: Offset(0, 2))]),
      child: Stack(children: [
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(height: 80, width: double.infinity, decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(12)), child: Icon(p.icon, size: 48, color: Color(0xFFFF6B35))),
            SizedBox(height: 10),
            Text(p.brand, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey)),
            Text(p.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
            SizedBox(height: 4),
            Row(children: [Icon(Icons.star, size: 12, color: Color(0xFFFFB800)), SizedBox(width: 4), Text('${p.rating}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)), Text(' (${p.reviews})', style: TextStyle(fontSize: 11, color: Colors.grey))]),
            SizedBox(height: 6),
            Text('${p.oldPrice} TL', style: TextStyle(fontSize: 12, color: Colors.grey, decoration: TextDecoration.lineThrough)),
            Text('${p.price} TL', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFFFF6B35))),
            SizedBox(height: 6),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.local_shipping, size: 12, color: Color(0xFF4CAF50)), SizedBox(width: 4), Text('Ücretsiz Kargo', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF4CAF50)))]),
            ),
          ]),
        ),
        Positioned(top: 10, left: 10, child: Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)), child: Text('%${p.discount}', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)))),
        Positioned(top: 10, right: 10, child: GestureDetector(
          onTap: () => _toggleFavorite(p.id),
          child: Container(width: 32, height: 32, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]), child: Icon(p.isFavorite ? Icons.favorite : Icons.favorite_border, size: 20, color: Color(0xFFE91E63))),
        )),
      ]),
    );
  }
}

// ==================== KARGOLARIM EKRANI ====================

class KargolarimScreen extends StatelessWidget {
  const KargolarimScreen({super.key});

  Color _getStatusColor(String s) => s == 'transit' ? Color(0xFF2196F3) : s == 'preparing' ? Color(0xFFFF9800) : Color(0xFF4CAF50);
  IconData _getStatusIcon(String s) => s == 'transit' ? Icons.local_shipping : s == 'preparing' ? Icons.inventory_2 : Icons.check_circle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kargolarım', style: TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.w700)), backgroundColor: Colors.white, elevation: 0, iconTheme: IconThemeData(color: Colors.black)),
      body: ListView(padding: EdgeInsets.all(16), children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(16)),
          child: Row(children: [Icon(Icons.notifications_active, color: Color(0xFFFF6B35)), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Bildirimler Açık', style: TextStyle(fontWeight: FontWeight.w700)), Text('Kargo durumları hakkında bildirim alacaksınız', style: TextStyle(fontSize: 12, color: Colors.grey))]))]),
        ),
        SizedBox(height: 16),
        ...kargolar.map((k) => _buildKargoCard(context, k)).toList(),
      ]),
    );
  }

  Widget _buildKargoCard(BuildContext ctx, Kargo k) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(backgroundColor: Color(0xFFFF6B35), child: Text(k.from[0], style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Gönderen', style: TextStyle(fontSize: 11, color: Colors.grey)), Text(k.from, style: TextStyle(fontWeight: FontWeight.w600))])),
          Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: _getStatusColor(k.status).withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Row(children: [Icon(_getStatusIcon(k.status), size: 16, color: _getStatusColor(k.status)), SizedBox(width: 4), Text(k.statusText, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _getStatusColor(k.status)))])),
        ]),
        SizedBox(height: 12),
        Container(padding: EdgeInsets.all(10), decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(10)), child: Row(children: [Icon(Icons.card_giftcard, color: Color(0xFFFF6B35)), SizedBox(width: 8), Text(k.product, style: TextStyle(fontWeight: FontWeight.w600))])),
        SizedBox(height: 12),
        Row(children: [Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(3), child: LinearProgressIndicator(value: k.progress / 100, backgroundColor: Color(0xFFEEE), valueColor: AlwaysStoppedAnimation(_getStatusColor(k.status)), minHeight: 6))), SizedBox(width: 10), Text('${k.progress}%', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))]),
        SizedBox(height: 12),
        _buildDetail(Icons.location_on, k.location),
        SizedBox(height: 6),
        _buildDetail(Icons.calendar_today, 'Tahmini: ${k.estimatedDelivery}'),
        SizedBox(height: 6),
        _buildDetail(Icons.qr_code, k.trackingNo),
        SizedBox(height: 12),
        SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.map, color: Colors.white), label: Text('Haritada Takip Et', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B35), padding: EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
      ]),
    );
  }

  Widget _buildDetail(IconData i, String t) => Row(children: [Icon(i, size: 16, color: Colors.grey), SizedBox(width: 8), Text(t, style: TextStyle(color: Colors.grey[600], fontSize: 13))]);
}

// ==================== İSTEKLERİM EKRANI ====================

class IsteklerimScreen extends StatefulWidget {
  const IsteklerimScreen({super.key});
  @override
  State<IsteklerimScreen> createState() => _IsteklerimScreenState();
}

class _IsteklerimScreenState extends State<IsteklerimScreen> {
  Color _getCatColor(String c) => c == 'Moda' ? Color(0xFFE91E63) : c == 'Ev & Yaşam' ? Color(0xFF4CAF50) : c == 'Spor' ? Color(0xFF2196F3) : c == 'Elektronik' ? Color(0xFFFF9800) : Color(0xFF9C27B0);

  void _showSendModal() {
    showModalBottomSheet(context: context, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))), builder: (ctx) => Container(
      padding: EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('İstek Gönder', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), IconButton(icon: Icon(Icons.close), onPressed: () => Navigator.pop(ctx))]),
        TextField(decoration: InputDecoration(hintText: 'İsim ara...', prefixIcon: Icon(Icons.search), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
        SizedBox(height: 16),
        ...arkadaslar.map((a) => ListTile(
          leading: CircleAvatar(backgroundColor: Color(0xFFFF6B35), child: Text(a.avatar, style: TextStyle(color: Colors.white))),
          title: Text(a.name),
          trailing: IconButton(icon: Icon(Icons.send_rounded, color: Color(0xFFE91E63)), onPressed: () { Navigator.pop(ctx); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${a.name} kişisine istek gönderildi! 🎉'))); }),
        )).toList(),
      ]),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('İsteklerim', style: TextStyle(color: Color(0xFFE91E63), fontWeight: FontWeight.w700)), backgroundColor: Colors.white, elevation: 0, iconTheme: IconThemeData(color: Colors.black)),
      body: ListView(padding: EdgeInsets.all(16), children: [
        GestureDetector(
          onTap: _showSendModal,
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Color(0xFFE91E63), width: 2)),
            child: Row(children: [CircleAvatar(backgroundColor: Color(0xFFE91E63), radius: 25, child: Icon(Icons.send, color: Colors.white)), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('İstek Gönder', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)), Text('Arkadaşlarından hediye iste', style: TextStyle(color: Colors.grey, fontSize: 13))])), Icon(Icons.chevron_right, color: Color(0xFFE91E63))]),
          ),
        ),
        SizedBox(height: 20),
        Row(children: [Text('Gelen İstekler', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)), SizedBox(width: 8), Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Color(0xFFE91E63), borderRadius: BorderRadius.circular(12)), child: Text('${istekler.length}', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)))]),
        SizedBox(height: 12),
        ...istekler.map((i) => _buildIstekCard(i)).toList(),
      ]),
    );
  }

  Widget _buildIstekCard(Istek i) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [CircleAvatar(backgroundColor: Color(0xFFE91E63), child: Text(i.from[0], style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(i.from, style: TextStyle(fontWeight: FontWeight.w600)), Text(i.date, style: TextStyle(fontSize: 12, color: Colors.grey))])), Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: _getCatColor(i.category).withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Text(i.category, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _getCatColor(i.category))))]),
        SizedBox(height: 12),
        Text(i.message, style: TextStyle(color: Colors.grey[600], height: 1.4)),
        SizedBox(height: 12),
        Row(children: [
          Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.card_giftcard, size: 18, color: Color(0xFFFF6B35)), label: Text('Hediye Gönder', style: TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.w600, fontSize: 13)), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFF5F0), elevation: 0, padding: EdgeInsets.symmetric(vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))))),
          SizedBox(width: 10),
          Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.message, size: 18, color: Colors.grey), label: Text('Mesaj', style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600, fontSize: 13)), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFF5F5F5), elevation: 0, padding: EdgeInsets.symmetric(vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))))),
        ]),
      ]),
    );
  }
}

// ==================== FAVORİLERİM EKRANI ====================

class FavorilerimScreen extends StatelessWidget {
  final List<Product> products;
  final Function(int) onToggleFavorite;
  const FavorilerimScreen({super.key, required this.products, required this.onToggleFavorite});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        padding: EdgeInsets.all(16), color: Colors.white,
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Favorilerim', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFE91E63))), Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Color(0xFFE91E63), borderRadius: BorderRadius.circular(12)), child: Text('${products.length}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)))]),
      ),
      Expanded(child: products.isEmpty
        ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 120, height: 120, decoration: BoxDecoration(color: Color(0xFFF5F5F5), shape: BoxShape.circle), child: Icon(Icons.favorite_border, size: 60, color: Colors.grey[300])), SizedBox(height: 20), Text('Henüz favori ürün yok', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), SizedBox(height: 8), Text('Beğendiğiniz ürünleri kalp ikonuna\nbasarak favorilere ekleyin', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))]))
        : GridView.builder(
            padding: EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.6),
            itemCount: products.length,
            itemBuilder: (ctx, i) => _buildFavCard(products[i]),
          ),
      ),
    ]);
  }

  Widget _buildFavCard(Product p) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: Offset(0, 2))]),
      child: Stack(children: [
        Padding(padding: EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(height: 80, width: double.infinity, decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(12)), child: Icon(p.icon, size: 48, color: Color(0xFFFF6B35))),
          SizedBox(height: 10),
          Text(p.brand, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey)),
          Text(p.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
          SizedBox(height: 4),
          Row(children: [Icon(Icons.star, size: 12, color: Color(0xFFFFB800)), SizedBox(width: 4), Text('${p.rating}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))]),
          SizedBox(height: 4),
          Text('${p.oldPrice} TL', style: TextStyle(fontSize: 12, color: Colors.grey, decoration: TextDecoration.lineThrough)),
          Text('${p.price} TL', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFFFF6B35))),
          SizedBox(height: 8),
          SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.add_shopping_cart, size: 16, color: Colors.white), label: Text('Sepete Ekle', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B35), padding: EdgeInsets.symmetric(vertical: 8), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))))),
        ])),
        Positioned(top: 10, left: 10, child: Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)), child: Text('%${p.discount}', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)))),
        Positioned(top: 10, right: 10, child: GestureDetector(onTap: () => onToggleFavorite(p.id), child: Container(width: 32, height: 32, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]), child: Icon(Icons.favorite, size: 20, color: Color(0xFFE91E63))))),
      ]),
    );
  }
}

// ==================== PROFİL EKRANI ====================

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  bool _editing = false;
  String _name = 'Kullanıcı Adı', _email = 'kullanici@email.com', _phone = '05XX XXX XX XX', _address = 'İstanbul, Türkiye';

  final _menu = [
    {'icon': Icons.inventory_2, 'title': 'Siparişlerim', 'badge': '3'},
    {'icon': Icons.location_on, 'title': 'Adreslerim', 'badge': null},
    {'icon': Icons.credit_card, 'title': 'Ödeme Yöntemlerim', 'badge': null},
    {'icon': Icons.notifications, 'title': 'Bildirim Ayarları', 'badge': null},
    {'icon': Icons.help, 'title': 'Yardım ve Destek', 'badge': null},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: Column(children: [
      Container(padding: EdgeInsets.all(16), color: Colors.white, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFFF6B35))), TextButton(onPressed: () => setState(() => _editing = !_editing), child: Text(_editing ? 'İptal' : 'Düzenle', style: TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.w600)))])),
      Container(width: double.maxFinite, padding: EdgeInsets.symmetric(vertical: 30), color: Colors.white, child: Column(children: [
        Stack(children: [
          CircleAvatar(radius: 50, backgroundColor: Color(0xFFFF6B35), child: Icon(Icons.person, size: 60, color: Colors.white)),
          Positioned(bottom: 0, right: 0, child: GestureDetector(
            onTap: () => showDialog(context: context, builder: (c) => AlertDialog(title: Text('Fotoğraf Değiştir'), content: Text('Profil fotoğrafınızı nasıl değiştirmek istersiniz?'), actions: [TextButton(onPressed: () => Navigator.pop(c), child: Text('Kamera')), TextButton(onPressed: () => Navigator.pop(c), child: Text('Galeri'))])),
            child: Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: Color(0xFFE91E63), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)), child: Icon(Icons.camera_alt, size: 16, color: Colors.white)),
          )),
        ]),
        SizedBox(height: 16),
        Text(_name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        Text(_email, style: TextStyle(color: Colors.grey)),
      ])),
      SizedBox(height: 12),
      Container(width: double.maxFinite, padding: EdgeInsets.all(16), color: Colors.white, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Kişisel Bilgiler', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        SizedBox(height: 16),
        _buildField('Ad Soyad', _name, (v) => _name = v),
        _buildField('E-posta', _email, (v) => _email = v),
        _buildField('Telefon', _phone, (v) => _phone = v),
        _buildField('Adres', _address, (v) => _address = v),
        if (_editing) Padding(padding: EdgeInsets.only(top: 16), child: SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () { setState(() => _editing = false); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profil güncellendi!'))); }, style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFF6B35), padding: EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: Text('Kaydet', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16))))),
      ])),
      SizedBox(height: 12),
      Container(color: Colors.white, child: Column(children: _menu.map((m) => ListTile(
        leading: Container(width: 40, height: 40, decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(10)), child: Icon(m['icon'] as IconData, color: Color(0xFFFF6B35))),
        title: Text(m['title'] as String),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [if (m['badge'] != null) Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)), child: Text(m['badge'] as String, style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))), Icon(Icons.chevron_right, color: Colors.grey[300])]),
      )).toList())),
      SizedBox(height: 12),
      Container(color: Colors.white, child: ListTile(leading: Icon(Icons.logout, color: Colors.red), title: Text('Çıkış Yap', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600)), onTap: () {})),
      SizedBox(height: 40),
    ]));
  }

  Widget _buildField(String lbl, String val, Function(String) onChange) {
    return Padding(padding: EdgeInsets.only(bottom: 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(lbl, style: TextStyle(fontSize: 12, color: Colors.grey)),
      SizedBox(height: 6),
      _editing ? TextField(controller: TextEditingController(text: val), onChanged: onChange, decoration: InputDecoration(filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12))) : Text(val, style: TextStyle(fontSize: 15)),
    ]));
  }
}

// ==================== HEDİYE SEPETİ EKRANI ====================

class HediyeSepetiScreen extends StatefulWidget {
  const HediyeSepetiScreen({super.key});
  @override
  State<HediyeSepetiScreen> createState() => _HediyeSepetiScreenState();
}

class _HediyeSepetiScreenState extends State<HediyeSepetiScreen> {
  String _screen = 'main';
  Arkadas? _selectedArkadas;
  List<String> _selectedKategoriler = [];
  List<int> _sepet = [];
  String _searchQuery = '';

List<Map<String, dynamic>> get _filteredUrunler =>
    _selectedKategoriler
        .expand((k) => urunlerByCategory[k] ?? [])
        .cast<Map<String, dynamic>>()
        .toList();
  List<Arkadas> get _filteredArkadaslar => arkadaslar.where((a) => a.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

  void _back() {
    setState(() {
      if (_screen == 'arkadasSepetleri' || _screen == 'ozelKisiSec' || _screen == 'kategoriSec') _screen = 'main';
      else if (_screen == 'arkadasDetay') { _screen = 'arkadasSepetleri'; _selectedArkadas = null; }
      else if (_screen == 'ozelKategori') _screen = 'ozelKisiSec';
      else if (_screen == 'ozelUrunler') _screen = 'ozelKategori';
      else if (_screen == 'urunler') _screen = 'kategoriSec';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _screen != 'main' ? IconButton(icon: Icon(Icons.arrow_back), onPressed: _back) : null,
        title: Text('Hediye Sepeti', style: TextStyle(color: Color(0xFFE91E63), fontWeight: FontWeight.w700)),
        backgroundColor: Colors.white, elevation: 0, iconTheme: IconThemeData(color: Colors.black),
        actions: [if (_sepet.isNotEmpty) Container(margin: EdgeInsets.only(right: 16), padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Color(0xFFE91E63), borderRadius: BorderRadius.circular(12)), child: Center(child: Text('${_sepet.length}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))))],
      ),
      body: _buildScreen(),
      bottomNavigationBar: _buildBottom(),
    );
  }

  Widget _buildScreen() {
    switch (_screen) {
      case 'main': return _mainScreen();
      case 'arkadasSepetleri': return _arkadasSepetleriScreen();
      case 'arkadasDetay': return _arkadasDetayScreen();
      case 'ozelKisiSec': return _ozelKisiSecScreen();
      case 'ozelKategori': return _ozelKategoriScreen();
      case 'ozelUrunler': return _urunlerScreen(true);
      case 'kategoriSec': return _kategoriSecScreen();
      case 'urunler': return _urunlerScreen(false);
      default: return _mainScreen();
    }
  }

  Widget _mainScreen() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Icon(Icons.card_giftcard, size: 60, color: Color(0xFFE91E63)),
        SizedBox(height: 12),
        Text('Hediye Sepeti', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        SizedBox(height: 6),
        Text('Arkadaşlarınla hediyeleşmenin keyfini çıkar', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 24),
        _mainBtn(Icons.group, 'Arkadaşlarının Hediye Sepetlerini Görüntüle', 'Takip ettiğin kişilerin sepetlerini gör', Color(0xFFE91E63), () => setState(() => _screen = 'arkadasSepetleri')),
        SizedBox(height: 12),
        _mainBtn(Icons.card_giftcard, 'Hediye Sepetimi Oluştur', 'Herkesin görebileceği sepet oluştur', Color(0xFFFF6B35), () => setState(() => _screen = 'kategoriSec')),
        SizedBox(height: 12),
        _mainBtn(Icons.lock, 'Sadece Birbirinizin Görebileceği\nHediye Sepeti Oluştur', 'Özel bir kişiyle paylaş', Color(0xFF9C27B0), () => setState(() => _screen = 'ozelKisiSec'), dashed: true),
      ]),
    );
  }

  Widget _mainBtn(IconData icon, String title, String sub, Color color, VoidCallback onTap, {bool dashed = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: color, width: 2)),
        child: Row(children: [
          CircleAvatar(radius: 25, backgroundColor: color, child: Icon(icon, color: Colors.white)),
          SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)), SizedBox(height: 2), Text(sub, style: TextStyle(fontSize: 12, color: Colors.grey))])),
          Icon(Icons.chevron_right, color: color),
        ]),
      ),
    );
  }

  Widget _arkadasSepetleriScreen() {
    return ListView(padding: EdgeInsets.all(16), children: [
      Text('Arkadaşlarının Hediye Sepetleri', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
      SizedBox(height: 6),
      Text('Takip ettiğin ve istek onayladığın kişilerin sepetleri', style: TextStyle(color: Colors.grey)),
      SizedBox(height: 16),
      ...arkadaslar.map((a) => GestureDetector(
        onTap: () => setState(() { _selectedArkadas = a; _screen = 'arkadasDetay'; }),
        child: Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            CircleAvatar(backgroundColor: Color(0xFFE91E63), child: Text(a.avatar, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(a.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), Text('${a.sepet.length} ürün sepetinde', style: TextStyle(fontSize: 13, color: Colors.grey))])),
            Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Color(0xFFFFF0F5), borderRadius: BorderRadius.circular(20)), child: Row(children: [Text('Görüntüle', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFE91E63))), SizedBox(width: 4), Icon(Icons.chevron_right, size: 16, color: Color(0xFFE91E63))])),
          ]),
        ),
      )).toList(),
    ]);
  }

  Widget _arkadasDetayScreen() {
    return ListView(padding: EdgeInsets.all(16), children: [
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          CircleAvatar(radius: 40, backgroundColor: Color(0xFFE91E63), child: Text(_selectedArkadas!.avatar, style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold))),
          SizedBox(height: 12),
          Text(_selectedArkadas!.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          Text('Hediye Sepeti', style: TextStyle(color: Color(0xFFE91E63))),
        ]),
      ),
      SizedBox(height: 16),
      ..._selectedArkadas!.sepet.map((u) => Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          CircleAvatar(backgroundColor: Color(0xFFFFF0F5), child: Icon(Icons.card_giftcard, color: Color(0xFFE91E63))),
          SizedBox(width: 12),
          Expanded(child: Text(u, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
          ElevatedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$u hediye olarak gönderilecek!'))), icon: Icon(Icons.send, size: 16, color: Colors.white), label: Text('Hediye Gönder', style: TextStyle(color: Colors.white, fontSize: 12)), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFE91E63), padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)))),
        ]),
      )).toList(),
    ]);
  }

  Widget _ozelKisiSecScreen() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Text('Özel Hediye Sepeti Oluştur', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(color: Color(0xFFF3E5F5), borderRadius: BorderRadius.circular(12)),
          child: Row(children: [Icon(Icons.info_outline, color: Color(0xFF9C27B0)), SizedBox(width: 12), Expanded(child: Text('Burada sadece bir kişiyi seçebilirsiniz. Bu hediye sepetini sadece seçtiğiniz kişi görebilecek.', style: TextStyle(fontSize: 13, color: Color(0xFF7B1FA2))))]),
        ),
        SizedBox(height: 16),
        TextField(onChanged: (v) => setState(() => _searchQuery = v), decoration: InputDecoration(hintText: 'Kişi ara...', prefixIcon: Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
        SizedBox(height: 16),
        Expanded(child: ListView(children: _filteredArkadaslar.map((a) => GestureDetector(
          onTap: () => setState(() { _selectedArkadas = a; _screen = 'ozelKategori'; }),
          child: Container(
            margin: EdgeInsets.only(bottom: 10),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              CircleAvatar(backgroundColor: Color(0xFF9C27B0), child: Text(a.avatar, style: TextStyle(color: Colors.white))),
              SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(a.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), Text('Sadece ${a.name.split(' ')[0]}\'nin görebileceği sepet', style: TextStyle(fontSize: 12, color: Color(0xFF9C27B0)))])),
              Icon(Icons.lock, color: Color(0xFF9C27B0)),
            ]),
          ),
        )).toList())),
      ]),
    );
  }

  Widget _ozelKategoriScreen() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(color: Color(0xFFF3E5F5), borderRadius: BorderRadius.circular(16)),
          child: Column(children: [
            Icon(Icons.lock, size: 40, color: Color(0xFF9C27B0)),
            SizedBox(height: 12),
            Text('${_selectedArkadas!.name.split(' ')[0]}\'nin Sadece Görebileceği\nHediye Sepetini Oluştur', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF7B1FA2))),
            SizedBox(height: 6),
            Text('Bu sepeti sadece ${_selectedArkadas!.name} görebilecek', style: TextStyle(color: Color(0xFF9C27B0))),
          ]),
        ),
        SizedBox(height: 20),
        Align(alignment: Alignment.centerLeft, child: Text('Kategori Seç', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700))),
        SizedBox(height: 12),
        _buildKategoriGrid(Color(0xFF9C27B0), () => setState(() => _screen = 'ozelUrunler')),
      ]),
    );
  }

  Widget _kategoriSecScreen() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Icon(Icons.card_giftcard, size: 50, color: Color(0xFFE91E63)),
        SizedBox(height: 12),
        Text('Ne tür ürünler arıyorsunuz?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        SizedBox(height: 6),
        Text('Hediye sepetiniz için kategorileri seçin', style: TextStyle(color: Colors.grey)),
        SizedBox(height: 24),
        _buildKategoriGrid(Color(0xFFE91E63), () => setState(() => _screen = 'urunler')),
      ]),
    );
  }

  Widget _buildKategoriGrid(Color btnColor, VoidCallback onDevam) {
    return Column(children: [
      GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.2),
        itemCount: categories.where((c) => c.id != 'all').length,
        itemBuilder: (ctx, i) {
          final cat = categories.where((c) => c.id != 'all').toList()[i];
          final sel = _selectedKategoriler.contains(cat.id);
          return GestureDetector(
            onTap: () => setState(() => sel ? _selectedKategoriler.remove(cat.id) : _selectedKategoriler.add(cat.id)),
            child: Container(
              decoration: BoxDecoration(color: sel ? cat.color.withOpacity(0.1) : Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: sel ? cat.color : Colors.transparent, width: 2)),
              child: Stack(children: [
                Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(width: 60, height: 60, decoration: BoxDecoration(color: cat.color.withOpacity(0.2), shape: BoxShape.circle), child: Icon(cat.icon, size: 30, color: cat.color)),
                  SizedBox(height: 10),
                  Text(cat.name, style: TextStyle(fontWeight: FontWeight.w600)),
                ])),
                if (sel) Positioned(top: 10, right: 10, child: Container(width: 22, height: 22, decoration: BoxDecoration(color: cat.color, shape: BoxShape.circle), child: Icon(Icons.check, size: 14, color: Colors.white))),
              ]),
            ),
          );
        },
      ),
      if (_selectedKategoriler.isNotEmpty) Padding(
        padding: EdgeInsets.only(top: 20),
        child: SizedBox(width: double.infinity, child: ElevatedButton(onPressed: onDevam, style: ElevatedButton.styleFrom(backgroundColor: btnColor, padding: EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))), child: Text('Devam Et (${_selectedKategoriler.length} kategori)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)))),
      ),
    ]);
  }

  Widget _urunlerScreen(bool isOzel) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        if (isOzel) Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(color: Color(0xFFF3E5F5), borderRadius: BorderRadius.circular(12)),
          child: Row(children: [Icon(Icons.lock, color: Color(0xFF9C27B0)), SizedBox(width: 8), Text('${_selectedArkadas!.name} için özel sepet', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF7B1FA2)))]),
        ),
        if (!isOzel) GestureDetector(
          onTap: () => setState(() => _screen = 'arkadasSepetleri'),
          child: Container(
            margin: EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(color: Color(0xFFFFF0F5), borderRadius: BorderRadius.circular(12)),
            child: Row(children: [Icon(Icons.group, color: Color(0xFFE91E63)), SizedBox(width: 10), Expanded(child: Text('Arkadaşlarının Hediye Sepetlerini Görüntüle', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFFE91E63)))), Icon(Icons.chevron_right, color: Color(0xFFE91E63))]),
          ),
        ),
        TextField(decoration: InputDecoration(hintText: 'Ürün ara...', prefixIcon: Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
        SizedBox(height: 12),
        Expanded(child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.7),
          itemCount: _filteredUrunler.length,
          itemBuilder: (ctx, i) {
            final u = _filteredUrunler[i];
            final inSepet = _sepet.contains(u['id']);
            return Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Padding(padding: EdgeInsets.all(12), child: Column(children: [
                Container(height: 70, width: double.infinity, decoration: BoxDecoration(color: Color(0xFFFFF5F0), borderRadius: BorderRadius.circular(12)), child: Icon(u['icon'], size: 40, color: Color(0xFFFF6B35))),
                SizedBox(height: 8),
                Text(u['brand'], style: TextStyle(fontSize: 10, color: Colors.grey)),
                Text(u['name'], style: TextStyle(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                SizedBox(height: 4),
                Text('${u['price']} TL', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFFFF6B35))),
                Spacer(),
                SizedBox(width: double.infinity, child: ElevatedButton.icon(
                  onPressed: () => setState(() => inSepet ? _sepet.remove(u['id']) : _sepet.add(u['id'])),
                  icon: Icon(inSepet ? Icons.check : Icons.card_giftcard, size: 16, color: Colors.white),
                  label: Text(inSepet ? 'Eklendi' : 'Sepete Koy', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                  style: ElevatedButton.styleFrom(backgroundColor: inSepet ? Color(0xFF4CAF50) : isOzel ? Color(0xFF9C27B0) : Color(0xFFE91E63), padding: EdgeInsets.symmetric(vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                )),
              ])),
            );
          },
        )),
        if (!isOzel) GestureDetector(
          onTap: () => setState(() => _screen = 'ozelKisiSec'),
          child: Container(
            margin: EdgeInsets.only(top: 12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Color(0xFFF3E5F5), borderRadius: BorderRadius.circular(16)),
            child: Row(children: [Icon(Icons.lock, color: Color(0xFF9C27B0)), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Sadece Birbirinizin Görebileceği Hediye Sepeti Oluştur', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF7B1FA2))), Text('Özel bir kişiyle paylaşmak için', style: TextStyle(fontSize: 12, color: Color(0xFF9C27B0)))])), Icon(Icons.chevron_right, color: Color(0xFF9C27B0))]),
          ),
        ),
      ]),
    );
  }

  Widget? _buildBottom() {
    if (_sepet.isEmpty) return null;
    final isOzel = _screen == 'ozelUrunler';
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFEEE)))),
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(context: context, builder: (c) => AlertDialog(
            title: Row(children: [Icon(Icons.check_circle, color: Colors.green), SizedBox(width: 8), Text('Başarılı!')]),
            content: Text(isOzel ? '${_sepet.length} ürün ${_selectedArkadas!.name}\'nin görebileceği özel sepete eklendi.' : '${_sepet.length} ürün hediye sepetinize eklendi.'),
            actions: [ElevatedButton(onPressed: () { Navigator.pop(c); Navigator.pop(context); }, style: ElevatedButton.styleFrom(backgroundColor: isOzel ? Color(0xFF9C27B0) : Color(0xFFE91E63)), child: Text('Tamam', style: TextStyle(color: Colors.white)))],
          ));
        },
        icon: Icon(isOzel ? Icons.lock_outline : Icons.card_giftcard, color: Colors.white),
        label: Text(isOzel ? 'Özel Sepeti Tamamla (${_sepet.length})' : 'Sepeti Tamamla (${_sepet.length} ürün)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        style: ElevatedButton.styleFrom(backgroundColor: isOzel ? Color(0xFF9C27B0) : Color(0xFFE91E63), padding: EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      ),
    );
  }
}
