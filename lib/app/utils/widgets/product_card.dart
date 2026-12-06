
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../style/app_colors.dart';
import '../style/app_styles.dart';
import '../../modules/home/models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final isPhone = context.isPhone;

    final double cardWidth = isPhone ? 130 : 190;
    final double cardHeight = isPhone ? 200 : 280;

    return SizedBox(
      width: cardWidth,
      height: cardHeight,
      child: Container(
        padding: EdgeInsets.all(isPhone ? 8 : 12),
        decoration: AppStyles.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Image.network(
                      product.image,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.book_outlined,
                            size: 45,
                            color: AppColors.secondaryText,
                          ),
                        );
                      },
                    ),
                  ),

                  if (product.discount != null)
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.discount,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${product.discount}% OFF',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(height: isPhone ? 5 : 7),

            Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isPhone ? 11 : 14,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              product.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isPhone ? 9 : 11,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              'Rp${product.price}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isPhone ? 11 : 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            if (product.originalPrice != null)
              Text(
                'Rp${product.originalPrice}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isPhone ? 9 : 11,
                  color: AppColors.secondaryText,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
