import 'package:flutter/material.dart';
import 'package:tiu/register_screen.dart';


// Kategori Modeli
class Category {
  final String id;
  final String name;
  final IconData icon;

  Category({required this.id, required this.name, required this.icon});
}

// Ürün Modeli
class Product {
  final int id;
  final String name;
  final String price;



  
  final String oldPrice;
  final String discount;
  final IconData icon;
  final double rating;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.icon,
    required this.rating,
    required this.category,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'all';

  // Kategoriler
  final List<Category> categories = [
    Category(id: 'all', name: 'Tümü', icon: Icons.apps),
    Category(id: 'elektronik', name: 'Elektronik', icon: Icons.laptop),
    Category(id: 'moda', name: 'Moda', icon: Icons.checkroom),
    Category(id: 'ev', name: 'Ev & Yaşam', icon: Icons.chair),
    Category(id: 'kozmetik', name: 'Kozmetik', icon: Icons.face_retouching_natural),
    Category(id: 'spor', name: 'Spor', icon: Icons.fitness_center),
  ];

  // Tüm Ürünler
  final List<Product> allProducts = [
    // Elektronik
    Product(id: 1, name: 'Kablosuz Kulaklık', price: '799', oldPrice: '1.299', discount: '38', icon: Icons.headphones, rating: 4.8, category: 'elektronik'),
    Product(id: 2, name: 'Akıllı Saat', price: '1.499', oldPrice: '2.199', discount: '32', icon: Icons.watch, rating: 4.6, category: 'elektronik'),
    Product(id: 3, name: 'Bluetooth Hoparlör', price: '649', oldPrice: '999', discount: '35', icon: Icons.speaker, rating: 4.7, category: 'elektronik'),
    Product(id: 4, name: 'Tablet', price: '4.999', oldPrice: '6.499', discount: '23', icon: Icons.tablet_android, rating: 4.9, category: 'elektronik'),
    // Moda
    Product(id: 5, name: 'Çanta', price: '599', oldPrice: '899', discount: '33', icon: Icons.shopping_bag, rating: 4.7, category: 'moda'),
    Product(id: 6, name: 'Güneş Gözlüğü', price: '349', oldPrice: '549', discount: '36', icon: Icons.wb_sunny, rating: 4.4, category: 'moda'),
    Product(id: 7, name: 'Cüzdan', price: '299', oldPrice: '449', discount: '33', icon: Icons.wallet, rating: 4.6, category: 'moda'),
    Product(id: 8, name: 'Ayakkabı', price: '899', oldPrice: '1.399', discount: '36', icon: Icons.snowshoeing, rating: 4.5, category: 'moda'),
    // Kozmetik
    Product(id: 9, name: 'Parfüm Seti', price: '449', oldPrice: '699', discount: '36', icon: Icons.sanitizer, rating: 4.9, category: 'kozmetik'),
    Product(id: 10, name: 'Cilt Bakım Seti', price: '299', oldPrice: '499', discount: '40', icon: Icons.face, rating: 4.8, category: 'kozmetik'),
    Product(id: 11, name: 'Makyaj Seti', price: '549', oldPrice: '799', discount: '31', icon: Icons.brush, rating: 4.7, category: 'kozmetik'),
    Product(id: 12, name: 'Saç Bakım Seti', price: '199', oldPrice: '329', discount: '40', icon: Icons.air, rating: 4.5, category: 'kozmetik'),
    // Ev & Yaşam
    Product(id: 13, name: 'Dekoratif Mum Seti', price: '149', oldPrice: '249', discount: '40', icon: Icons.lightbulb, rating: 4.6, category: 'ev'),
    Product(id: 14, name: 'Yastık Seti', price: '399', oldPrice: '599', discount: '33', icon: Icons.bed, rating: 4.7, category: 'ev'),
    Product(id: 15, name: 'Kahve Makinesi', price: '1.299', oldPrice: '1.899', discount: '32', icon: Icons.coffee, rating: 4.8, category: 'ev'),
    Product(id: 16, name: 'Vazo Seti', price: '179', oldPrice: '279', discount: '36', icon: Icons.local_florist, rating: 4.4, category: 'ev'),
    // Spor
    Product(id: 17, name: 'Yoga Matı', price: '199', oldPrice: '349', discount: '43', icon: Icons.self_improvement, rating: 4.7, category: 'spor'),
    Product(id: 18, name: 'Dambıl Seti', price: '599', oldPrice: '899', discount: '33', icon: Icons.fitness_center, rating: 4.8, category: 'spor'),
    Product(id: 19, name: 'Spor Çantası', price: '299', oldPrice: '449', discount: '33', icon: Icons.sports_handball, rating: 4.5, category: 'spor'),
    Product(id: 20, name: 'Akıllı Bileklik', price: '449', oldPrice: '699', discount: '36', icon: Icons.watch, rating: 4.6, category: 'spor'),
  ];

  // Filtrelenmiş ürünler
  List<Product> get filteredProducts {
    if (selectedCategory == 'all') {
      return allProducts;
    }
    return allProducts.where((p) => p.category == selectedCategory).toList();
  }

  // Seçili kategori adı
  String get selectedCategoryName {
    final category = categories.firstWhere((c) => c.id == selectedCategory);
    return category.name;
  }

  // Ürüne tıklandığında
  void onProductTap(Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hesap Aç'),
        content: Text('"${product.name}" ürününü sepete eklemek için hesap açmalısınız.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Ekran 3'e git (Hesap Aç)
              Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
            ),
            child: const Text('Hesap Aç', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // Hediye sepeti oluştur butonuna tıklandığında
  void onCreateGiftBasket() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hesap Aç'),
        content: const Text('Hediye sepeti oluşturmak için hesap açmalısınız.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Ekran 3'e git (Hesap Aç)
              Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
            ),
            child: const Text('Hesap Aç', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Search Bar
            _buildSearchBar(),
            // Categories
            _buildCategories(),
            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Banner
                    _buildBanner(),
                    // Products
                    _buildProducts(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // FAB Button
      floatingActionButton: _buildFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // Header Widget
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.card_giftcard, size: 28, color: const Color(0xFFFF6B35)),
              const SizedBox(width: 8),
              const Text(
                'Tio',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFFF6B35),
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.search, color: Color(0xFF333333)),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Color(0xFF333333)),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Search Bar Widget
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.search, size: 18, color: Colors.grey[500]),
            const SizedBox(width: 10),
            Text(
              'Hediye ara...',
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Categories Widget
  Widget _buildCategories() {
    return Container(
      padding: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: categories.map((category) {
            final isSelected = selectedCategory == category.id;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = category.id;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFFF6B35) : const Color(0xFFFFF5F0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        category.icon,
                        size: 20,
                        color: isSelected ? Colors.white : const Color(0xFFFF6B35),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        category.name,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : const Color(0xFFFF6B35),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // Banner Widget
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFFF6B35),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Özel Hediyeler',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '%50\'ye varan indirimler',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
            Icon(
              Icons.card_giftcard,
              size: 60,
              color: Colors.white.withOpacity(0.9),
            ),
          ],
        ),
      ),
    );
  }

  // Products Widget
  Widget _buildProducts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Section Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedCategory == 'all'
                    ? 'Popüler Hediyeler'
                    : '$selectedCategoryName Hediyeleri',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF333333),
                ),
              ),
              Text(
                '${filteredProducts.length} ürün',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Products Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: filteredProducts.length,
            itemBuilder: (context, index) {
              final product = filteredProducts[index];
              return _buildProductCard(product);
            },
          ),
        ],
      ),
    );
  }

  // Product Card Widget
  Widget _buildProductCard(Product product) {
    return GestureDetector(
      onTap: () => onProductTap(product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Icon
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF5F0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        product.icon,
                        size: 50,
                        color: const Color(0xFFFF6B35),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Product Name
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFB800)),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Old Price
                  Text(
                    '${product.oldPrice} TL',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  // Current Price
                  Text(
                    '${product.price} TL',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFF6B35),
                    ),
                  ),
                ],
              ),
            ),
            // Discount Badge
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF3B30),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '%${product.discount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FAB Widget
  Widget _buildFAB() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      child: FloatingActionButton.extended(
        onPressed: onCreateGiftBasket,
        backgroundColor: const Color(0xFFFF6B35),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        label: Row(
          children: const [
            Icon(Icons.card_giftcard, color: Colors.white, size: 24),
            SizedBox(width: 10),
            Text(
              'Hediye Sepetimi Oluştur',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}