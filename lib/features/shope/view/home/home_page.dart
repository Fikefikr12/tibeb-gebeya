import 'dart:async';

import 'package:ecommerce_frontend/core/l10n/l10n.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/circular_image_text.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/image_slider.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/product_card_vertical.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/section_header.dart';
import 'package:ecommerce_frontend/core/util/getxController/product_controller.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/all-products/all_products_page.dart';
import 'package:ecommerce_frontend/features/shope/view/home/widget/grid_layout.dart';
import 'package:ecommerce_frontend/features/shope/view/home/widget/home_categories.dart';
import 'package:ecommerce_frontend/features/shope/view/sub_catagory/sub_category_page.dart';
import 'package:ecommerce_frontend/features/shope/widgets/header_container.dart';
import 'package:ecommerce_frontend/features/shope/view/home/widget/home_app_bar.dart';
import 'package:ecommerce_frontend/features/shope/view/home/widget/search_Container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  Timer? debounce;

  @override
  void initState() {
    super.initState();

    context.read<ShopeBloc>().add(GetAllCategoriesEvent());
    context.read<ShopeBloc>().add(GetAllProductsEvent(limit: 2));
    context.read<ShopeBloc>().add(GetAllBannersEvent());
    context.read<ShopeBloc>().add(GetCartEvent());
  }

  void onSearchChanged(String value) {
    debounce?.cancel();

    debounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      context.read<ShopeBloc>().add(SearchProductEvent(query: value));
    });

    setState(() {});
  }

  void clearSearch() {
    debounce?.cancel();
    searchController.clear();

    context.read<ShopeBloc>().add(SearchProductEvent(query: ''));
    context.read<ShopeBloc>().add(GetAllProductsEvent(limit: 4));

    setState(() {});
  }

  @override
  void dispose() {
    debounce?.cancel();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(ProductController());
    return BlocBuilder<ShopeBloc, ShopeState>(
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                HeaderContainer(
                  child: Column(
                    children: [
                      HomeAppBar(),

                      const SizedBox(height: 15),

                      // SizedBox(height: 30),
                      SearchContainer(
                        text: context.l10n.searchInStore,
                        showBorder: false,
                        onTap: () {},
                        controller: searchController,
                        onChanged: onSearchChanged,
                        onClear: clearSearch,
                      ),
                      SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.only(left: 24.0),
                        child: Column(
                          children: [
                            SectionHeader(
                              title: context.l10n.popularCategories,
                              ShowActionButton: false,
                              textColor: Colors.white,
                            ),

                            SizedBox(height: 15),

                            HomeCategories(),
                            SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                /// body part
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      ImageSlider(banners: state.banners),
                      SizedBox(height: 15),

                      SectionHeader(
                        title: context.l10n.popularProducts,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AllProductsPage(
                                title: context.l10n.popularProducts,
                              ),
                            ),
                          );
                          // .then(
                          //   (_) => {
                          //     context.read<ShopeBloc>().add(
                          //       GetAllProductsEvent(limit: 2),
                          //     ),
                          //   },
                          // );
                        },
                      ),
                      SizedBox(height: 15),
                      GridLayout(
                        itemCount: state.products.length,
                        itemBuilder: (_, index) {
                          final product = state.products[index];
                          return ProductCardVertical(product: product);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
