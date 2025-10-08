

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/Models/productModel.dart';
import 'package:taqreerpro/View/ProductScreen/addProductScreen.dart';
import 'package:taqreerpro/services/product_service.dart';


class ProductsListScreen extends StatefulWidget {
  const ProductsListScreen({super.key});

  @override
  _ProductsListScreenState createState() => _ProductsListScreenState();
}

class _ProductsListScreenState extends State<ProductsListScreen> {
  final ProductService _productService = ProductService();
  List<Product> _products = [];
  Map<String, int> _stats = {};
  bool _isLoading = true;
  String _selectedFilter = 'All';
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _filters = ['All', 'Published', 'Draft', 'Low Stock'];
  final List<String> _categories = [
    'All', 'Electronics', 'Clothing', 'Books', 
    'Home & Garden', 'Sports', 'Beauty', 'Toys'
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Load products based on current filter
      List<Product> products;
      switch (_selectedFilter) {
        case 'Published':
          products = await _productService.getProducts(isDraft: false);
          break;
        case 'Draft':
          products = await _productService.getProducts(isDraft: true);
          break;
        case 'Low Stock':
          products = await _productService.getLowStockProducts();
          break;
        default:
          products = await _productService.getProducts(
            category: _selectedCategory,
            searchQuery: _searchController.text.isNotEmpty ? _searchController.text : null,
          );
      }

      // Load statistics
      final stats = await _productService.getProductStats();

      setState(() {
        _products = products;
        _stats = stats;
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

  Future<void> _deleteProduct(Product product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Product'),
        content: Text('Are you sure you want to delete "${product.productName}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await _productService.deleteProduct(product.id!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Product deleted successfully')),
        );
        _loadData();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting product: $e')),
        );
      }
    }
  }

  Future<void> _toggleProductStatus(Product product) async {
    try {
      await _productService.toggleProductStatus(product);
      final action = product.isDraft ? 'published' : 'moved to draft';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Product $action successfully')),
      );
      _loadData();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating product: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: Column(
            children: [
              _buildHeader(themeProvider),
              _buildStatsCards(themeProvider),
              _buildFiltersAndSearch(themeProvider),
              Expanded(
                child: _isLoading
                    ? Center(child: CircularProgressIndicator())
                    : _products.isEmpty
                        ? _buildEmptyState(themeProvider)
                        : _buildProductsList(themeProvider),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddProductScreen(),
                ),
              );
              if (result == true) {
                _loadData();
              }
            },
            backgroundColor: themeProvider.themeColor,
            child: Icon(Icons.add, color: Colors.white),
          ),
        );
      },
    );
  }

  Widget _buildHeader(ThemeProvider themeProvider) {
    return Container(
      margin: EdgeInsets.all(24),
      padding: EdgeInsets.symmetric(horizontal: 24,vertical: 15),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon(
          //   Icons.inventory_2,
          //   color: themeProvider.themeColor,
          //   size: 32,
          // ),
          // SizedBox(width: 16),
          Text(
            'Products Management',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 8,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          Spacer(),
          IconButton(
            onPressed: _loadData,
            icon: Icon(Icons.refresh, color: themeProvider.textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(ThemeProvider themeProvider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Total Products',
              _stats['total']?.toString() ?? '0',
              Icons.inventory,
              themeProvider.themeColor,
              themeProvider,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              'Published',
              _stats['published']?.toString() ?? '0',
              Icons.check_circle,
              Colors.green,
              themeProvider,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              'Drafts',
              _stats['draft']?.toString() ?? '0',
              Icons.edit,
              Colors.orange,
              themeProvider,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              'Low Stock',
              _stats['lowStock']?.toString() ?? '0',
              Icons.warning,
              Colors.red,
              themeProvider,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    ThemeProvider themeProvider,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: themeProvider.fontSize - 2,
                    color: themeProvider.textColor.withOpacity(0.7),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: themeProvider.fontSize + 8,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersAndSearch(ThemeProvider themeProvider) {
    return Container(
      margin: EdgeInsets.all(24),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onChanged: (value) {
                    // Debounce search
                    Future.delayed(Duration(milliseconds: 500), () {
                      if (_searchController.text == value) {
                        _loadData();
                      }
                    });
                  },
                ),
              ),
              SizedBox(width: 16),
              DropdownButton<String>(
                value: _selectedFilter,
                items: _filters.map((filter) {
                  return DropdownMenuItem(
                    value: filter,
                    child: Text(filter),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedFilter = value!;
                  });
                  _loadData();
                },
              ),
              SizedBox(width: 16),
              DropdownButton<String>(
                value: _selectedCategory,
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                  _loadData();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeProvider themeProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2,
            size: 64,
            color: themeProvider.textColor.withOpacity(0.3),
          ),
          SizedBox(height: 16),
          Text(
            'No products found',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              color: themeProvider.textColor.withOpacity(0.7),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Add your first product to get started',
            style: TextStyle(
              color: themeProvider.textColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList(ThemeProvider themeProvider) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        int crossAxisCount;
        double childAspectRatio;

        if (width >= 1200) {
          crossAxisCount = 4;
          
        } else if (width >= 900) {
          crossAxisCount = 3;
         
        } else if (width >= 600) {
          crossAxisCount = 2;
  
        } else {
          crossAxisCount = 1;
          
        }

        return GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 205,
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            final product = _products[index];
            return _buildProductCard(product, themeProvider);
          },
        );
      },
    );
  }

  Widget _buildProductCard(Product product, ThemeProvider themeProvider) {
    final isLowStock = product.stockQuantity <= product.lowStockAlert;
    
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: isLowStock 
            ? Border.all(color: Colors.red.withOpacity(0.3), width: 1)
            : null,
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image Placeholder
              // Container(
              //   width: 80,
              //   height: 80,
              //   decoration: BoxDecoration(
              //     color: themeProvider.surfaceColor,
              //     borderRadius: BorderRadius.circular(8),
              //     border: Border.all(color: themeProvider.borderColor),
              //   ),
              //   child: product.imagePaths != null && product.imagePaths!.isNotEmpty
              //       ? ClipRRect(
              //           borderRadius: BorderRadius.circular(8),
              //           child: Icon(
              //             Icons.image,
              //             size: 32,
              //             color: themeProvider.textColor.withOpacity(0.5),
              //           ),
              //         )
              //       : Icon(
              //           Icons.image_not_supported,
              //           color: themeProvider.textColor.withOpacity(0.3),
              //         ),
              // ),
              // SizedBox(width: 16),
              
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.productName,
                            style: TextStyle(
                              fontSize: themeProvider.fontSize + 2,
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        // Status Badge
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: product.isDraft 
                                ? Colors.orange.withOpacity(0.1)
                                : Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            product.isDraft ? 'Draft' : 'Published',
                            style: TextStyle(
                              fontSize: themeProvider.fontSize - 2,
                              color: product.isDraft ? Colors.orange : Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      'SKU: ${product.skuCode}',
                      style: TextStyle(
                        fontSize: themeProvider.fontSize - 1,
                        color: themeProvider.textColor.withOpacity(0.6),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Category: ${product.category}',
                      style: TextStyle(
                        fontSize: themeProvider.fontSize - 1,
                        color: themeProvider.textColor.withOpacity(0.6),
                      ),
                    ),
                    SizedBox(height: 8),
                    
                    // Price and Stock Row
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: TextStyle(
                                fontSize: themeProvider.fontSize - 2,
                                color: themeProvider.textColor.withOpacity(0.6),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  product.regularPrice.toStringAsFixed(2),
                                  style: TextStyle(
                                    fontSize: themeProvider.fontSize,
                                    fontWeight: FontWeight.w600,
                                    color: themeProvider.textColor,
                                  ),
                                ),
                                if (product.salePrice != null)
                                  Padding(
                                    padding: EdgeInsets.only(left: 8),
                                    child: Text(
                                      product.salePrice!.toStringAsFixed(2),
                                      style: TextStyle(
                                        fontSize: themeProvider.fontSize - 1,
                                        color: Colors.red,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 32),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stock',
                              style: TextStyle(
                                fontSize: themeProvider.fontSize - 2,
                                color: themeProvider.textColor.withOpacity(0.6),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  '${product.stockQuantity}',
                                  style: TextStyle(
                                    fontSize: themeProvider.fontSize,
                                    fontWeight: FontWeight.w600,
                                    color: isLowStock ? Colors.red : themeProvider.textColor,
                                  ),
                                ),
                                if (isLowStock)
                                  Padding(
                                    padding: EdgeInsets.only(left: 4),
                                    child: Icon(
                                      Icons.warning,
                                      size: 16,
                                      color: Colors.red,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Status',
                              style: TextStyle(
                                fontSize: themeProvider.fontSize - 2,
                                color: themeProvider.textColor.withOpacity(0.6),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: _getStockStatusColor(product.stockStatus).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                product.stockStatus,
                                style: TextStyle(
                                  fontSize: themeProvider.fontSize - 2,
                                  color: _getStockStatusColor(product.stockStatus),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          // if (product.description != null && product.description!.isNotEmpty) ...[
          //   SizedBox(height: 12),
          //   Text(
          //     product.description!,
          //     maxLines: 2,
          //     overflow: TextOverflow.ellipsis,
          //     style: TextStyle(
          //       fontSize: themeProvider.fontSize - 1,
          //       color: themeProvider.textColor.withOpacity(0.7),
          //     ),
          //   ),
          // ],
          
         Spacer(),
          
          // Action Buttons
          Row(
            children: [
              Text(
                'Created: ${_formatDate(product.createdAt)}',
                style: TextStyle(
                  fontSize: themeProvider.fontSize - 2,
                  color: themeProvider.textColor.withOpacity(0.5),
                ),
              ),
              Spacer(),
              
              // Edit Button
              IconButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddProductScreen(
                        existingProduct: product,
                      ),
                    ),
                  );
                  if (result == true) {
                    _loadData();
                  }
                },
                icon: Icon(Icons.edit, size: 20),
                color: themeProvider.themeColor,
                tooltip: 'Edit Product',
              ),
              
              // Toggle Status Button
              IconButton(
                onPressed: () => _toggleProductStatus(product),
                icon: Icon(
                  product.isDraft ? Icons.publish : Icons.edit_note,
                  size: 20,
                ),
                color: product.isDraft ? Colors.green : Colors.orange,
                tooltip: product.isDraft ? 'Publish' : 'Move to Draft',
              ),
              
              // Delete Button
              IconButton(
                onPressed: () => _deleteProduct(product),
                icon: Icon(Icons.delete, size: 20),
                color: Colors.red,
                tooltip: 'Delete Product',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStockStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'instock':
        return Colors.green;
      case 'out of stock':
        return Colors.red;
      case 'on backorder':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}