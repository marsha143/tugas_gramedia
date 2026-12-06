
import 'package:flutter/material.dart';

class BannerSection extends StatelessWidget {
  const BannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          if (isMobile) {
            return Column(
              children: [
                _buildPromoCard(
                  image:
                      'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=1000',
                  title: 'Temukan Buku Favoritmu',
                  subtitle: 'Jelajahi koleksi buku pilihan',
                  color: Colors.blue,
                  isLarge: true,
                ),
                const SizedBox(height: 12),

                SizedBox(
                  height: 130,
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildPromoCard(
                          image:
                              'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=700',
                          title: 'New Arrival',
                          subtitle: 'Buku terbaru',
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildPromoCard(
                          image:
                              'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=700',
                          title: 'Best Seller',
                          subtitle: 'Buku terlaris',
                          color: Colors.pink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return SizedBox(
            height: 280,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 2,
                  child: _buildPromoCard(
                    image:
                        'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=1000',
                    title: 'Temukan Buku Favoritmu',
                    subtitle: 'Jelajahi koleksi buku pilihan',
                    color: Colors.blue,
                    isLarge: true,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: _buildPromoCard(
                          image:
                              'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=700',
                          title: 'New Arrival',
                          subtitle: 'Buku terbaru',
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: _buildPromoCard(
                          image:
                              'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=700',
                          title: 'Best Seller',
                          subtitle: 'Buku terlaris',
                          color: Colors.pink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPromoCard({
    required String image,
    required String title,
    required String subtitle,
    required Color color,
    bool isLarge = false,
  }) {
    return Container(
      height: isLarge ? 280 : null,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(isLarge ? 25 : 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              color.withValues(alpha: 0.85),
              color.withValues(alpha: 0.15),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: isLarge ? 28 : 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
