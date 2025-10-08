// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tawqeerpro/Controllers/dashboardScreenController.dart';
// import 'package:tawqeerpro/Controllers/themeProvider.dart';
// import 'package:tawqeerpro/Models/productModel.dart';
// import 'package:tawqeerpro/main.dart';

// class EditProductScreen extends StatefulWidget {
//   final Product product;
//   EditProductScreen({required this.product});

//   @override
//   _EditProductScreenState createState() => _EditProductScreenState();
// }

// class _EditProductScreenState extends State<EditProductScreen> {
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _productNameController;
//   late TextEditingController _skuCodeController;
//   late TextEditingController _regularPriceController;
//   late TextEditingController _salePriceController;
//   late TextEditingController _taxRateController;
//   late TextEditingController _stockQuantityController;
//   late TextEditingController _lowStockAlertController;
//   late TextEditingController _descriptionController;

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
//   void initState() {
//     super.initState();
//     _productNameController = TextEditingController(text: widget.product.name);
//     _skuCodeController = TextEditingController(text: widget.product.sku);
//     _regularPriceController = TextEditingController(text: widget.product.price.toString());
//     _salePriceController = TextEditingController();
//     _taxRateController = TextEditingController();
//     _stockQuantityController = TextEditingController(text: widget.product.stock.toString());
//     _lowStockAlertController = TextEditingController();
//     _descriptionController = TextEditingController();
//     _selectedCategory = widget.product.category;
//   }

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
//     return Consumer2<ThemeProvider, Dashboardscreencontroller>(
//       builder: (context, themeProvider, provider, child) {
//         return Scaffold(
//           backgroundColor: themeProvider.backgroundColor,
//           body: Column(
//             children: [
//               Container(
//                 height: 70,
//                 margin: EdgeInsets.only(top: 24, left: 24, right: 24),
//                 padding: EdgeInsets.symmetric(horizontal: 24),
//                 decoration: BoxDecoration(
//                   boxShadow: [
//                     BoxShadow(
//                       color: themeProvider.isDarkMode
//                           ? Colors.black.withOpacity(0.3)
//                           : Colors.grey.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: Offset(0, 0),
//                     ),
//                   ],
//                   color: themeProvider.cardColor,
//                   borderRadius: BorderRadius.circular(10),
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
//                       'Edit Product',
//                       style: TextStyle(
//                         color: themeProvider.textColor,
//                         fontSize: themeProvider.fontSize + 8,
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
//               fontSize: themeProvider.fontSize + 4,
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
//               fontSize: themeProvider.fontSize + 4,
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
//               fontSize: themeProvider.fontSize + 4,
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
//               fontSize: themeProvider.fontSize + 4,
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
//                     size: themeProvider.fontSize + 4,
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
//                       fontWeight: FontWeight.w500,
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
//               fontSize: themeProvider.fontSize + 4,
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
//                 fontSize: themeProvider.fontSize,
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
//               fontSize: themeProvider.fontSize,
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
//                   'Product changes saved as draft',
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
//           onPressed: () {
//             if (_formKey.currentState!.validate()) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text(
//                     'Product updated successfully',
//                     style: TextStyle(fontSize: themeProvider.fontSize),
//                   ),
//                   backgroundColor: themeProvider.themeColor,
//                 ),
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
//             'Update Product',
//             style: TextStyle(
//               fontWeight: FontWeight.w500,
//               fontSize: themeProvider.fontSize,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

