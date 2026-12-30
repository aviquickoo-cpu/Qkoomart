import 'package:flutter/material.dart';

enum HardwareCategory {
  all('All Tech', Icons.grid_view_rounded),
  phones('Phones', Icons.smartphone_rounded),
  audio('Audio', Icons.headphones_rounded),
  watches('Watches', Icons.watch_rounded),
  printers('Printers', Icons.print_rounded),
  scanners('Scanners', Icons.document_scanner_rounded),
  accessories('Cases', Icons.shield_outlined);

  const HardwareCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

class StorageVariant {
  const StorageVariant({
    required this.label,
    required this.priceInr,
  });

  final String label;
  final int priceInr;
}

class ProductSpec {
  const ProductSpec({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.shortName,
    required this.brand,
    required this.category,
    required this.specTag,
    required this.priceInr,
    required this.imageAsset,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.deliveryEta,
    required this.colorName,
    required this.variants,
    required this.specs,
    this.inStockToday = true,
    this.carePlusPriceInr = 8900,
    this.isOfficeEssential = false,
  });

  final String id;
  final String name;
  final String shortName;
  final String brand;
  final HardwareCategory category;
  final String specTag;
  final int priceInr;
  final String imageAsset;
  final String description;
  final double rating;
  final int reviewCount;
  final String deliveryEta;
  final String colorName;
  final List<StorageVariant> variants;
  final List<ProductSpec> specs;
  final bool inStockToday;
  final int carePlusPriceInr;
  final bool isOfficeEssential;
}
