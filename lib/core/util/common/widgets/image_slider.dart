import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_frontend/core/util/constants/app.colors.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/rounded_images.dart';
import 'package:ecommerce_frontend/data/model/banner.dart';
import 'package:ecommerce_frontend/features/settings/settings_page.dart';
import 'package:ecommerce_frontend/features/shope/view/cart/cart_page.dart';
import 'package:ecommerce_frontend/features/shope/view/checkout/checkout_page.dart';
import 'package:ecommerce_frontend/features/shope/view/wishlist/wish_list_page.dart';
import 'package:flutter/material.dart';

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key, required this.banners});

  final List<BannerModel> banners;

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  int _currentIndex = 0;

  void _navigateToScreen(BuildContext context, String? targetScreen) {
    if (targetScreen == null || targetScreen.isEmpty) return;

    switch (targetScreen) {
      case 'cart':
        Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
        break;

      case 'checkout':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CheckoutPage()),
        );
        break;

      case 'favorites':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => WishListPage()),
        );
        break;

      case 'settings':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SettingsPage()),
        );
        break;

      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Page not found: $targetScreen')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        CarouselSlider(
          key: ValueKey(widget.banners.length),
          options: CarouselOptions(
            height: 170,
            viewportFraction: 1.0,

            // Automatic sliding
            autoPlay: widget.banners.length > 1,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 600),
            autoPlayCurve: Curves.easeInOutCubic,

            // Manual interaction
            enableInfiniteScroll: widget.banners.length > 1,
            pauseAutoPlayOnTouch: true,
            pauseAutoPlayOnManualNavigate: true,

            // Update active indicator
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: widget.banners.map((banner) {
            return Builder(
              builder: (context) {
                return RoundedImage(
                  imageUrl: banner.imageUrl,
                  height: 170,
                  width: double.infinity,
                  isNetworkImage: true,
                  onPressed: () {
                    _navigateToScreen(context, banner.targetScreen);
                  },
                );
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 16),

        // Animated page indicators
        if (widget.banners.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.banners.length, (index) {
              final isActive = _currentIndex == index;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                width: isActive ? 28 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isActive ? AppColor.primary : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }),
          ),
      ],
    );
  }
}
