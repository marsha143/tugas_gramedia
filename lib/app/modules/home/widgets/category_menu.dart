
import 'package:flutter/material.dart';

class CategoryMenu extends StatelessWidget {
  const CategoryMenu({super.key});

  static const List<Map<String, dynamic>> categories = [
    {'title': 'Bags', 'icon': Icons.shopping_bag_outlined},
    {'title': 'New Arrival', 'icon': Icons.auto_awesome_outlined},
    {'title': 'Sport', 'icon': Icons.sports_basketball_outlined},
    {'title': 'English Books', 'icon': Icons.menu_book_outlined},
    {'title': 'Stationery', 'icon': Icons.edit_outlined},
    {'title': 'Toys', 'icon': Icons.toys_outlined},
    {'title': 'IT', 'icon': Icons.computer_outlined},
    {'title': 'Gramedia Digital', 'icon': Icons.tablet_android_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 4 : 8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 15,
              childAspectRatio: isMobile ? 0.85 : 1.2,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      category['icon'] as IconData,
                      size: 27,
                      color: const Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category['title'] as String,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
