import '../models/product_model.dart';

class ProductService {
  // Static sample data - bisa diganti dengan API call later
  static final List<Product> _products = [
    Product(
      id: '1',
      title: 'Soft Beige',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 79.99,
      description: 'Comfortable soft beige outfit for everyday wear',
    ),
    Product(
      id: '2',
      title: 'Classic Style',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 89.99,
      description: 'Timeless classic style perfect for any occasion',
    ),
    Product(
      id: '3',
      title: 'Elegant Design',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 99.99,
      description: 'Elegant design with modern touches',
    ),
    Product(
      id: '4',
      title: 'Premium Quality',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 109.99,
      description: 'Premium quality material for luxury feel',
    ),
    Product(
      id: '5',
      title: 'Modern Fashion',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 49.99,
      description: 'Contemporary style for trendy appearance',
    ),
    Product(
      id: '6',
      title: 'Casual Wear',
      image:
          'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=800&q=80',
      price: 59.99,
      description: 'Comfortable casual outfit for daily use',
    ),
  ];

  // Get all products
  static Future<List<Product>> getProducts() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _products;
  }

  // Get product by id
  static Future<Product?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Search products
  static Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (query.isEmpty) return _products;
    
    return _products
        .where((product) =>
            product.title.toLowerCase().contains(query.toLowerCase()) ||
            product.description.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // Filter products by price range
  static Future<List<Product>> filterByPrice(
    double minPrice,
    double maxPrice,
  ) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _products
        .where((product) =>
            product.price >= minPrice && product.price <= maxPrice)
        .toList();
  }

  // Sort products
  static Future<List<Product>> sortProducts(
    List<Product> products, {
    required String sortBy, // 'price_asc', 'price_desc', 'name_asc', 'name_desc'
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final sorted = List<Product>.from(products);

    switch (sortBy) {
      case 'price_asc':
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_desc':
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'name_asc':
        sorted.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'name_desc':
        sorted.sort((a, b) => b.title.compareTo(a.title));
        break;
    }

    return sorted;
  }

  // Advanced search with filters
  static Future<List<Product>> advancedSearch({
    String? query,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var results = _products;

    // Search by query
    if (query != null && query.isNotEmpty) {
      results = results
          .where((product) =>
              product.title.toLowerCase().contains(query.toLowerCase()) ||
              product.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    // Filter by price
    if (minPrice != null || maxPrice != null) {
      results = results.where((product) {
        final min = minPrice ?? 0;
        final max = maxPrice ?? double.infinity;
        return product.price >= min && product.price <= max;
      }).toList();
    }

    // Sort results
    if (sortBy != null && sortBy.isNotEmpty) {
      results = await sortProducts(results, sortBy: sortBy);
    }

    return results;
  }

  // Get price range
  static Future<Map<String, double>> getPriceRange() async {
    await Future.delayed(const Duration(milliseconds: 200));
    double minPrice = _products.map((p) => p.price).reduce((a, b) => a < b ? a : b);
    double maxPrice = _products.map((p) => p.price).reduce((a, b) => a > b ? a : b);
    return {
      'min': minPrice,
      'max': maxPrice,
    };
  }

  // Get favorites (can be enhanced with local storage)
  static Future<List<Product>> getFavorites() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products; // For now, return all as favorites
  }
}
