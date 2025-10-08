import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/Models/bill_model.dart';
import 'package:taqreerpro/Models/productModel.dart';
import 'package:taqreerpro/services/bill_service.dart';
import 'package:taqreerpro/services/product_service.dart';

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  final ProductService _productService = ProductService();
  final BillService _billService = BillService();
  String selectedCategory = 'All';
  List<BillItem> billItems = [];
  List<Product> _products = [];
  bool _isLoading = true;
  String customerName = '';
  String contactNumber = '';
  String email = '';
  String selectedPaymentMethod = 'Cash';
  String billNumber = 'BILL-2024-001';
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _contactNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final List<String> categories = [
    'All',
    'Electronics',
    'Clothing',
    'Books',
    'Home & Garden',
    'Sports',
    'Beauty',
    'Toys'
  ];
  final List<String> paymentMethods = ['Cash', 'Card', 'UPI', 'Other'];

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _customerNameController.dispose();
    _contactNumberController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts({String? searchQuery}) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final products = await _productService.getProducts(
        category: selectedCategory == 'All' ? null : selectedCategory,
        searchQuery: searchQuery?.isNotEmpty ?? false ? searchQuery : null,
        isDraft: false,
      );

      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading products: $e')),
      );
    }
  }

  void _onSearchChanged() {
    Future.delayed(Duration(milliseconds: 500), () {
      if (_searchController.text == _searchController.text) {
        _loadProducts(searchQuery: _searchController.text);
      }
    });
  }

  List<Product> get filteredProducts {
    return _products;
  }

  double get subtotal => billItems.fold(0, (sum, item) => sum + item.total);

  double get tax => subtotal * 0.10;

  double get discount => 5.00;

  double get total => subtotal + tax - discount;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            _buildTopBar(themeProvider),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 700) {
                    return Column(
                      children: [
                        Expanded(child: _buildProductSection(themeProvider)),
                        SizedBox(
                          height: 300,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: _buildBillSection(themeProvider),
                          ),
                        ),
                      ],
                    );
                  } else {
                    return Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: _buildProductSection(themeProvider),
                        ),
                        SizedBox(
                          width: 500,
                          child: Column(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: _buildBillSection(themeProvider),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(ThemeProvider themeProvider) {
    return Container(
      height: 70,
      margin: EdgeInsets.only(left: 20, right: 20, top: 20),
      padding: EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 0),
          ),
        ],
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
      ),
      child: Row(
        children: [
          Text(
            'New Bill',
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: themeProvider.fontSize + 8,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          SizedBox(
            width: 300,
            height: 40,
            child: TextField(
              controller: _searchController,
              style: TextStyle(
                fontSize: themeProvider.fontSize,
                color: themeProvider.textColor,
              ),
              decoration: InputDecoration(
                hintText: 'Search products...',
                hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.5)),
                prefixIcon: Icon(
                  Icons.search,
                  size: 20,
                  color: themeProvider.textColor.withOpacity(0.7),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: themeProvider.borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: themeProvider.borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: themeProvider.themeColor),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                filled: true,
                fillColor: themeProvider.surfaceColor,
              ),
            ),
          ),
          SizedBox(width: 16),
          Icon(
            Icons.notifications_outlined,
            color: themeProvider.textColor.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  Widget _buildProductSection(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchAndCategories(themeProvider),
          SizedBox(height: 20),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : filteredProducts.isEmpty
                    ? Center(child: Text('No products found'))
                    : ScrollConfiguration(
                        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _calculateCrossAxisCount(context),
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            mainAxisExtent: 105,
                          ),
                          itemCount: filteredProducts.length,
                          itemBuilder: (context, index) {
                            return _buildProductCard(filteredProducts[index], themeProvider);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  int _calculateCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 600) return 1;
    if (width < 900) return 2;
    return 3;
  }

  Widget _buildSearchAndCategories(ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          height: 44,
          child: TextField(
            controller: _searchController,
            style: TextStyle(
              fontSize: themeProvider.fontSize,
              color: themeProvider.textColor,
            ),
            decoration: InputDecoration(
              hintText: 'Search products...',
              hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.5)),
              prefixIcon: Icon(
                Icons.search,
                size: 20,
                color: themeProvider.textColor.withOpacity(0.7),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: themeProvider.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: themeProvider.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: themeProvider.themeColor),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
              filled: true,
              fillColor: themeProvider.surfaceColor,
            ),
          ),
        ),
        SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories.map((category) {
              final isSelected = selectedCategory == category;
              return Container(
                margin: EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () {
                    setState(() => selectedCategory = category);
                    _loadProducts(searchQuery: _searchController.text);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? themeProvider.themeColor : themeProvider.surfaceColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? themeProvider.themeColor : themeProvider.borderColor,
                      ),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? Colors.white : themeProvider.textColor,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        fontSize: themeProvider.fontSize,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(Product product, ThemeProvider themeProvider) {
    return Container(
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeProvider.borderColor),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.shade200,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.productName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Stock: ${product.stockQuantity}',
                  style: TextStyle(
                    color: product.stockQuantity <= product.lowStockAlert
                        ? Colors.red
                        : themeProvider.textColor.withOpacity(0.6),
                    fontSize: themeProvider.fontSize - 2,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '\$${(product.salePrice ?? product.regularPrice).toStringAsFixed(2)}',
                      style: TextStyle(
                        color: themeProvider.themeColor,
                        fontWeight: FontWeight.bold,
                        fontSize: themeProvider.fontSize,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () => _addToBill(product),
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: product.stockQuantity > 0
                              ? themeProvider.themeColor
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillSection(ThemeProvider themeProvider) {
    return Container(
      margin: EdgeInsets.only(bottom: 20, right: 20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCustomerInfo(themeProvider),
            _buildBillDetails(themeProvider),
            _buildBillItems(themeProvider),
            _buildBillSummary(themeProvider),
            _buildPaymentMethods(themeProvider),
            _buildActionButtons(themeProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerInfo(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Customer Information',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 2,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _customerNameController,
                  style: TextStyle(
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                  decoration: _inputDecoration('Customer Name', themeProvider),
                  onChanged: (value) => setState(() => customerName = value),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _contactNumberController,
                  style: TextStyle(
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                  decoration: _inputDecoration('Contact Number', themeProvider),
                  onChanged: (value) => setState(() => contactNumber = value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _emailController,
            style: TextStyle(
              fontSize: themeProvider.fontSize,
              color: themeProvider.textColor,
            ),
            decoration: _inputDecoration('Email (Optional)', themeProvider),
            onChanged: (value) => setState(() => email = value),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, ThemeProvider themeProvider) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.5)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: themeProvider.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: themeProvider.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: themeProvider.themeColor),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      filled: true,
      fillColor: themeProvider.surfaceColor,
    );
  }

  Widget _buildBillDetails(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bill Number',
                  style: TextStyle(
                    color: themeProvider.textColor.withOpacity(0.6),
                    fontSize: themeProvider.fontSize - 2,
                  ),
                ),
                Text(
                  billNumber,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Date & Time',
                  style: TextStyle(
                    color: themeProvider.textColor.withOpacity(0.6),
                    fontSize: themeProvider.fontSize - 2,
                  ),
                ),
                Text(
                  '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year} - ${DateTime.now().hour}:${DateTime.now().minute}',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillItems(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Item',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: themeProvider.fontSize - 2,
                      color: themeProvider.textColor,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      'Qty',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: themeProvider.fontSize - 2,
                        color: themeProvider.textColor,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      'Price',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: themeProvider.fontSize - 2,
                        color: themeProvider.textColor,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      'Total',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: themeProvider.fontSize - 2,
                        color: themeProvider.textColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 32),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: billItems.length,
            itemBuilder: (context, index) {
              final item = billItems[index];
              return Container(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        item.product.productName,
                        style: TextStyle(
                          fontSize: themeProvider.fontSize,
                          color: themeProvider.textColor,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => _decrementQuantity(index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: themeProvider.themeColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: themeProvider.themeColor),
                                ),
                                padding: EdgeInsets.all(2),
                                child: Icon(
                                  Icons.remove,
                                  size: 14,
                                  color: themeProvider.themeColor,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '${item.quantity}',
                                style: TextStyle(
                                  fontSize: themeProvider.fontSize,
                                  color: themeProvider.textColor,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _incrementQuantity(index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: item.quantity < item.product.stockQuantity
                                      ? themeProvider.themeColor
                                      : Colors.grey,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: themeProvider.themeColor),
                                ),
                                padding: EdgeInsets.all(2),
                                child: Icon(
                                  Icons.add,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Text(
                          '\$${(item.product.salePrice ?? item.product.regularPrice).toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: themeProvider.fontSize,
                            color: themeProvider.textColor,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Text(
                          '\$${item.total.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: themeProvider.fontSize,
                            color: themeProvider.textColor,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _removeFromBill(index),
                      child: Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(
                          Icons.delete_outline,
                          size: 16,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBillSummary(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Divider(color: themeProvider.borderColor),
          _buildSummaryRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}', themeProvider),
          _buildSummaryRow('Tax (10%)', '\$${tax.toStringAsFixed(2)}', themeProvider),
          _buildSummaryRow('Discount', '-\$${discount.toStringAsFixed(2)}', themeProvider, isDiscount: true),
          Divider(color: themeProvider.borderColor),
          _buildSummaryRow('Total', '\$${total.toStringAsFixed(2)}', themeProvider, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String amount, ThemeProvider themeProvider,
      {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? themeProvider.fontSize + 2 : themeProvider.fontSize,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: themeProvider.textColor,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: isTotal ? themeProvider.fontSize + 2 : themeProvider.fontSize,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isDiscount
                  ? Colors.green
                  : (isTotal ? themeProvider.themeColor : themeProvider.textColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: themeProvider.fontSize,
              color: themeProvider.textColor,
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: paymentMethods.map((method) {
              final isSelected = selectedPaymentMethod == method;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selectedPaymentMethod = method),
                  child: Container(
                    margin: EdgeInsets.only(right: method != paymentMethods.last ? 8 : 0),
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? themeProvider.themeColor.withOpacity(0.1)
                          : themeProvider.surfaceColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? themeProvider.themeColor : themeProvider.borderColor,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          _getPaymentIcon(method),
                          color: isSelected
                              ? themeProvider.themeColor
                              : themeProvider.textColor.withOpacity(0.6),
                        ),
                        SizedBox(height: 4),
                        Text(
                          method,
                          style: TextStyle(
                            fontSize: themeProvider.fontSize - 2,
                            color: isSelected
                                ? themeProvider.themeColor
                                : themeProvider.textColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _saveDraft,
              icon: Icon(Icons.save_outlined, size: 16),
              label: Text(
                'Save as Draft',
                style: TextStyle(fontSize: themeProvider.fontSize),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: themeProvider.themeColor),
                foregroundColor: themeProvider.themeColor,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _generateBill,
              icon: Icon(Icons.print, size: 16),
              label: Text(
                'Generate Bill',
                style: TextStyle(fontSize: themeProvider.fontSize),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.themeColor,
                foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getPaymentIcon(String method) {
    switch (method) {
      case 'Cash':
        return Icons.attach_money;
      case 'Card':
        return Icons.credit_card;
      case 'UPI':
        return Icons.account_balance_wallet;
      default:
        return Icons.payment;
    }
  }

  void _addToBill(Product product) {
    if (product.stockQuantity == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${product.productName} is out of stock')),
      );
      return;
    }

    setState(() {
      final existingIndex = billItems.indexWhere((item) => item.product.id == product.id);
      if (existingIndex != -1) {
        if (billItems[existingIndex].quantity < product.stockQuantity) {
          billItems[existingIndex].quantity++;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Cannot add more of ${product.productName} - insufficient stock')),
          );
        }
      } else {
        billItems.add(BillItem(product: product));
      }
    });
  }

  void _removeFromBill(int index) {
    setState(() {
      billItems.removeAt(index);
    });
  }

  void _incrementQuantity(int index) {
    setState(() {
      if (billItems[index].quantity < billItems[index].product.stockQuantity) {
        billItems[index].quantity++;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Cannot add more of ${billItems[index].product.productName} - insufficient stock')),
        );
      }
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      if (billItems[index].quantity > 1) {
        billItems[index].quantity--;
      }
    });
  }

  void _saveDraft() async {
    if (billItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add items to the bill')),
      );
      return;
    }

    try {
      final bill = Bill(
        billNumber: billNumber,
        customerName: customerName.isEmpty ? 'Guest' : customerName,
        contactNumber: contactNumber.isEmpty ? 'N/A' : contactNumber,
        email: email.isEmpty ? null : email,
        paymentMethod: selectedPaymentMethod,
        subtotal: subtotal,
        tax: tax,
        discount: discount,
        total: total,
        createdAt: DateTime.now(),
        items: billItems,
      );

      await _billService.saveBill(bill);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bill saved as draft')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving bill: $e')),
      );
    }
  }

  void _generateBill() async {
    if (billItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add items to the bill')),
      );
      return;
    }

    try {
      // Save bill to database
      final bill = Bill(
        billNumber: billNumber,
        customerName: customerName.isEmpty ? 'Guest' : customerName,
        contactNumber: contactNumber.isEmpty ? 'N/A' : contactNumber,
        email: email.isEmpty ? null : email,
        paymentMethod: selectedPaymentMethod,
        subtotal: subtotal,
        tax: tax,
        discount: discount,
        total: total,
        createdAt: DateTime.now(),
        items: billItems,
      );

      await _billService.saveBill(bill);

      // Update stock quantities
      for (var item in billItems) {
        await _productService.updateStock(
          item.product.id!,
          item.product.stockQuantity - item.quantity,
        );
      }

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Bill Generated'),
          content: const Text('Bill has been generated successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  billItems.clear();
                  customerName = '';
                  contactNumber = '';
                  email = '';
                  _customerNameController.clear();
                  _contactNumberController.clear();
                  _emailController.clear();
                  _searchController.clear();
                  billNumber = 'BILL-2024-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
                  _loadProducts();
                });
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error generating bill: $e')),
      );
    }
  }
}