import 'package:ecommerce_frontend/data/model/sub_category_products.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SubCategoryProducts.fromJson', () {
    test('parses a subcategory response with embedded products', () {
      final result = SubCategoryProducts.fromJson({
        'category': {'_id': 'subcategory-1', 'name': 'Shoes'},
        'totalProducts': '1',
        'products': [
          {
            '_id': 'product-1',
            'name': 'Runner',
            'title': 'Running shoe',
            'category': 'subcategory-1',
            'price': 25,
          },
        ],
      });

      expect(result.category.id, 'subcategory-1');
      expect(result.category.name, 'Shoes');
      expect(result.totalProducts, 1);
      expect(result.products, hasLength(1));
      expect(result.products.single.id, 'product-1');
    });

    test('parses a plain subcategory response without embedded products', () {
      final result = SubCategoryProducts.fromJson({
        '_id': 'subcategory-2',
        'name': 'Accessories',
      });

      expect(result.category.id, 'subcategory-2');
      expect(result.category.name, 'Accessories');
      expect(result.products, isEmpty);
    });
  });
}
