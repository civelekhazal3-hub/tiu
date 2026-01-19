import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tiu/main_screen.dart';

class AuthControl {
  static bool isLoggedIn = false;

  static void login(String email) => isLoggedIn = true;
  static void logout() => isLoggedIn = false;
}

// Türkiye İl, İlçe, Mahalle Verileri
final Map<String, Map<String, List<String>>> turkeyData = {
  "Konya": {
    "Cihanbeyli": ["Göktepe", "İnsuyu", "Günyüzü", "Yeniceoba", "Merkez"],
    "Kulu": ["Kozanlı", "Tavşançalı", "Zincirlikuyu", "Merkez"],
    "Selçuklu": ["Bosna Hersek", "Sille", "Yazır", "Akademi", "Merkez"],
    "Meram": ["Havzan", "Gödene", "Kaşınhanı", "Merkez"],
    "Karatay": ["Fevzi Çakmak", "Hacı Veyiszade", "Kalenderhane", "Merkez"],
  },
  "İstanbul": {
    "Kadıköy": ["Caferağa", "Fenerbahçe", "Göztepe", "Moda", "Merkez"],
    "Beşiktaş": ["Levent", "Etiler", "Bebek", "Ortaköy", "Merkez"],
    "Üsküdar": ["Çengelköy", "Kuzguncuk", "Beylerbeyi", "Merkez"],
    "Bakırköy": ["Ataköy", "Yeşilköy", "Florya", "Merkez"],
    "Şişli": ["Mecidiyeköy", "Nişantaşı", "Osmanbey", "Merkez"],
  },
  "Ankara": {
    "Çankaya": ["Kızılay", "Bahçelievler", "Ümitköy", "Çayyolu", "Merkez"],
    "Keçiören": ["Etlik", "Ovacık", "Kalaba", "Merkez"],
    "Yenimahalle": ["Batıkent", "Demetevler", "Ostim", "Merkez"],
    "Mamak": ["Şahintepe", "Kutlu", "Abidinpaşa", "Merkez"],
  },
  "İzmir": {
    "Konak": ["Alsancak", "Basmane", "Kemeraltı", "Merkez"],
    "Karşıyaka": ["Bostanlı", "Mavişehir", "Çiğli", "Merkez"],
    "Bornova": ["Ege Üniversitesi", "Evka", "Kazımdirik", "Merkez"],
    "Buca": ["Şirinyer", "Kuruçeşme", "Tınaztepe", "Merkez"],
  },
  "Antalya": {
    "Muratpaşa": ["Lara", "Konyaaltı", "Kaleiçi", "Merkez"],
    "Kepez": ["Varsak", "Santral", "Teomanpaşa", "Merkez"],
    "Konyaaltı": ["Hurma", "Liman", "Siteler", "Merkez"],
  },
};

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _cardNameController = TextEditingController();
  final _cardExpiryController = TextEditingController();
  final _cardCVVController = TextEditingController();
  final _openAddressController = TextEditingController();

  // Adres seçimleri
  String? selectedCity;
  String? selectedDistrict;
  String? selectedNeighborhood;

  // Hata mesajları
  Map<String, String?> errors = {};

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _cardNumberController.dispose();
    _cardNameController.dispose();
    _cardExpiryController.dispose();
    _cardCVVController.dispose();
    _openAddressController.dispose();
    super.dispose();
  }

  // Luhn Algoritması - Kart numarası doğrulama
  bool validateCardWithLuhn(String cardNumber) {
    String cleaned = cardNumber.replaceAll(' ', '');
    if (cleaned.length != 16) return false;
    if (!RegExp(r'^[0-9]+$').hasMatch(cleaned)) return false;

    int sum = 0;
    bool alternate = false;

    for (int i = cleaned.length - 1; i >= 0; i--) {
      int digit = int.parse(cleaned[i]);

      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
      alternate = !alternate;
    }

    if(kDebugMode) return true;
    return sum % 10 == 0;
  }

  // Son kullanma tarihi kontrolü
  bool validateExpiry(String expiry) {
    if (expiry.length != 5) return false;
    
    List<String> parts = expiry.split('/');
    if (parts.length != 2) return false;

    int? month = int.tryParse(parts[0]);
    int? year = int.tryParse(parts[1]);

    if (month == null || year == null) return false;
    if (month < 1 || month > 12) return false;

    int currentYear = DateTime.now().year % 100;
    int currentMonth = DateTime.now().month;

    if (year < currentYear) return false;
    if (year == currentYear && month < currentMonth) return false;

    return true;
  }

  // E-posta kontrolü
  bool validateEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Telefon kontrolü
  bool validatePhone(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return cleaned.length == 10 && cleaned.startsWith('5');
  }

  // Form doğrulama
  bool validateForm() {
    setState(() {
      errors.clear();
    });

    bool isValid = true;

    // Ad Soyad kontrolü
    if (_nameController.text.trim().isEmpty) {
      errors['name'] = 'Ad Soyad boş bırakılamaz';
      isValid = false;
    } else if (_nameController.text.trim().split(' ').length < 2) {
      errors['name'] = 'Lütfen ad ve soyadınızı girin';
      isValid = false;
    }

    // E-posta kontrolü
    if (_emailController.text.trim().isEmpty) {
      errors['email'] = 'E-posta boş bırakılamaz';
      isValid = false;
    } else if (!validateEmail(_emailController.text.trim())) {
      errors['email'] = 'Geçerli bir e-posta adresi girin';
      isValid = false;
    }

    // Telefon kontrolü
    if (_phoneController.text.trim().isEmpty) {
      errors['phone'] = 'Telefon boş bırakılamaz';
      isValid = false;
    } else if (!validatePhone(_phoneController.text.trim())) {
      errors['phone'] = 'Geçerli bir telefon numarası girin (5XX XXX XX XX)';
      isValid = false;
    }

    // Şifre kontrolü
    if (_passwordController.text.isEmpty) {
      errors['password'] = 'Şifre boş bırakılamaz';
      isValid = false;
    } else if (_passwordController.text.length < 6) {
      errors['password'] = 'Şifre en az 6 karakter olmalı';
      isValid = false;
    }

    // Kart numarası kontrolü
    if (_cardNumberController.text.trim().isEmpty) {
      errors['cardNumber'] = 'Kart numarası boş bırakılamaz';
      isValid = false;
    } else if (!validateCardWithLuhn(_cardNumberController.text)) {
      errors['cardNumber'] = 'Geçersiz kart numarası! Lütfen kontrol edin';
      isValid = false;
    }

    // Kart isim kontrolü
    if (_cardNameController.text.trim().isEmpty) {
      errors['cardName'] = 'Kart üzerindeki isim boş bırakılamaz';
      isValid = false;
    }

    // Son kullanma tarihi kontrolü
    if (_cardExpiryController.text.trim().isEmpty) {
      errors['cardExpiry'] = 'Son kullanma tarihi boş bırakılamaz';
      isValid = false;
    } else if (!validateExpiry(_cardExpiryController.text)) {
      errors['cardExpiry'] = 'Geçersiz veya süresi dolmuş tarih';
      isValid = false;
    }

    // CVV kontrolü
    if (_cardCVVController.text.trim().isEmpty) {
      errors['cardCVV'] = 'CVV boş bırakılamaz';
      isValid = false;
    } else if (_cardCVVController.text.length != 3) {
      errors['cardCVV'] = 'CVV 3 haneli olmalı';
      isValid = false;
    }

    // İl kontrolü
    if (selectedCity == null) {
      errors['city'] = 'Lütfen il seçiniz';
      isValid = false;
    }

    // İlçe kontrolü
    if (selectedDistrict == null) {
      errors['district'] = 'Lütfen ilçe seçiniz';
      isValid = false;
    }

    // Mahalle kontrolü
    if (selectedNeighborhood == null) {
      errors['neighborhood'] = 'Lütfen mahalle seçiniz';
      isValid = false;
    }

    // Açık adres kontrolü
    if (_openAddressController.text.trim().isEmpty) {
      errors['openAddress'] = 'Açık adres boş bırakılamaz';
      isValid = false;
    } else if (_openAddressController.text.trim().length < 20) {
      errors['openAddress'] = 'Açık adres en az 20 karakter olmalı (Sokak, Bina No, Daire No)';
      isValid = false;
    }

    setState(() {});
    return isValid;
  }

  // Kayıt işlemi
  void handleRegister() {
    if (validateForm()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 10),
              Text('Başarılı!'),
            ],
          ),
          content: Text('Hesabınız başarıyla oluşturuldu. Tio\'ya hoş geldiniz!'),
          actions: [
            ElevatedButton(
              onPressed: () { 
                AuthControl.login(_emailController.text.trim());
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => MainScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B35),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text('Tamam', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    } else {
      // Hata varsa scroll to top
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 28),
              SizedBox(width: 10),
              Text('Hata!'),
            ],
          ),
          content: Text('Lütfen tüm alanları doğru şekilde doldurunuz.'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B35),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text('Tamam', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    }
  }

  // Kart numarası formatlama
  String formatCardNumber(String text) {
    String cleaned = text.replaceAll(' ', '').replaceAll(RegExp(r'[^0-9]'), '');
    StringBuffer formatted = StringBuffer();
    for (int i = 0; i < cleaned.length && i < 16; i++) {
      if (i > 0 && i % 4 == 0) formatted.write(' ');
      formatted.write(cleaned[i]);
    }
    return formatted.toString();
  }

  // Son kullanma tarihi formatlama
  String formatExpiry(String text) {
    String cleaned = text.replaceAll('/', '').replaceAll(RegExp(r'[^0-9]'), '');
    if (cleaned.length >= 2) {
      return '${cleaned.substring(0, 2)}/${cleaned.substring(2, cleaned.length > 4 ? 4 : cleaned.length)}';
    }
    return cleaned;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Logo
                    _buildLogo(),
                    const SizedBox(height: 24),
                    // Kişisel Bilgiler
                    _buildPersonalInfoSection(),
                    const SizedBox(height: 16),
                    // Kart Bilgileri
                    _buildCardSection(),
                    const SizedBox(height: 16),
                    // Adres Bilgileri
                    _buildAddressSection(),
                    const SizedBox(height: 24),
                    // Kayıt Butonu
                    _buildRegisterButton(),
                    const SizedBox(height: 16),
                    // Giriş Yap Linki
                    _buildLoginLink(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF333333)),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'Hesap Aç',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFFFF6B35),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF5F0),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.card_giftcard, size: 40, color: Color(0xFFFF6B35)),
        ),
        const SizedBox(height: 12),
        const Text(
          "Tio'ya Katıl",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFFFF6B35),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Hediyeleşmenin keyfini çıkar',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildPersonalInfoSection() {
    return _buildSection(
      title: 'Kişisel Bilgiler',
      children: [
        _buildTextField(
          controller: _nameController,
          label: 'Ad Soyad',
          icon: Icons.person_outline,
          error: errors['name'],
        ),
        _buildTextField(
          controller: _emailController,
          label: 'E-posta',
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          error: errors['email'],
        ),
        _buildTextField(
          controller: _phoneController,
          label: 'Telefon (5XX XXX XX XX)',
          icon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          error: errors['phone'],
        ),
        _buildTextField(
          controller: _passwordController,
          label: 'Şifre',
          icon: Icons.lock_outline,
          obscureText: true,
          error: errors['password'],
        ),
      ],
    );
  }

  Widget _buildCardSection() {
    return _buildSection(
      title: 'Kart Bilgileri',
      children: [
        // Kart Önizleme
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF6B35), Color(0xFFFF8F6B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.credit_card, size: 32, color: Colors.white),
                  Icon(Icons.contactless, size: 24, color: Colors.white),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                _cardNumberController.text.isEmpty
                    ? '•••• •••• •••• ••••'
                    : _cardNumberController.text,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kart Sahibi',
                        style: TextStyle(fontSize: 10, color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _cardNameController.text.isEmpty
                            ? 'AD SOYAD'
                            : _cardNameController.text.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Son Kullanma',
                        style: TextStyle(fontSize: 10, color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _cardExpiryController.text.isEmpty
                            ? 'MM/YY'
                            : _cardExpiryController.text,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _cardNumberController,
          label: 'Kart Numarası',
          icon: Icons.credit_card,
          keyboardType: TextInputType.number,
          error: errors['cardNumber'],
          onChanged: (value) {
            String formatted = formatCardNumber(value);
            if (formatted != value) {
              _cardNumberController.value = TextEditingValue(
                text: formatted,
                selection: TextSelection.collapsed(offset: formatted.length),
              );
            }
            setState(() {});
          },
          maxLength: 19,
        ),
        _buildTextField(
          controller: _cardNameController,
          label: 'Kart Üzerindeki İsim',
          icon: Icons.person_outline,
          textCapitalization: TextCapitalization.characters,
          error: errors['cardName'],
          onChanged: (_) => setState(() {}),
        ),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _cardExpiryController,
                label: 'MM/YY',
                icon: Icons.calendar_today,
                keyboardType: TextInputType.number,
                error: errors['cardExpiry'],
                onChanged: (value) {
                  String formatted = formatExpiry(value);
                  if (formatted != value) {
                    _cardExpiryController.value = TextEditingValue(
                      text: formatted,
                      selection: TextSelection.collapsed(offset: formatted.length),
                    );
                  }
                  setState(() {});
                },
                maxLength: 5,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                controller: _cardCVVController,
                label: 'CVV',
                icon: Icons.lock_outline,
                keyboardType: TextInputType.number,
                obscureText: true,
                error: errors['cardCVV'],
                maxLength: 3,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAddressSection() {
    List<String> cities = turkeyData.keys.toList();
    List<String> districts = selectedCity != null
        ? turkeyData[selectedCity]!.keys.toList()
        : [];
    List<String> neighborhoods = selectedCity != null && selectedDistrict != null
        ? turkeyData[selectedCity]![selectedDistrict]!
        : [];

    return _buildSection(
      title: 'Adres Bilgileri',
      children: [
        _buildDropdown(
          label: 'İl Seçiniz',
          value: selectedCity,
          items: cities,
          icon: Icons.location_city,
          error: errors['city'],
          onChanged: (value) {
            setState(() {
              selectedCity = value;
              selectedDistrict = null;
              selectedNeighborhood = null;
            });
          },
        ),
        _buildDropdown(
          label: 'İlçe Seçiniz',
          value: selectedDistrict,
          items: districts,
          icon: Icons.location_on_outlined,
          enabled: selectedCity != null,
          error: errors['district'],
          onChanged: (value) {
            setState(() {
              selectedDistrict = value;
              selectedNeighborhood = null;
            });
          },
        ),
        _buildDropdown(
          label: 'Mahalle Seçiniz',
          value: selectedNeighborhood,
          items: neighborhoods,
          icon: Icons.home_outlined,
          enabled: selectedDistrict != null,
          error: errors['neighborhood'],
          onChanged: (value) {
            setState(() {
              selectedNeighborhood = value;
            });
          },
        ),
        _buildTextField(
          controller: _openAddressController,
          label: 'Açık Adres (Sokak, Bina No, Daire No)',
          icon: Icons.edit_location_alt_outlined,
          maxLines: 3,
          error: errors['openAddress'],
        ),
      ],
    );
  }

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    TextCapitalization textCapitalization = TextCapitalization.none,
    String? error,
    Function(String)? onChanged,
    int? maxLength,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF9F9F9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: error != null ? Colors.red : const Color(0xFFEEEEEE),
              ),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscureText,
              textCapitalization: textCapitalization,
              maxLines: maxLines,
              maxLength: maxLength,
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: label,
                labelStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                prefixIcon: Icon(icon, color: const Color(0xFFFF6B35), size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                counterText: '',
              ),
            ),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 12),
              child: Row(
                children: [
                  Icon(Icons.error_outline, size: 14, color: Colors.red),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      error,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChanged,
    bool enabled = true,
    String? error,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: enabled ? const Color(0xFFF9F9F9) : const Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: error != null ? Colors.red : const Color(0xFFEEEEEE),
              ),
            ),
            child: ListTile(
              leading: Icon(
                icon,
                color: enabled ? const Color(0xFFFF6B35) : Colors.grey,
                size: 20,
              ),
              title: Text(
                value ?? label,
                style: TextStyle(
                  fontSize: 14,
                  color: value != null
                      ? const Color(0xFF333333)
                      : Colors.grey[500],
                ),
              ),
              trailing: Icon(
                Icons.keyboard_arrow_down,
                color: enabled ? Colors.grey : Colors.grey[300],
              ),
              onTap: enabled
                  ? () => _showSelectionModal(label, items, onChanged)
                  : null,
            ),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 12),
              child: Row(
                children: [
                  Icon(Icons.error_outline, size: 14, color: Colors.red),
                  const SizedBox(width: 6),
                  Text(
                    error,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showSelectionModal(
    String title,
    List<String> items,
    Function(String?) onChanged,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Items
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(items[index]),
                  onTap: () {
                    onChanged(items[index]);
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: handleRegister,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF6B35),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          shadowColor: const Color(0xFFFF6B35).withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.person_add, color: Colors.white, size: 24),
            SizedBox(width: 10),
            Text(
              'Hesap Oluştur',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Zaten hesabın var mı? ',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        GestureDetector(
          onTap: () {
            // Giriş sayfasına git
          },
          child: const Text(
            'Giriş Yap',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFF6B35),
            ),
          ),
        ),
      ],
    );
  }
}
