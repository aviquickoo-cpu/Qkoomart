import 'product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.variantLabel,
    required this.unitPriceInr,
    required this.quantity,
    this.carePlusAdded = false,
  });

  final Product product;
  final String variantLabel;
  final int unitPriceInr;
  final int quantity;
  final bool carePlusAdded;

  String get key => '${product.id}::$variantLabel::$carePlusAdded';

  int get lineTotalInr =>
      (unitPriceInr + (carePlusAdded ? product.carePlusPriceInr : 0)) *
      quantity;

  CartItem copyWith({
    int? quantity,
    bool? carePlusAdded,
  }) {
    return CartItem(
      product: product,
      variantLabel: variantLabel,
      unitPriceInr: unitPriceInr,
      quantity: quantity ?? this.quantity,
      carePlusAdded: carePlusAdded ?? this.carePlusAdded,
    );
  }
}
