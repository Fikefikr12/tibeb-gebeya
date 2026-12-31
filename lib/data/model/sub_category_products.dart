import 'package:ecommerce_frontend/data/model/category.dart';
import 'package:ecommerce_frontend/data/model/product_model.dart';

class SubCategoryProducts {
  final CategoryModel category;
  final int totalProducts;
  final List<Product> products;

  const SubCategoryProducts({
    required this.category,
    required this.totalProducts,
    required this.products,
  });

  factory SubCategoryProducts.fromJson(Map<String, dynamic> json) {
    final rawCategory = json['category'];
    final categoryJson = rawCategory is Map
        ? Map<String, dynamic>.from(rawCategory)
        : json;
    final rawProducts = json['products'];
    final rawTotalProducts = json['totalProducts'];

    return SubCategoryProducts(
      category: CategoryModel.fromJson(categoryJson),
      totalProducts: rawTotalProducts is num
          ? rawTotalProducts.toInt()
          : int.tryParse(rawTotalProducts?.toString() ?? '') ?? 0,
      products: (rawProducts is List ? rawProducts : const [])
          .whereType<Map>()
          .map(
            (product) => Product.fromJson(Map<String, dynamic>.from(product)),
          )
          .toList(),
    );
  }

  SubCategoryProducts copyWith({
    CategoryModel? category,
    int? totalProducts,
    List<Product>? products,
  }) {
    return SubCategoryProducts(
      category: category ?? this.category,
      totalProducts: totalProducts ?? this.totalProducts,
      products: products ?? this.products,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category.toJson(),
      'totalProducts': totalProducts,
      'products': products.map((product) => product.toJson()).toList(),
    };
  }
}
