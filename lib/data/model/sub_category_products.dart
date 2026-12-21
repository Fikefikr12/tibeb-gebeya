import 'package:ecommerce_frontend/data/model/category.dart';
import 'package:ecommerce_frontend/data/model/product_model.dart';

class SubCategoryProducts {
  final CategoryModel category;
  final List<Product> products;

  const SubCategoryProducts({required this.category, this.products = const []});

  factory SubCategoryProducts.fromJson(Map<String, dynamic> json) {
    return SubCategoryProducts(
      category: CategoryModel.fromJson(
        json['category'] as Map<String, dynamic>,
      ),
      products:
          (json['products'] as List<dynamic>?)
              ?.map((item) => Product.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category.toJson(),
      'products': products.map((product) => product.toJson()).toList(),
    };
  }
}
