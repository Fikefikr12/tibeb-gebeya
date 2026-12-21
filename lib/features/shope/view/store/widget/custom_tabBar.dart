import 'package:ecommerce_frontend/core/util/constants/app.colors.dart';
import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget implements PreferredSize {
  const CustomTabBar({super.key, required this.tabs});

  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorColor: AppColor.primary,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 3,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.blueGrey,
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        tabs: tabs,
      ),
    );
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(50);
}
