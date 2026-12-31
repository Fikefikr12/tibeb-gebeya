import 'package:ecommerce_frontend/core/util/common/widgets/custom_appbar.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/product_card_horizontal.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/rounded_images.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/section_header.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubCetagoryPage extends StatefulWidget {
  final String title;
  final String image;
  final String categoryId;
  const SubCetagoryPage({
    required this.title,
    required this.image,
    required this.categoryId,
    super.key,
  });

  @override
  State<SubCetagoryPage> createState() => _SubCetagoryPageState();
}

class _SubCetagoryPageState extends State<SubCetagoryPage> {
  @override
  void initState() {
    super.initState();

    context.read<ShopeBloc>().add(LoadSubCategoriesEvent(widget.categoryId));
  }

  @override
  Widget build(BuildContext context) {
    // print("Image url: ${widget.image}");
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          widget.title,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        showBackArrow: true,
      ),
      body: BlocBuilder<ShopeBloc, ShopeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null) {
            return Center(child: Text(state.errorMessage!));
          }
          if (state.subCategories.isEmpty) {
            return const Center(child: Text('No subcategories available'));
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // banner
                  RoundedImage(
                    imageUrl: widget.image,
                    applyImageRadius: true,
                    isNetworkImage: true,
                    fit: BoxFit.cover,
                    padding: EdgeInsets.all(8),
                  ),
                  SizedBox(height: 32),

                  // sub catagory
                  // Column(
                  //   children: [
                  //     SectionHeader(title: 'Sport shoes'),
                  //     SizedBox(height: 36),
                  //     SizedBox(
                  //       height: 120,
                  //       child: ListView.separated(
                  //         itemCount: products.length,
                  //         scrollDirection: Axis.horizontal,
                  //         separatorBuilder: (context, index) =>
                  //             SizedBox(width: 16),
                  //         itemBuilder: (context, index) =>
                  //             ProductCardHorizontal(product: products[index]),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // dynamic subcategorys and product
                  ...state.subCategories.map((item) {
                    final products = item.products;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 32.0),
                      child: Column(
                        children: [
                          SectionHeader(title: item.category.name),

                          const SizedBox(height: 16),

                          if (products.isEmpty)
                            const Text('No products available')
                          else
                            SizedBox(
                              height: 124,
                              child: ListView.separated(
                                itemCount: products.length,
                                scrollDirection: Axis.horizontal,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: 16),
                                itemBuilder: (_, index) {
                                  return ProductCardHorizontal(
                                    product: products[index],
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
