// services/product_service.dart
import 'package:taqreerpro/Models/productModel.dart';

import 'package:taqreerpro/database/database_helper.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // Get all products with optional filters
  Future<List<Product>> getProducts({
    String? category,
    String? status,
    bool? isDraft,
    String? searchQuery,
  }) async {
    try {
      List<Product> products;

      if (searchQuery != null && searchQuery.isNotEmpty) {
        products = await _databaseHelper.searchProducts(searchQuery);
      } else if (category != null && category != 'All') {
        products = await _databaseHelper.getProductsByCategory(category);
      } else if (isDraft == true) {
        products = await _databaseHelper.getDraftProducts();
      } else if (isDraft == false) {
        products = await _databaseHelper.getPublishedProducts();
      } else {
        products = await _databaseHelper.getAllProducts();
      }

      // Apply additional filters
      if (status != null && status != 'All') {
        products = products.where((p) => p.stockStatus == status).toList();
      }

      return products;
    } catch (e) {
      throw Exception('Failed to get products: $e');
    }
  }

  // Get product statistics
  Future<Map<String, int>> getProductStats() async {
    return await _databaseHelper.getProductStats();
  }

  // Get low stock products
  Future<List<Product>> getLowStockProducts() async {
    return await _databaseHelper.getLowStockProducts();
  }

  // Delete product
  Future<bool> deleteProduct(int id) async {
    try {
      final result = await _databaseHelper.deleteProduct(id);
      return result > 0;
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  // Toggle product draft status
  Future<bool> toggleProductStatus(Product product) async {
    try {
      final updatedProduct = product.copyWith(
        isDraft: !product.isDraft,
        updatedAt: DateTime.now(),
      );
      final result = await _databaseHelper.updateProduct(updatedProduct);
      return result > 0;
    } catch (e) {
      throw Exception('Failed to update product status: $e');
    }
  }

  // Update stock quantity
  Future<bool> updateStock(int productId, int newQuantity) async {
    try {
      final product = await _databaseHelper.getProductById(productId);
      if (product != null) {
        final updatedProduct = product.copyWith(
          stockQuantity: newQuantity,
          updatedAt: DateTime.now(),
        );
        final result = await _databaseHelper.updateProduct(updatedProduct);
        return result > 0;
      }
      return false;
    } catch (e) {
      throw Exception('Failed to update stock: $e');
    }
  }
}