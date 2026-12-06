
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:gramedia/app/utils/widgets/header.dart';
import 'package:gramedia/app/utils/widgets/footer.dart';

import '../controllers/home_controller.dart';
import '../widgets/banner_section.dart';
import '../widgets/category_menu.dart';
import '../widgets/preorder_section.dart';
import '../widgets/trending_category_section.dart';
import '../widgets/sale_section.dart';
import '../widgets/best_seller_section.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Header(),

            SizedBox(height: 20),
            BannerSection(),

            CategoryMenu(),

            SizedBox(height: 20),
            PreorderSection(),

            SizedBox(height: 35),
            TrendingCategorySection(),

            SizedBox(height: 35),
            SaleSection(),

            SizedBox(height: 35),
            BestSellerSection(),

            SizedBox(height: 40),
            Footer(),
          ],
        ),
      ),
    );
  }
}
