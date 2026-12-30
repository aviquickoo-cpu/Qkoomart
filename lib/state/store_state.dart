import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/catalog_data.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';

class StoreState extends ChangeNotifier {
  StoreState({SharedPreferences? prefs}) : _prefs = prefs {
    _seedInitialState();
    _loadFromPrefs();
  }

  final SharedPreferences? _prefs;

  static const _kWishlistKey = 'qm_wishlist';
  static const _kCartKey = 'qm_cart';
  static const _kPromoKey = 'qm_promo';
  static const _kGstinKey = 'qm_gstin';
  static const _kThemeKey = 'qm_theme';

  int _currentTabIndex = 0;
  HardwareCategory _selectedCategory = HardwareCategory.all;
  bool _inStockOnly = false;
  String _searchQuery = '';
  String _promoCode = '';
  String _gstin = '';
  int _quickooCash = 1450;
  ThemeMode _themeMode = ThemeMode.light;

  String _userName = 'Aarav Sharma';
  String _userPhone = '+91 98765 43210';
  String _userEmail = 'aarav@studio.in';

  final List<CartItem> _cart = [];
  final Set<String> _wishlistIds = {};
  final List<HardwareOrder> _orders = [];
  final List<DeliveryAddress> _addresses = [];
  int _selectedAddressIndex = 0;
  int _selectedPaymentIndex = 0;

  // Getters
  int get currentTabIndex => _currentTabIndex;
  HardwareCategory get selectedCategory => _selectedCategory;
  bool get inStockOnly => _inStockOnly;
  String get searchQuery => _searchQuery;
  String get promoCode => _promoCode;
  String get gstin => _gstin;
  int get quickooCash => _quickooCash;
  ThemeMode get themeMode => _themeMode;
  String get userName => _userName;
  String get userPhone => _userPhone;
  String get userEmail => _userEmail;

  List<CartItem> get cart => List.unmodifiable(_cart);
  Set<String> get wishlistIds => Set.unmodifiable(_wishlistIds);
  List<HardwareOrder> get orders => List.unmodifiable(_orders);
  List<DeliveryAddress> get addresses => List.unmodifiable(_addresses);
  DeliveryAddress get activeAddress => _addresses[_selectedAddressIndex];
  int get selectedAddressIndex => _selectedAddressIndex;
  int get selectedPaymentIndex => _selectedPaymentIndex;
  List<SavedPaymentMethod> get paymentMethods => CatalogData.defaultPayments;

  int get cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);

  int get subtotalInr => _cart.fold(0, (sum, item) => sum + item.lineTotalInr);

  int get discountInr {
    if (_promoCode == 'QUICKOO500' && subtotalInr >= 1000) {
      return 500;
    }
    if (_promoCode == 'STUDIO10' && subtotalInr > 0) {
      final tenPercent = (subtotalInr * 0.10).round();
      return tenPercent > 2500 ? 2500 : tenPercent;
    }
    return 0;
  }

  int get totalInr {
    final total = subtotalInr - discountInr;
    return total < 0 ? 0 : total;
  }

  /// 18% GST included in the final tax-inclusive MRP.
  int get includedGstInr => (totalInr * 18 / 118).round();

  List<Product> get filteredProducts {
    return CatalogData.products.where((p) {
      final matchesCategory = _selectedCategory == HardwareCategory.all ||
          p.category == _selectedCategory;
      final matchesStock = !_inStockOnly || p.inStockToday;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.specTag.toLowerCase().contains(q) ||
          p.category.label.toLowerCase().contains(q);
      return matchesCategory && matchesStock && matchesQuery;
    }).toList();
  }

  List<Product> get wishlistProducts => CatalogData.products
      .where((p) => _wishlistIds.contains(p.id))
      .toList();

  void _seedInitialState() {
    _cart
      ..clear()
      ..addAll([
        CartItem(
          product: CatalogData.products[0], // iPhone 16 Pro
          variantLabel: '256GB',
          unitPriceInr: 119900,
          quantity: 1,
        ),
        CartItem(
          product: CatalogData.products[1], // Sony WH-1000XM5
          variantLabel: 'Obsidian Black',
          unitPriceInr: 29990,
          quantity: 1,
        ),
      ]);

    _wishlistIds
      ..clear()
      ..addAll([
        'watch-ultra-2',
        'scansnap-ix1600',
        'hp-laserjet-pro',
        'apex-back-cover',
      ]);

    _orders
      ..clear()
      ..addAll(CatalogData.initialOrders);

    _addresses
      ..clear()
      ..addAll(CatalogData.defaultAddresses);
  }

  void _loadFromPrefs() {
    final p = _prefs;
    if (p == null) return;

    final savedWishlist = p.getStringList(_kWishlistKey);
    if (savedWishlist != null) {
      _wishlistIds
        ..clear()
        ..addAll(savedWishlist);
    }

    final savedCartJson = p.getString(_kCartKey);
    if (savedCartJson != null) {
      try {
        final decoded = jsonDecode(savedCartJson) as List<dynamic>;
        _cart.clear();
        for (final entry in decoded) {
          final map = entry as Map<String, dynamic>;
          final prod = CatalogData.products.firstWhere(
            (x) => x.id == map['productId'],
            orElse: () => CatalogData.products.first,
          );
          _cart.add(CartItem(
            product: prod,
            variantLabel: map['variantLabel'] as String,
            unitPriceInr: map['unitPriceInr'] as int,
            quantity: map['quantity'] as int,
            carePlusAdded: map['carePlusAdded'] as bool? ?? false,
          ));
        }
      } catch (_) {
        // Keep seeded cart if corrupted
      }
    }

    _promoCode = p.getString(_kPromoKey) ?? '';
    _gstin = p.getString(_kGstinKey) ?? '';
    final themeIndex = p.getInt(_kThemeKey);
    if (themeIndex != null &&
        themeIndex >= 0 &&
        themeIndex < ThemeMode.values.length) {
      _themeMode = ThemeMode.values[themeIndex];
    }
  }

  Future<void> _persist() async {
    final p = _prefs;
    if (p == null) return;
    await p.setStringList(_kWishlistKey, _wishlistIds.toList());
    final cartPayload = _cart
        .map((c) => {
              'productId': c.product.id,
              'variantLabel': c.variantLabel,
              'unitPriceInr': c.unitPriceInr,
              'quantity': c.quantity,
              'carePlusAdded': c.carePlusAdded,
            })
        .toList();
    await p.setString(_kCartKey, jsonEncode(cartPayload));
    await p.setString(_kPromoKey, _promoCode);
    await p.setString(_kGstinKey, _gstin);
    await p.setInt(_kThemeKey, _themeMode.index);
  }

  void setTab(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void browseCategory(HardwareCategory category) {
    _selectedCategory = category;
    _currentTabIndex = 1;
    notifyListeners();
  }

  void setCategory(HardwareCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleInStockOnly() {
    _inStockOnly = !_inStockOnly;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  void toggleWishlist(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
    _persist();
  }

  void addToCart(
    Product product, {
    String? variantLabel,
    int? unitPriceInr,
    bool carePlusAdded = false,
  }) {
    final vLabel = variantLabel ??
        (product.variants.isNotEmpty
            ? product.variants.first.label
            : product.colorName);
    final price = unitPriceInr ?? product.priceInr;
    final key = '${product.id}::$vLabel::$carePlusAdded';
    final existingIdx = _cart.indexWhere((c) => c.key == key);
    if (existingIdx >= 0) {
      _cart[existingIdx] =
          _cart[existingIdx].copyWith(quantity: _cart[existingIdx].quantity + 1);
    } else {
      _cart.add(CartItem(
        product: product,
        variantLabel: vLabel,
        unitPriceInr: price,
        quantity: 1,
        carePlusAdded: carePlusAdded,
      ));
    }
    notifyListeners();
    _persist();
  }

  void incrementCartItem(String key) {
    final idx = _cart.indexWhere((c) => c.key == key);
    if (idx < 0) return;
    _cart[idx] = _cart[idx].copyWith(quantity: _cart[idx].quantity + 1);
    notifyListeners();
    _persist();
  }

  void decrementCartItem(String key) {
    final idx = _cart.indexWhere((c) => c.key == key);
    if (idx < 0) return;
    if (_cart[idx].quantity <= 1) {
      _cart.removeAt(idx);
    } else {
      _cart[idx] = _cart[idx].copyWith(quantity: _cart[idx].quantity - 1);
    }
    notifyListeners();
    _persist();
  }

  /// Returns null on success, or an error message if invalid.
  String? applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) {
      _promoCode = '';
      notifyListeners();
      _persist();
      return null;
    }
    if (code == 'QUICKOO500' || code == 'STUDIO10') {
      _promoCode = code;
      notifyListeners();
      _persist();
      return null;
    }
    return 'Invalid code. Try QUICKOO500 or STUDIO10.';
  }

  void clearPromoCode() {
    _promoCode = '';
    notifyListeners();
    _persist();
  }

  void selectAddress(int index) {
    if (index >= 0 && index < _addresses.length) {
      _selectedAddressIndex = index;
      notifyListeners();
    }
  }

  void addAddress(String line1, String city) {
    _addresses.insert(
      0,
      DeliveryAddress(
        id: 'addr-${DateTime.now().millisecondsSinceEpoch}',
        label: 'Express Same-Day · Free',
        line1: line1,
        city: city,
        etaWindow: 'Arrives today within 2 hours',
      ),
    );
    _selectedAddressIndex = 0;
    notifyListeners();
  }

  void selectPaymentMethod(int index) {
    if (index >= 0 && index < paymentMethods.length) {
      _selectedPaymentIndex = index;
      notifyListeners();
    }
  }

  HardwareOrder placeOrder() {
    final orderNum =
        '#QM-${85000 + (_orders.length * 137) % 14000}';
    final items = _cart
        .map((c) => OrderLineItem(
              productId: c.product.id,
              name: c.product.name,
              variantSummary:
                  '${c.variantLabel}${c.carePlusAdded ? ' + Care+' : ''}  ·  Qty ${c.quantity}',
              quantity: c.quantity,
              priceInr: c.lineTotalInr,
              imageAsset: c.product.imageAsset,
            ))
        .toList();

    final order = HardwareOrder(
      orderNumber: orderNum,
      status: OrderStatus.confirmed,
      headline: 'Order confirmed',
      etaText: 'Express 2h dispatch · ${activeAddress.line1}',
      dateLabel: 'Just now',
      totalInr: totalInr,
      isExpress2h: true,
      items: items,
    );

    _orders.insert(0, order);
    _quickooCash += (totalInr * 0.01).round().clamp(50, 1500);
    _cart.clear();
    _promoCode = '';
    notifyListeners();
    _persist();
    return order;
  }

  void reorder(HardwareOrder order) {
    for (final item in order.items) {
      final prod = CatalogData.products.firstWhere(
        (p) => p.id == item.productId,
        orElse: () => CatalogData.products.first,
      );
      addToCart(prod);
    }
    _currentTabIndex = 2; // Jump to Cart
    notifyListeners();
  }

  void updateProfile({
    required String name,
    required String phone,
    required String email,
  }) {
    _userName = name.trim().isEmpty ? _userName : name.trim();
    _userPhone = phone.trim().isEmpty ? _userPhone : phone.trim();
    _userEmail = email.trim().isEmpty ? _userEmail : email.trim();
    notifyListeners();
  }

  void setGstin(String value) {
    _gstin = value.trim().toUpperCase();
    notifyListeners();
    _persist();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
    _persist();
  }

  Future<void> resetAllLocalData() async {
    _prefs?.clear();
    _promoCode = '';
    _gstin = '';
    _seedInitialState();
    notifyListeners();
  }
}
