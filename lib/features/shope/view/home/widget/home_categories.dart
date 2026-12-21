import 'package:ecommerce_frontend/core/util/common/widgets/circular_image_text.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/sub_catagory/sub_category_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopeBloc, ShopeState>(
      builder: (context, state) {
        final categories = state.categories
            .where((category) => category.parentId == null)
            .toList();
        return SizedBox(
          height: 80,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (_, index) {
              final category = categories[index];

              final categoryImage = category.image.isNotEmpty
                  ? category.image.first
                  : "assets/icons/esh.png";

              debugPrint('CATEGORY ${category.name}: ${category.image}');

              return CircularImageText(
                image: categoryImage,
                title: category.name,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SubCetagoryPage(
                        // products: state.products,
                        categoryId: category.id,
                        title: category.name,
                        image: category.image.isNotEmpty
                            ? category.image.first
                            : "assets/icons/esh.png",
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
