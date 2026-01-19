import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color orange = Color(0xFFFF7A00);

/// --------------------
/// DUMMY API SERVICE
/// --------------------
class ProductService {
  static List<Product> fetchProducts() {
    return List.generate(
      20, // Ürün sayısı artırıldı
      (i) => Product(
        id: i,
        title: "Ürün ${i + 1}",
        price: 590 + (i * 50),
      ),
    );
  }
}

class Product {
  final int id;
  final String title;
  final int price;

  Product({
    required this.id,
    required this.title,
    required this.price,
  });
}

/// --------------------
/// APP
/// --------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen80(),
    );
  }
}

/// --------------------
/// SCREEN 80 (ROOT)
/// --------------------
class Screen80 extends StatefulWidget {
  const Screen80({super.key});

  @override
  State<Screen80> createState() => _Screen80State();
}

class _Screen80State extends State<Screen80> {
  int currentIndex = 0;
  final List<Product> cart = [];
  final products = ProductService.fetchProducts();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: null, // Yazıyı kaldırdık
      ),

      body: currentIndex == 0
          ? _home()
          : currentIndex == 1
              ? _favorites()
              : currentIndex == 2
                  ? _cart()
                  : _profile(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: orange,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Anasayfa"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favoriler"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Sepet"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  /// --------------------
  /// HOME (ÜRÜNLER)
  /// --------------------
  Widget _home() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: GridView.builder(
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(
                    product: product,
                    onAdd: () {
                      setState(() {
                        cart.add(product);
                      });
                    },
                  ),
                ),
              );
            },
            child: _productCard(product),
          );
        },
      ),
    );
  }

  Widget _productCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: orange.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: orange.withOpacity(0.1),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(14)),
              ),
              child: const Icon(Icons.image, color: orange, size: 60),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: const TextStyle(
                      color: orange, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  "${product.price} TL",
                  style: const TextStyle(
                      color: orange, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// --------------------
  /// FAVORITES (ŞİMDİLİK BOŞ)
  /// --------------------
  Widget _favorites() {
    return const Center(
      child: Text(
        "Favoriler boş",
        style: TextStyle(color: orange),
      ),
    );
  }

  /// --------------------
  /// CART
  /// --------------------
  Widget _cart() {
    if (cart.isEmpty) {
      return const Center(
        child: Text("Sepet boş", style: TextStyle(color: orange)),
      );
    }

    return ListView.builder(
      itemCount: cart.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(
            cart[index].title,
            style: const TextStyle(color: orange),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: orange),
            onPressed: () {
              setState(() {
                cart.removeAt(index);
              });
            },
          ),
        );
      },
    );
  }

  /// --------------------
  /// PROFILE
  /// --------------------
  Widget _profile() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: orange.withOpacity(0.3),
            child: const Icon(Icons.person, size: 50, color: orange),
          ),
          const SizedBox(height: 20),
          const Text(
            "Kullanıcı Adı",
            style: TextStyle(
              color: orange,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "kullanici@email.com",
            style: TextStyle(color: orange),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.settings, color: orange),
            title: const Text("Ayarlar", style: TextStyle(color: orange)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: orange),
            title: const Text("Çıkış Yap", style: TextStyle(color: orange)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

/// --------------------
/// PRODUCT DETAIL
/// --------------------
class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: orange),
        title: Text(
          product.title,
          style: const TextStyle(color: orange),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: orange.withOpacity(0.1),
                child: const Icon(Icons.image, size: 100, color: orange),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "${product.price} TL",
              style: const TextStyle(
                color: orange,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: orange),
              onPressed: () {
                onAdd();
                Navigator.pop(context);
              },
              child: const Text("Sepete Ekle"),
            ),
          ],
        ),
      ),
    );
  }
}