import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../components/top_bar.dart';
import '../components/hero_section.dart';
import '../components/product_grid.dart';
import '../components/search_bar.dart';
import '../components/filter_dialog.dart';
import '../constants/app_colors.dart';
import '../controllers/product_controller.dart';
import '../controllers/cart_controller.dart';
import '../controllers/auth_controller.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final ProductController productController = Get.put(ProductController());
  final CartController cartController = Get.put(CartController());
  final AuthController authController = Get.find<AuthController>();

  HomeScreen({super.key});

  void _onMenuPressed() {
    Get.to(() => const ProfileScreen());
  }

  void _onShopNowPressed() {
    Get.snackbar(
      'Shop Now',
      'Redirecting to shop...',
      duration: const Duration(seconds: 1),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: Get.context!,
      builder: (context) => FilterDialog(controller: productController),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() => SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TopBar(onMenuPressed: _onMenuPressed),
                  const SizedBox(height: 20),

                  // Search Bar with Filter
                  ProductSearchBar(
                    onSearchChanged: (query) {
                      productController.updateSearchQuery(query);
                    },
                    onFilterPressed: _showFilterDialog,
                  ),
                  const SizedBox(height: 20),

                  // Active Filters Display
                  if (productController.hasActiveFilters)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Wrap(
                        spacing: 8,
                        children: [
                          if (productController.searchQuery.value.isNotEmpty)
                            Chip(
                              label: Text(
                                'Search: ${productController.searchQuery.value}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: AppColors.primary,
                              onDeleted: () {
                                productController.updateSearchQuery('');
                              },
                            ),
                          if (productController.sortBy.value.isNotEmpty)
                            Chip(
                              label: Text(
                                'Sort: ${productController.sortBy.value}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: AppColors.primary,
                              onDeleted: () {
                                productController.updateSort('');
                              },
                            ),
                        ],
                      ),
                    ),

                  HeroSection(onShopNowPressed: _onShopNowPressed),
                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'New Collection',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${productController.getTotalProducts()} items',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (productController.isLoading.value)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.0),
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else if (productController.products.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 48,
                              color: AppColors.textLight.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'No products found',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textMedium,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                              ),
                              onPressed: () {
                                productController.resetFilters();
                              },
                              child: const Text(
                                'Reset Filters',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ProductGrid(
                      products: productController.products,
                      onProductTap: (product) {
                        Get.to(
                          () => ProductDetailScreen(product: product),
                          transition: Transition.rightToLeft,
                        );
                      },
                    ),

                  const SizedBox(height: 30),
                  const Center(
                    child: Text(
                      'Simple fashion, timeless style.',
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontSize: 14,
                      ),
                    ),
                  )
                ],
              ),
            )),
      ),
      floatingActionButton: Obx(
        () => cartController.getCartItemsCount() > 0
            ? FloatingActionButton(
                backgroundColor: AppColors.primary,
                onPressed: () {
                  Get.to(
                    () => CartScreen(),
                    transition: Transition.rightToLeft,
                  );
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(Icons.shopping_cart, color: Colors.white),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '${cartController.getCartItemsCount()}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
