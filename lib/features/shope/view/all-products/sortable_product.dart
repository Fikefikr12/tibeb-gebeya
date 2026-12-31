import 'package:ecommerce_frontend/core/util/common/widgets/product_card_vertical.dart';
import 'package:ecommerce_frontend/core/util/constants/app.colors.dart';
import 'package:ecommerce_frontend/data/model/product_model.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/home/widget/grid_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SortableProduct extends StatefulWidget {
  const SortableProduct({super.key});

  @override
  State<SortableProduct> createState() => _SortableProductState();
}

class _SortableProductState extends State<SortableProduct> {
  String selectedSort = "Name";

  final List<String> sortOptions = [
    'Name',
    'Higher Price',
    'Lower Price',
    'Sale',
    'Newest',
  ];

  List<Product> sortProducts(List<Product> products) {
    final sortedProducts = List<Product>.from(products);

    switch (selectedSort) {
      case 'Name':
        sortedProducts.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;

      case 'Higher Price':
        sortedProducts.sort((a, b) => b.displayPrice.compareTo(a.displayPrice));
        break;

      case 'Lower Price':
        sortedProducts.sort((a, b) => a.displayPrice.compareTo(b.displayPrice));
        break;

      case 'Sale':
        sortedProducts.sort(
          (a, b) => b.discountPercent.compareTo(a.discountPercent),
        );
        break;

      case 'Newest':
        sortedProducts.sort((a, b) {
          final dateA = a.createdAt;
          final dateB = b.createdAt;

          if (dateA == null && dateB == null) return 0;
          if (dateA == null) return 1;
          if (dateB == null) return -1;

          return dateB.compareTo(dateA);
        });
        break;
    }

    return sortedProducts;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopeBloc, ShopeState>(
      builder: (context, state) {
        // loading state
        if (state.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        // empty state
        if (state.products.isEmpty) {
          return Text('No Products Found');
        }

        final products = sortProducts(state.products);

        return Column(
          children: [
            DropdownButtonFormField(
              value: selectedSort,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.sort_sharp),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColor.borderPrimary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColor.borderPrimary),
                ),
              ),
              items: sortOptions
                  .map(
                    (option) => DropdownMenuItem<String>(
                      value: option,
                      child: Text(
                        option,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  selectedSort = value;
                });
              },
            ),
            SizedBox(height: 32),
            GridLayout(
              itemCount: products.length,
              itemBuilder: (_, index) {
                return ProductCardVertical(product: products[index]);
              },
            ),
          ],
        );
      },
    );
  }
}
