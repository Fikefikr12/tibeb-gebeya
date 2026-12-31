import 'package:ecommerce_frontend/core/service/toast_service.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/brand_title_with_verification.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/product_title_text.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/rounded_images.dart';
import 'package:ecommerce_frontend/core/util/constants/app.colors.dart';
import 'package:ecommerce_frontend/core/util/formatter/formatter.dart';
import 'package:ecommerce_frontend/data/model/cart_Item.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/shope_event.dart';

class CartItem extends StatelessWidget {
  final CartItemModel item;
  const CartItem({super.key, required this.item});

  Future<void> removeCartItem(BuildContext context) async {
    final shouldRemove = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Remove Product'),
          content: const Text(
            'Are you sure you want to remove this product from your cart?',
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue.withOpacity(0.8),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, false);
                    },
                    child: const Text('Cancel'),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, true);
                      ToastService.showSuccessToast(
                        context: context,
                        message: 'Item removed from cart ',
                      );
                    },

                    child: Text('OK'),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
    if (shouldRemove == true && context.mounted) {
      context.read<ShopeBloc>().add(RemoveCartItemEvent(itemId: item.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = item.productItem;
    final img = item.displayImage;
    final hasImage = img.isNotEmpty;

    const labelStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w300);
    const valueStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w600);

    return Row(
      children: [
        BlocBuilder<ShopeBloc, ShopeState>(
          builder: (context, state) {
            if (state.isLoading) {
              return CircularProgressIndicator();
            }
            return RoundedImage(
              width: 80,
              height: 80,
              imageUrl: hasImage ? img : "assets/images/onbording/es1.jpg",
              isNetworkImage: hasImage,
              backgroundColor: Colors.white,
              fit: BoxFit.cover,
            );
          },
        ),
        SizedBox(width: 24),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BrandTitleWithVerification(
              //   title: product.brand,
              //   iconColor: AppColor.buttonPrimary,
              // ),
              ProductTitleText(title: product.title, size: 16, maxLines: 1),

              // color / size come from the product detail page
              if (item.selectedColor != null || item.selectedSize != null)
                Text.rich(
                  TextSpan(
                    children: [
                      if (item.selectedColor != null) ...[
                        const TextSpan(text: 'Color : ', style: labelStyle),
                        TextSpan(
                          text: '${item.selectedColor}',
                          style: valueStyle,
                        ),
                      ],

                      // if (item.selectedSize != null) ...[],
                      if (item.selectedSize != null) ...[
                        const TextSpan(text: '    Size : ', style: labelStyle),
                        TextSpan(text: item.selectedSize, style: valueStyle),
                      ],
                    ],
                  ),
                ),
              Text(
                // '\$${item.unitPrice.toStringAsFixed(2)} each',
                AppFormatter.formatCurrency(item.unitPrice),

                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            removeCartItem(context);
          },
          icon: Icon(Icons.delete, color: Colors.red, size: 20),
        ),
      ],
    );
  }
}
