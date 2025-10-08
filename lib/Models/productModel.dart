
class Product {
  final int? id;
  final String productName;
  final String skuCode;
  final String category;
  final double regularPrice;
  final double? salePrice;
  final double? taxRate;
  final int stockQuantity;
  final int lowStockAlert;
  final String stockStatus;
  final String? description;
  final String? imagePaths; // Store as JSON string for multiple images
  final bool isDraft;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    this.id,
    required this.productName,
    required this.skuCode,
    required this.category,
    required this.regularPrice,
    this.salePrice,
    this.taxRate,
    required this.stockQuantity,
    required this.lowStockAlert,
    required this.stockStatus,
    this.description,
    this.imagePaths,
    this.isDraft = false,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert Product to Map for database insertion
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_name': productName,
      'sku_code': skuCode,
      'category': category,
      'regular_price': regularPrice,
      'sale_price': salePrice,
      'tax_rate': taxRate,
      'stock_quantity': stockQuantity,
      'low_stock_alert': lowStockAlert,
      'stock_status': stockStatus,
      'description': description,
      'image_paths': imagePaths,
      'is_draft': isDraft ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // Create Product from Map (database result)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id']?.toInt(),
      productName: map['product_name'] ?? '',
      skuCode: map['sku_code'] ?? '',
      category: map['category'] ?? '',
      regularPrice: map['regular_price']?.toDouble() ?? 0.0,
      salePrice: map['sale_price']?.toDouble(),
      taxRate: map['tax_rate']?.toDouble(),
      stockQuantity: map['stock_quantity']?.toInt() ?? 0,
      lowStockAlert: map['low_stock_alert']?.toInt() ?? 0,
      stockStatus: map['stock_status'] ?? '',
      description: map['description'],
      imagePaths: map['image_paths'],
      isDraft: map['is_draft'] == 1,
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: DateTime.parse(map['updated_at']),
    );
  }

  // Create a copy with updated fields
  Product copyWith({
    int? id,
    String? productName,
    String? skuCode,
    String? category,
    double? regularPrice,
    double? salePrice,
    double? taxRate,
    int? stockQuantity,
    int? lowStockAlert,
    String? stockStatus,
    String? description,
    String? imagePaths,
    bool? isDraft,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      skuCode: skuCode ?? this.skuCode,
      category: category ?? this.category,
      regularPrice: regularPrice ?? this.regularPrice,
      salePrice: salePrice ?? this.salePrice,
      taxRate: taxRate ?? this.taxRate,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      lowStockAlert: lowStockAlert ?? this.lowStockAlert,
      stockStatus: stockStatus ?? this.stockStatus,
      description: description ?? this.description,
      imagePaths: imagePaths ?? this.imagePaths,
      isDraft: isDraft ?? this.isDraft,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}