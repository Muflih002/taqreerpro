// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tawqeerpro/Controllers/dashboardScreenController.dart';
// import 'package:tawqeerpro/Controllers/themeProvider.dart';
// import 'package:tawqeerpro/main.dart';

// class AddProductScreen extends StatefulWidget {
//   @override
//   _AddProductScreenState createState() => _AddProductScreenState();
// }

// class _AddProductScreenState extends State<AddProductScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _productNameController = TextEditingController();
//   final _skuCodeController = TextEditingController();
//   final _regularPriceController = TextEditingController();
//   final _salePriceController = TextEditingController();
//   final _taxRateController = TextEditingController();
//   final _stockQuantityController = TextEditingController();
//   final _lowStockAlertController = TextEditingController();
//   final _descriptionController = TextEditingController();

//   String _selectedCategory = 'Select category';
//   String _selectedStockStatus = 'Instock';
//   bool _hasImages = false;

//   final List<String> _categories = [
//     'Select category',
//     'Electronics',
//     'Clothing',
//     'Books',
//     'Home & Garden',
//     'Sports',
//     'Beauty',
//     'Toys',
//   ];

//   final List<String> _stockStatuses = [
//     'Instock',
//     'Out of stock',
//     'On backorder',
//   ];

//   @override
//   void dispose() {
//     _productNameController.dispose();
//     _skuCodeController.dispose();
//     _regularPriceController.dispose();
//     _salePriceController.dispose();
//     _taxRateController.dispose();
//     _stockQuantityController.dispose();
//     _lowStockAlertController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer2<ThemeProvider,Dashboardscreencontroller>(
//       builder: (context, themeProvider,provider, child) {
//         return Scaffold(
//           backgroundColor: themeProvider.backgroundColor,
//           body: Column(
//             children: [
//               Container(
//                 height: 70,margin: EdgeInsets.only(top:24,left: 24,right: 24),
//                 padding: EdgeInsets.symmetric(horizontal: 24),
//                 decoration: BoxDecoration(boxShadow: [
//                   BoxShadow(
//                     color: themeProvider.isDarkMode
//                         ? Colors.black.withOpacity(0.3)
//                         : Colors.grey.withOpacity(0.1),
//                     blurRadius: 10,
//                     offset: Offset(0, 0),
//                   ),
//                 ],
//                   color: themeProvider.cardColor,borderRadius: BorderRadius.circular(10),
//                   border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
//                 ),
//                 child: Row(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(30),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.2),
//                             blurRadius: 4,
//                             offset: Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       margin: EdgeInsets.only(right: 16),
//                       child: IconButton(
//                         icon: Icon(Icons.arrow_back, color: Colors.black),
//                         onPressed: () {
//                           provider.navigateToPrviousScreen();
//                         },
//                         tooltip: 'Back',
//                       ),
//                     ),
//                     Text( 
//                       'Add Products',
//                       style: TextStyle(
//                         color: themeProvider.textColor,
//                         fontSize: themeProvider.fontSize + 8, // XLarge equivalent
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(24.0),
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildBasicInformationSection(themeProvider),
//                         const SizedBox(height: 32),
//                         _buildPricingSection(themeProvider),
//                         const SizedBox(height: 32),
//                         _buildInventorySection(themeProvider),
//                         const SizedBox(height: 32),
//                         _buildProductImagesSection(themeProvider),
//                         const SizedBox(height: 32),
//                         _buildProductDescriptionSection(themeProvider),
//                         const SizedBox(height: 40),
//                         _buildActionButtons(themeProvider),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildBasicInformationSection(ThemeProvider themeProvider) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: themeProvider.cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: themeProvider.isDarkMode 
//                 ? Colors.black.withOpacity(0.3) 
//                 : Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Basic Information',
//             style: TextStyle(
//               fontSize: themeProvider.fontSize + 4, // Large equivalent
//               fontWeight: FontWeight.w600,
//               color: themeProvider.textColor,
//             ),
//           ),
//           const SizedBox(height: 24),
//           _buildTextFieldWithLabel(
//             'Product Name',
//             'Enter Product Name',
//             _productNameController,
//             themeProvider,
//             isRequired: true,
//           ),
//           const SizedBox(height: 20),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'SKU Code',
//                   'Enter SKU Code',
//                   _skuCodeController,
//                   themeProvider,
//                   isRequired: true,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: _buildDropdownWithLabel(
//                   'Category',
//                   _selectedCategory,
//                   _categories,
//                   (value) => setState(() => _selectedCategory = value!),
//                   themeProvider,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPricingSection(ThemeProvider themeProvider) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: themeProvider.cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: themeProvider.isDarkMode 
//                 ? Colors.black.withOpacity(0.3) 
//                 : Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Pricing',
//             style: TextStyle(
//               fontSize: themeProvider.fontSize + 4, // Large equivalent
//               fontWeight: FontWeight.w600,
//               color: themeProvider.textColor,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'Regular Price',
//                   '\$ 0.00',
//                   _regularPriceController,
//                   themeProvider,
//                   isRequired: true,
//                   keyboardType: TextInputType.number,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'Sale Price',
//                   '\$ 0.00',
//                   _salePriceController,
//                   themeProvider,
//                   keyboardType: TextInputType.number,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'Tax Rate',
//                   '0',
//                   _taxRateController,
//                   themeProvider,
//                   keyboardType: TextInputType.number,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInventorySection(ThemeProvider themeProvider) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: themeProvider.cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: themeProvider.isDarkMode 
//                 ? Colors.black.withOpacity(0.3) 
//                 : Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Inventory',
//             style: TextStyle(
//               fontSize: themeProvider.fontSize + 4, // Large equivalent
//               fontWeight: FontWeight.w600,
//               color: themeProvider.textColor,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'Stock Quantity',
//                   '0',
//                   _stockQuantityController,
//                   themeProvider,
//                   keyboardType: TextInputType.number,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: _buildTextFieldWithLabel(
//                   'Low Stock Alert',
//                   '0',
//                   _lowStockAlertController,
//                   themeProvider,
//                   keyboardType: TextInputType.number,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: _buildDropdownWithLabel(
//                   'Stock Status',
//                   _selectedStockStatus,
//                   _stockStatuses,
//                   (value) => setState(() => _selectedStockStatus = value!),
//                   themeProvider,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProductImagesSection(ThemeProvider themeProvider) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: themeProvider.cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: themeProvider.isDarkMode 
//                 ? Colors.black.withOpacity(0.3) 
//                 : Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Product Images',
//             style: TextStyle(
//               fontSize: themeProvider.fontSize + 4, // Large equivalent
//               fontWeight: FontWeight.w600,
//               color: themeProvider.textColor,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Container(
//             height: 200,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: themeProvider.borderColor,
//                 style: BorderStyle.solid,
//                 width: 2,
//               ),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   width: 64,
//                   height: 64,
//                   decoration: BoxDecoration(
//                     color: themeProvider.surfaceColor,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.image_outlined,
//                     size: themeProvider.fontSize + 4, // Large equivalent
//                     color: themeProvider.isDarkMode ? Colors.grey[600] : Colors.grey[400],
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   'Drag and drop your images here, or click to select files',
//                   style: TextStyle(
//                     fontSize: themeProvider.fontSize,
//                     color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[600],
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 16),
//                 ElevatedButton(
//                   onPressed: () {
//                     setState(() {
//                       _hasImages = true;
//                     });
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: themeProvider.themeColor,
//                     foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
//                     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Text(
//                     'Or Upload Images',
//                     style: TextStyle(
//                       fontSize: themeProvider.fontSize, 
//                       fontWeight: FontWeight.w500
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProductDescriptionSection(ThemeProvider themeProvider) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: themeProvider.cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: themeProvider.isDarkMode 
//                 ? Colors.black.withOpacity(0.3) 
//                 : Colors.grey.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Product Description',
//             style: TextStyle(
//               fontSize: themeProvider.fontSize + 4, // Large equivalent
//               fontWeight: FontWeight.w600,
//               color: themeProvider.textColor,
//             ),
//           ),
//           const SizedBox(height: 24),
//           TextFormField(
//             controller: _descriptionController,
//             maxLines: 5,
//             decoration: InputDecoration(
//               hintText: 'Enter product description...',
//               hintStyle: TextStyle(
//                 color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500], 
//                 fontSize: themeProvider.fontSize
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: themeProvider.borderColor),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: themeProvider.borderColor),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide(color: themeProvider.themeColor),
//               ),
//               contentPadding: const EdgeInsets.all(16),
//               filled: true,
//               fillColor: themeProvider.surfaceColor,
//             ),
//             style: TextStyle(
//               fontSize: themeProvider.fontSize,
//               color: themeProvider.textColor,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTextFieldWithLabel(
//     String label,
//     String hint,
//     TextEditingController controller,
//     ThemeProvider themeProvider, {
//     bool isRequired = false,
//     TextInputType keyboardType = TextInputType.text,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         RichText(
//           text: TextSpan(
//             text: label,
//             style: TextStyle(
//               fontSize: themeProvider.fontSize,
//               fontWeight: FontWeight.w500,
//               color: themeProvider.textColor,
//             ),
//             children: [
//               if (isRequired)
//                 TextSpan(
//                   text: ' *',
//                   style: TextStyle(color: kErrorColor),
//                 ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(
//               color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500], 
//               fontSize: themeProvider.fontSize
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.borderColor),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.themeColor),
//             ),
//             contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             filled: true,
//             fillColor: themeProvider.surfaceColor,
//           ),
//           style: TextStyle(
//             fontSize: themeProvider.fontSize,
//             color: themeProvider.textColor,
//           ),
//           validator: isRequired
//               ? (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'This field is required';
//                   }
//                   return null;
//                 }
//               : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildDropdownWithLabel(
//     String label,
//     String selectedValue,
//     List<String> options,
//     Function(String?) onChanged,
//     ThemeProvider themeProvider,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: themeProvider.fontSize,
//             fontWeight: FontWeight.w500,
//             color: themeProvider.textColor,
//           ),
//         ),
//         const SizedBox(height: 8),
//         DropdownButtonFormField<String>(
//           value: selectedValue,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.borderColor),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.borderColor),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: themeProvider.themeColor),
//             ),
//             contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             filled: true,
//             fillColor: themeProvider.surfaceColor,
//           ),
//           dropdownColor: themeProvider.cardColor,
//           items: options.map((String option) {
//             return DropdownMenuItem<String>(
//               value: option,
//               child: Text(
//                 option,
//                 style: TextStyle(
//                   fontSize: themeProvider.fontSize,
//                   color: option == 'Select category' 
//                       ? (themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500])
//                       : themeProvider.textColor,
//                 ),
//               ),
//             );
//           }).toList(),
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }

//   Widget _buildActionButtons(ThemeProvider themeProvider) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: [
//         TextButton(
//           onPressed: () => Navigator.of(context).pop(),
//           style: TextButton.styleFrom(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//               side: BorderSide(color: themeProvider.borderColor),
//             ),
//           ),
//           child: Text(
//             'Cancel',
//             style: TextStyle(
//               color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[700],
//               fontWeight: FontWeight.w500,
//               fontSize: themeProvider.fontSize,
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         ElevatedButton(
//           onPressed: () {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   'Product saved as draft',
//                   style: TextStyle(fontSize: themeProvider.fontSize),
//                 ),
//                 backgroundColor: themeProvider.cardColor,
//               ),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: themeProvider.surfaceColor,
//             foregroundColor: themeProvider.textColor,
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           child: Text(
//             'Save as Draft',
//             style: TextStyle(
//               fontWeight: FontWeight.w500,
//               fontSize: themeProvider.fontSize,
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         ElevatedButton(
//           onPressed: () async {
//             // Show confirmation dialog before publishing
//             bool? confirm = await showDialog<bool>(
//               context: context,
//               builder: (context) => AlertDialog(
//           title: Text('Confirm Publish', style: TextStyle(fontSize: themeProvider.fontSize + 2)),
//           content: Text('Are you sure you want to publish this product?', style: TextStyle(fontSize: themeProvider.fontSize)),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(false),
//               child: Text('Cancel', style: TextStyle(fontSize: themeProvider.fontSize)),
//             ),
//             ElevatedButton(
//               onPressed: () => Navigator.of(context).pop(true),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: themeProvider.themeColor,
//                 foregroundColor: Colors.white,
//               ),
//               child: Text('Publish', style: TextStyle(fontSize: themeProvider.fontSize)),
//             ),
//           ],
//               ),
//             );
//             if (confirm == true && _formKey.currentState!.validate()) {
//               // Show success dialog
//               showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Row(
//               children: [
//                 Icon(Icons.check_circle, color: themeProvider.themeColor),
//                 SizedBox(width: 8),
//                 Text('Success', style: TextStyle(fontSize: themeProvider.fontSize + 2)),
//               ],
//             ),
//             content: Text('Product published successfully!', style: TextStyle(fontSize: themeProvider.fontSize)),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(),
//                 child: Text('OK', style: TextStyle(fontSize: themeProvider.fontSize)),
//               ),
//             ],
//           ),
//               );
//             }
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: themeProvider.themeColor,
//             foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           child: Text(
//             'Publish Product',
//             style: TextStyle(
//               fontWeight: FontWeight.w500,
//               fontSize: themeProvider.fontSize,
//             ),
//           ),
//         ),
//             ]
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taqreerpro/Controllers/dashboardScreenController.dart';
import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/Models/productModel.dart';
import 'package:taqreerpro/main.dart';
// Import your database files
import 'package:taqreerpro/database/database_helper.dart';

class AddProductScreen extends StatefulWidget {
  final Product? existingProduct; // For editing existing products

  const AddProductScreen({super.key, this.existingProduct});

  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _productNameController = TextEditingController();
  final _skuCodeController = TextEditingController();
  final _regularPriceController = TextEditingController();
  final _salePriceController = TextEditingController();
  final _taxRateController = TextEditingController();
  final _stockQuantityController = TextEditingController();
  final _lowStockAlertController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCategory = 'Select category';
  String _selectedStockStatus = 'Instock';
  bool _hasImages = false;
  bool _isLoading = false;
  
  late final DatabaseHelper _databaseHelper;
  final List<String> _imagePaths = [];

  final List<String> _categories = [
    'Select category',
    'Electronics',
    'Clothing',
    'Books',
    'Home & Garden',
    'Sports',
    'Beauty',
    'Toys',
  ];

  final List<String> _stockStatuses = [
    'Instock',
    'Out of stock',
    'On backorder',
  ];

  @override
  void initState() {
    super.initState();
    _databaseHelper = DatabaseHelper();
    _initializeForm();
  }

  void _initializeForm() {
    if (widget.existingProduct != null) {
      final product = widget.existingProduct!;
      _productNameController.text = product.productName;
      _skuCodeController.text = product.skuCode;
      _regularPriceController.text = product.regularPrice.toString();
      _salePriceController.text = product.salePrice?.toString() ?? '';
      _taxRateController.text = product.taxRate?.toString() ?? '';
      _stockQuantityController.text = product.stockQuantity.toString();
      _lowStockAlertController.text = product.lowStockAlert.toString();
      _descriptionController.text = product.description ?? '';
      _selectedCategory = product.category;
      _selectedStockStatus = product.stockStatus;
      
      // Parse image paths if they exist
      if (product.imagePaths != null && product.imagePaths!.isNotEmpty) {
        _hasImages = true;
        // You can parse JSON string here to get individual image paths
      }
    }
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _skuCodeController.dispose();
    _regularPriceController.dispose();
    _salePriceController.dispose();
    _taxRateController.dispose();
    _stockQuantityController.dispose();
    _lowStockAlertController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<bool> _validateSku() async {
    final sku = _skuCodeController.text.trim();
    if (sku.isEmpty) return true; // Will be caught by form validation
    
    try {
      final exists = await _databaseHelper.skuExists(sku, widget.existingProduct?.id);
      return !exists;
    } catch (e) {
      return true; // Allow if check fails
    }
  }

  Future<void> _saveProduct({bool isDraft = false}) async {
    if (!_formKey.currentState!.validate()) return;
    
    // Validate SKU uniqueness
    if (!await _validateSku()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('SKU code already exists. Please use a different one.'),
          backgroundColor: kErrorColor,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final now = DateTime.now();
      
      // Create product object
      final product = Product(
        id: widget.existingProduct?.id,
        productName: _productNameController.text.trim(),
        skuCode: _skuCodeController.text.trim(),
        category: _selectedCategory == 'Select category' ? 'Uncategorized' : _selectedCategory,
        regularPrice: double.parse(_regularPriceController.text.isNotEmpty ? _regularPriceController.text : '0'),
        salePrice: _salePriceController.text.isNotEmpty ? double.parse(_salePriceController.text) : null,
        taxRate: _taxRateController.text.isNotEmpty ? double.parse(_taxRateController.text) : null,
        stockQuantity: int.parse(_stockQuantityController.text.isNotEmpty ? _stockQuantityController.text : '0'),
        lowStockAlert: int.parse(_lowStockAlertController.text.isNotEmpty ? _lowStockAlertController.text : '0'),
        stockStatus: _selectedStockStatus,
        description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
        imagePaths: _imagePaths.isNotEmpty ? _imagePaths.join(',') : null, // Simple comma-separated for now
        isDraft: isDraft,
        createdAt: widget.existingProduct?.createdAt ?? now,
        updatedAt: now,
      );

      int result;
      if (widget.existingProduct != null) {
        result = await _databaseHelper.updateProduct(product);
      } else {
        result = await _databaseHelper.insertProduct(product);
      }

      if (result > 0) {
        final message = isDraft 
            ? 'Product saved as draft successfully!'
            : 'Product published successfully!';
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate back or clear form based on your app flow
        if (mounted) {
          Navigator.of(context).pop(true); // Return true to indicate success
        }
      } else {
        throw Exception('Failed to save product');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving product: $e'),
          backgroundColor: kErrorColor,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, Dashboardscreencontroller>(
      builder: (context, themeProvider, provider, child) {
        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: Column(
            children: [
              Container(
                height: 70,
                margin: EdgeInsets.only(top: 24, left: 24, right: 24),
                padding: EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: themeProvider.isDarkMode
                          ? Colors.black.withOpacity(0.3)
                          : Colors.grey.withOpacity(0.1),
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
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      margin: EdgeInsets.only(right: 16),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () {
                          provider.navigateToPrviousScreen();
                        },
                        tooltip: 'Back',
                      ),
                    ),
                    Text(
                      widget.existingProduct != null ? 'Edit Product' : 'Add Products',
                      style: TextStyle(
                        color: themeProvider.textColor,
                        fontSize: themeProvider.fontSize + 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBasicInformationSection(themeProvider),
                        const SizedBox(height: 32),
                        _buildPricingSection(themeProvider),
                        const SizedBox(height: 32),
                        _buildInventorySection(themeProvider),
                        const SizedBox(height: 32),
                        _buildProductImagesSection(themeProvider),
                        const SizedBox(height: 32),
                        _buildProductDescriptionSection(themeProvider),
                        const SizedBox(height: 40),
                        _buildActionButtons(themeProvider),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ... (Keep all your existing UI building methods exactly the same) ...
  
  Widget _buildBasicInformationSection(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Basic Information',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 24),
          _buildTextFieldWithLabel(
            'Product Name',
            'Enter Product Name',
            _productNameController,
            themeProvider,
            isRequired: true,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildTextFieldWithLabel(
                  'SKU Code',
                  'Enter SKU Code',
                  _skuCodeController,
                  themeProvider,
                  isRequired: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDropdownWithLabel(
                  'Category',
                  _selectedCategory,
                  _categories,
                  (value) => setState(() => _selectedCategory = value!),
                  themeProvider,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPricingSection(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pricing',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildTextFieldWithLabel(
                  'Regular Price',
                  '\$ 0.00',
                  _regularPriceController,
                  themeProvider,
                  isRequired: true,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextFieldWithLabel(
                  'Sale Price',
                  '\$ 0.00',
                  _salePriceController,
                  themeProvider,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextFieldWithLabel(
                  'Tax Rate',
                  '0',
                  _taxRateController,
                  themeProvider,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInventorySection(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Inventory',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildTextFieldWithLabel(
                  'Stock Quantity',
                  '0',
                  _stockQuantityController,
                  themeProvider,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextFieldWithLabel(
                  'Low Stock Alert',
                  '0',
                  _lowStockAlertController,
                  themeProvider,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDropdownWithLabel(
                  'Stock Status',
                  _selectedStockStatus,
                  _stockStatuses,
                  (value) => setState(() => _selectedStockStatus = value!),
                  themeProvider,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductImagesSection(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product Images',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: themeProvider.borderColor,
                style: BorderStyle.solid,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: themeProvider.surfaceColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.image_outlined,
                    size: themeProvider.fontSize + 4,
                    color: themeProvider.isDarkMode ? Colors.grey[600] : Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Drag and drop your images here, or click to select files',
                  style: TextStyle(
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _hasImages = true;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeProvider.themeColor,
                    foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Or Upload Images',
                    style: TextStyle(
                      fontSize: themeProvider.fontSize, 
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductDescriptionSection(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product Description',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.w600,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _descriptionController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Enter product description...',
              hintStyle: TextStyle(
                color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500], 
                fontSize: themeProvider.fontSize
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
              contentPadding: const EdgeInsets.all(16),
              filled: true,
              fillColor: themeProvider.surfaceColor,
            ),
            style: TextStyle(
              fontSize: themeProvider.fontSize,
              color: themeProvider.textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldWithLabel(
    String label,
    String hint,
    TextEditingController controller,
    ThemeProvider themeProvider, {
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontSize: themeProvider.fontSize,
              fontWeight: FontWeight.w500,
              color: themeProvider.textColor,
            ),
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: kErrorColor),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500], 
              fontSize: themeProvider.fontSize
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            filled: true,
            fillColor: themeProvider.surfaceColor,
          ),
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            color: themeProvider.textColor,
          ),
          validator: isRequired
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  if (keyboardType == TextInputType.number) {
                    final numValue = double.tryParse(value);
                    if (numValue == null) {
                      return 'Please enter a valid number';
                    }
                    if (label.contains('Price') && numValue < 0) {
                      return 'Price cannot be negative';
                    }
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }

  Widget _buildDropdownWithLabel(
    String label,
    String selectedValue,
    List<String> options,
    Function(String?) onChanged,
    ThemeProvider themeProvider,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: InputDecoration(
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            filled: true,
            fillColor: themeProvider.surfaceColor,
          ),
          dropdownColor: themeProvider.cardColor,
          items: options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(
                option,
                style: TextStyle(
                  fontSize: themeProvider.fontSize,
                  color: option == 'Select category' 
                      ? (themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[500])
                      : themeProvider.textColor,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          validator: (value) {
            if (label == 'Category' && (value == null || value == 'Select category')) {
              return null; // Category is optional, will default to 'Uncategorized'
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: themeProvider.borderColor),
            ),
          ),
          child: Text(
            'Cancel',
            style: TextStyle(
              color: themeProvider.isDarkMode ? Colors.grey[400] : Colors.grey[700],
              fontWeight: FontWeight.w500,
              fontSize: themeProvider.fontSize,
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: _isLoading ? null : () => _saveProduct(isDraft: true),
          style: ElevatedButton.styleFrom(
            backgroundColor: themeProvider.surfaceColor,
            foregroundColor: themeProvider.textColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: _isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(themeProvider.textColor),
                  ),
                )
              : Text(
                  'Save as Draft',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: themeProvider.fontSize,
                  ),
                ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: _isLoading ? null : () async {
            // Show confirmation dialog before publishing
            bool? confirm = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                backgroundColor: themeProvider.cardColor,
                title: Text(
                  'Confirm Publish', 
                  style: TextStyle(
                    fontSize: themeProvider.fontSize + 2,
                    color: themeProvider.textColor,
                  ),
                ),
                content: Text(
                  'Are you sure you want to publish this product?', 
                  style: TextStyle(
                    fontSize: themeProvider.fontSize,
                    color: themeProvider.textColor,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(
                      'Cancel', 
                      style: TextStyle(fontSize: themeProvider.fontSize),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeProvider.themeColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      'Publish', 
                      style: TextStyle(fontSize: themeProvider.fontSize),
                    ),
                  ),
                ],
              ),
            );
            
            if (confirm == true) {
              await _saveProduct(isDraft: false);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: themeProvider.themeColor,
            foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: _isLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(
                  widget.existingProduct != null ? 'Update Product' : 'Publish Product',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: themeProvider.fontSize,
                  ),
                ),
        ),
      ],
    );
  }
}