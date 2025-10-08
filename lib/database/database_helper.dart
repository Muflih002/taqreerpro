import 'package:taqreerpro/Models/productModel.dart';
import 'package:taqreerpro/Models/bill_model.dart';

// In-memory replacement for local database usage.
// This preserves the same public API used across the app but
// keeps data in memory (non-persistent). It's intended to
// remove sqflite/local DB dependency while keeping call sites unchanged.

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // In-memory stores
  final List<Map<String, dynamic>> _products = [];
  final List<Map<String, dynamic>> _bills = [];
  final List<Map<String, dynamic>> _billItems = [];

  int _productAutoId = 1;
  int _billAutoId = 1;
  int _billItemAutoId = 1;

  // No-op initializer retained to keep call sites compatible
  Future<void> initializeDatabase() async => Future.value();

  // Backwards-compatible 'database' getter used by some call sites.
  // Returns this helper (not a sqflite Database) — we update call sites
  // that previously used raw DB calls to use helper methods.
  Future<DatabaseHelper> get database async => this;

  // PRODUCT METHODS
  Future<int> insertProduct(Product product) async {
    final map = product.toMap();
    final id = _productAutoId++;
    map['id'] = id;
    // Ensure created_at/updated_at are ISO strings
    map['created_at'] = product.createdAt.toIso8601String();
    map['updated_at'] = product.updatedAt.toIso8601String();
    _products.add(Map<String, dynamic>.from(map));
    return id;
  }

  Future<int> updateProduct(Product product) async {
    if (product.id == null) return 0;
    final idx = _products.indexWhere((p) => p['id'] == product.id);
    if (idx == -1) return 0;
    final map = product.toMap();
    _products[idx] = Map<String, dynamic>.from(map);
    return 1;
  }

  Future<int> deleteProduct(int id) async {
    final before = _products.length;
    _products.removeWhere((p) => p['id'] == id);
    // Also remove any bill_items that referenced this product
    _billItems.removeWhere((bi) => bi['product_id'] == id);
    return before - _products.length;
  }

  Future<List<Product>> getAllProducts() async {
    final copy = List<Map<String, dynamic>>.from(_products);
    copy.sort((a, b) => b['created_at'].toString().compareTo(a['created_at'].toString()));
    return copy.map((m) => Product.fromMap(m)).toList();
  }

  Future<Product?> getProductById(int id) async {
    final map = _products.firstWhere((p) => p['id'] == id, orElse: () => {});
    if (map.isEmpty) return null;
    return Product.fromMap(map);
  }

  Future<Product?> getProductBySku(String sku) async {
    final map = _products.firstWhere((p) => p['sku_code'] == sku, orElse: () => {});
    if (map.isEmpty) return null;
    return Product.fromMap(map);
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final filtered = _products.where((p) => p['category'] == category).toList();
    filtered.sort((a, b) => b['created_at'].toString().compareTo(a['created_at'].toString()));
    return filtered.map((m) => Product.fromMap(m)).toList();
  }

  Future<List<Product>> getDraftProducts() async {
    final filtered = _products.where((p) => (p['is_draft'] == 1)).toList();
    filtered.sort((a, b) => b['updated_at'].toString().compareTo(a['updated_at'].toString()));
    return filtered.map((m) => Product.fromMap(m)).toList();
  }

  Future<List<Product>> getPublishedProducts() async {
    final filtered = _products.where((p) => (p['is_draft'] == 0)).toList();
    filtered.sort((a, b) => b['created_at'].toString().compareTo(a['created_at'].toString()));
    return filtered.map((m) => Product.fromMap(m)).toList();
  }

  Future<List<Product>> searchProducts(String query) async {
    final filtered = _products.where((p) {
      final name = (p['product_name'] ?? '').toString().toLowerCase();
      final sku = (p['sku_code'] ?? '').toString().toLowerCase();
      final q = query.toLowerCase();
      return name.contains(q) || sku.contains(q);
    }).toList();
    filtered.sort((a, b) => b['created_at'].toString().compareTo(a['created_at'].toString()));
    return filtered.map((m) => Product.fromMap(m)).toList();
  }

  Future<List<Product>> getLowStockProducts() async {
    final filtered = _products.where((p) {
      final qty = (p['stock_quantity'] ?? 0) as int;
      final alert = (p['low_stock_alert'] ?? 0) as int;
      final isDraft = (p['is_draft'] ?? 0) as int;
      return qty <= alert && isDraft == 0;
    }).toList();
    filtered.sort((a, b) => (a['stock_quantity'] as int).compareTo(b['stock_quantity'] as int));
    return filtered.map((m) => Product.fromMap(m)).toList();
  }

  Future<Map<String, int>> getProductStats() async {
    final total = _products.length;
    final draft = _products.where((p) => (p['is_draft'] == 1)).length;
    final published = _products.where((p) => (p['is_draft'] == 0)).length;
    final lowStock = _products.where((p) {
      final qty = (p['stock_quantity'] ?? 0) as int;
      final alert = (p['low_stock_alert'] ?? 0) as int;
      final isDraft = (p['is_draft'] ?? 0) as int;
      return qty <= alert && isDraft == 0;
    }).length;

    return {
      'total': total,
      'draft': draft,
      'published': published,
      'lowStock': lowStock,
    };
  }

  Future<bool> skuExists(String sku, [int? excludeId]) async {
    final found = _products.where((p) => p['sku_code'] == sku && (excludeId == null || p['id'] != excludeId)).isNotEmpty;
    return found;
  }

  Future<void> close() async => Future.value();

  // BILL METHODS
  Future<int> saveBill(Bill bill) async {
    final billMap = bill.toMap();
    final billId = _billAutoId++;
    billMap['id'] = billId;
    billMap['created_at'] = bill.createdAt.toIso8601String();
    _bills.add(Map<String, dynamic>.from(billMap));

    for (var item in bill.items) {
      final itemMap = item.toMap();
      final itemId = _billItemAutoId++;
      itemMap['id'] = itemId;
      itemMap['bill_id'] = billId;
      _billItems.add(Map<String, dynamic>.from(itemMap));
    }

    return billId;
  }

  Future<List<Bill>> getBills() async {
    final List<Bill> bills = [];
    for (var billMap in _bills) {
      final id = billMap['id'] as int;
      final items = await getBillItems(id);
      bills.add(Bill.fromMap(billMap, items));
    }
    // sort descending by created_at
    bills.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return bills;
  }

  Future<List<BillItem>> getBillItems(int billId) async {
    final List<BillItem> items = [];
    for (var itemMap in _billItems.where((bi) => bi['bill_id'] == billId)) {
      final productId = itemMap['product_id'] as int;
      final product = await getProductById(productId);
      if (product != null) {
        items.add(BillItem.fromMap(itemMap, product));
      }
    }
    return items;
  }
}