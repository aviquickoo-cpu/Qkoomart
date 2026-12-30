import 'package:flutter_test/flutter_test.dart';
import 'package:quickoo_mart/data/catalog_data.dart';
import 'package:quickoo_mart/models/product.dart';
import 'package:quickoo_mart/state/store_state.dart';

void main() {
  group('StoreState', () {
    test('seeds initial cart, wishlist, and orders', () {
      final store = StoreState();
      expect(store.cartCount, 2);
      expect(store.subtotalInr, 149890);
      expect(store.wishlistIds.length, 4);
      expect(store.orders.length, 3);
    });

    test('applies QUICKOO500 promo code and rejects invalid codes', () {
      final store = StoreState();
      expect(store.applyPromoCode('INVALID'), isNotNull);
      expect(store.discountInr, 0);

      expect(store.applyPromoCode('QUICKOO500'), isNull);
      expect(store.discountInr, 500);
      expect(store.totalInr, 149390);
    });

    test('filters products by category and search query', () {
      final store = StoreState();
      store.setCategory(HardwareCategory.printers);
      expect(store.filteredProducts.length, 2);

      store.setCategory(HardwareCategory.all);
      store.setSearchQuery('ScanSnap');
      expect(store.filteredProducts.length, 1);
      expect(store.filteredProducts.first.id, 'scansnap-ix1600');
    });

    test('placeOrder creates a confirmed order and clears cart', () {
      final store = StoreState();
      final order = store.placeOrder();
      expect(order.items.length, 2);
      expect(store.cartCount, 0);
      expect(store.orders.first.orderNumber, order.orderNumber);
    });

    test('toggleWishlist adds and removes product', () {
      final store = StoreState();
      final id = CatalogData.products.first.id;
      expect(store.isWishlisted(id), isFalse);
      store.toggleWishlist(id);
      expect(store.isWishlisted(id), isTrue);
      store.toggleWishlist(id);
      expect(store.isWishlisted(id), isFalse);
    });
  });
}
