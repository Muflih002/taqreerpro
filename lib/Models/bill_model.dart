import 'package:taqreerpro/Models/productModel.dart';

class BillItem {
  final Product product;
  int quantity;

  BillItem({required this.product, this.quantity = 1});

  double get total => (product.salePrice ?? product.regularPrice) * quantity;

  Map<String, dynamic> toMap() {
    return {
      'product_id': product.id,
      'quantity': quantity,
      'price': product.salePrice ?? product.regularPrice,
    };
  }

  factory BillItem.fromMap(Map<String, dynamic> map, Product product) {
    return BillItem(
      product: product,
      quantity: map['quantity'] ?? 1,
    );
  }
}

class Bill {
  final int? id;
  final String billNumber;
  final String customerName;
  final String contactNumber;
  final String? email;
  final String paymentMethod;
  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final DateTime createdAt;
  final List<BillItem> items;

  Bill({
    this.id,
    required this.billNumber,
    required this.customerName,
    required this.contactNumber,
    this.email,
    required this.paymentMethod,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.createdAt,
    required this.items,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bill_number': billNumber,
      'customer_name': customerName,
      'contact_number': contactNumber,
      'email': email,
      'payment_method': paymentMethod,
      'subtotal': subtotal,
      'tax': tax,
      'discount': discount,
      'total': total,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Bill.fromMap(Map<String, dynamic> map, List<BillItem> items) {
    return Bill(
      id: map['id'],
      billNumber: map['bill_number'],
      customerName: map['customer_name'],
      contactNumber: map['contact_number'],
      email: map['email'],
      paymentMethod: map['payment_method'],
      subtotal: map['subtotal'],
      tax: map['tax'],
      discount: map['discount'],
      total: map['total'],
      createdAt: DateTime.parse(map['created_at']),
      items: items,
    );
  }
}