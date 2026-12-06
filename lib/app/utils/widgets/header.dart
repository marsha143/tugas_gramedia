
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../style/app_colors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final isPhone = context.isPhone;

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isPhone ? 16 : 40,
              vertical: isPhone ? 14 : 20,
            ),
            child: isPhone
                ? _buildMobileHeader()
                : _buildDesktopHeader(),
          ),

          _buildNavigation(context),
        ],
      ),
    );
  }

  // HEADER DESKTOP
  Widget _buildDesktopHeader() {
    return Row(
      children: [
        const Text(
          'gramedia',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(width: 30),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: [
              Icon(Icons.grid_view_rounded, size: 18),
              SizedBox(width: 8),
              Text(
                'Kategori',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down, size: 18),
            ],
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: _buildSearchField(),
        ),

        const SizedBox(width: 28),

        const Icon(
          Icons.person_outline,
          size: 27,
        ),

        const SizedBox(width: 8),

        const Text(
          'Masuk',
          style: TextStyle(fontSize: 13),
        ),

        const SizedBox(width: 22),

        const Icon(
          Icons.shopping_cart_outlined,
          size: 27,
        ),
      ],
    );
  }

  // HEADER MOBILE
  Widget _buildMobileHeader() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'gramedia',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const Row(
              children: [
                Icon(
                  Icons.person_outline,
                  size: 25,
                ),
                SizedBox(width: 18),
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 25,
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildSearchField(),
      ],
    );
  }

  // SEARCH FIELD
  Widget _buildSearchField() {
    return SizedBox(
      height: 44,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari Produk, Judul Buku, Penulis...',
          hintStyle: const TextStyle(
            fontSize: 13,
            color: AppColors.secondaryText,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 21,
          ),
          filled: true,
          fillColor: const Color(0xFFF7F7F7),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: AppColors.border,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  // NAVIGATION MENU
  Widget _buildNavigation(BuildContext context) {
    final isPhone = context.isPhone;

    final menus = [
      'Buku Baru',
      'Buku Pilihan',
      'Best Seller',
      'International Books',
      'E-Book',
      'Promo',
    ];

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isPhone ? 16 : 40,
        vertical: 13,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: menus.map((menu) {
            return Padding(
              padding: EdgeInsets.only(
                right: isPhone ? 22 : 32,
              ),
              child: Text(
                menu,
                style: TextStyle(
                  fontSize: isPhone ? 12 : 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryText,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
