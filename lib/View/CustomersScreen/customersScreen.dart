import 'package:taqreerpro/Controllers/themeProvider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Customer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final int orders;
  final double totalSpent;
  final String lastOrder;
  final String status;
  final String initials;

  Customer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.orders,
    required this.totalSpent,
    required this.lastOrder,
    required this.status,
    required this.initials,
  });
}



class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  _CustomersScreenState createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedStatus = 'All Status';
  int _currentPage = 1;
  final int _itemsPerPage = 5;

  final List<Customer> _customers = [
    Customer(
      id: 'CUS-2024-001',
      name: 'Sarah Wilson',
      email: 'sarah.wilson@email.com',
      phone: '+1 (555) 123-4567',
      orders: 12,
      totalSpent: 1249.99,
      lastOrder: 'Jan 20, 2024',
      status: 'Active',
      initials: 'SW',
    ),
    Customer(
      id: 'CUS-2024-002',
      name: 'Michael Brown',
      email: 'michael.b@email.com',
      phone: '+1 (555) 234-5678',
      orders: 8,
      totalSpent: 879.5,
      lastOrder: 'Jan 18, 2024',
      status: 'Active',
      initials: 'MB',
    ),
    Customer(
      id: 'CUS-2024-003',
      name: 'Emily Davis',
      email: 'emily.davis@email.com',
      phone: '+1 (555) 345-6789',
      orders: 5,
      totalSpent: 459.99,
      lastOrder: 'Jan 15, 2024',
      status: 'Inactive',
      initials: 'ED',
    ),
    Customer(
      id: 'CUS-2024-004',
      name: 'David Miller',
      email: 'david.m@email.com',
      phone: '+1 (555) 456-7890',
      orders: 15,
      totalSpent: 1589.99,
      lastOrder: 'Jan 22, 2024',
      status: 'Active',
      initials: 'DM',
    ),
    Customer(
      id: 'CUS-2024-005',
      name: 'Jennifer Taylor',
      email: 'jennifer.t@email.com',
      phone: '+1 (555) 567-8901',
      orders: 3,
      totalSpent: 299.99,
      lastOrder: 'Jan 10, 2024',
      status: 'Active',
      initials: 'JT',
    ),
  ];

  List<Customer> get filteredCustomers {
    return _customers.where((customer) {
      final matchesSearch = customer.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          customer.email.toLowerCase().contains(_searchController.text.toLowerCase());
      final matchesStatus = _selectedStatus == 'All Status' || customer.status == _selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  List<Customer> get paginatedCustomers {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;
    return filteredCustomers.sublist(
      startIndex,
      endIndex > filteredCustomers.length ? filteredCustomers.length : endIndex,
    );
  }

  int get totalPages => (filteredCustomers.length / _itemsPerPage).ceil();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [  
                  Container(
                height: 70,
                padding: EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(

                boxShadow: [
                  BoxShadow(
                    color: themeProvider.isDarkMode
                        ? Colors.black.withOpacity(0.3)
                        : Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],

                  color: themeProvider.cardColor,borderRadius: BorderRadius.circular(10),
                  border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
                ),
                child: Row(
                  children: [
                    Text(
                      'Customers',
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
                        style: TextStyle(color: themeProvider.textColor, fontSize: themeProvider.fontSize),
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.6)),
                          prefixIcon: Icon(
                            Icons.search, 
                            size: themeProvider.fontSize + 4,
                            color: themeProvider.textColor.withOpacity(0.6),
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
                    ), SizedBox(width: 16), ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add, size: themeProvider.fontSize + 2),
              label: Text(
                'Add Customer',
                style: TextStyle(fontSize: themeProvider.fontSize),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.themeColor,
                foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
         
                    SizedBox(width: 16),
                    Icon(
                      Icons.notifications_outlined, 
                      color: themeProvider.textColor.withOpacity(0.6),
                      size: themeProvider.fontSize + 4,
                    ),
                  ],
                ),
              ),
            
                 
                  const SizedBox(height: 20),
                  _buildMetricsCards(themeProvider),
                  const SizedBox(height: 32),
                  _buildFiltersRow(themeProvider),
                  const SizedBox(height: 24),
                  _buildCustomerTable(themeProvider),
                  const SizedBox(height: 24),
                  _buildPagination(themeProvider),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Customers',
          style: TextStyle(
            fontSize: themeProvider.fontSize + 8, // XXLarge equivalent
            fontWeight: FontWeight.bold,
            color: themeProvider.textColor,
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
              style: IconButton.styleFrom(
                backgroundColor: themeProvider.cardColor,
                foregroundColor: themeProvider.textColor.withOpacity(0.6),
                iconSize: themeProvider.fontSize + 2, // Medium equivalent
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add, size: themeProvider.fontSize + 2),
              label: Text(
                'Add Customer',
                style: TextStyle(fontSize: themeProvider.fontSize),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.themeColor,
                foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricsCards(ThemeProvider themeProvider) {
    return Row(
      children: [
        Expanded(child: _buildMetricCard('Total Customers', '1,234', themeProvider.themeColor.withOpacity(0.1), themeProvider.themeColor, themeProvider)),
        const SizedBox(width: 16),
        Expanded(child: _buildMetricCard('Active Customers', '1,180', Colors.green.withOpacity(0.1), Colors.green, themeProvider)),
        const SizedBox(width: 16),
        Expanded(child: _buildMetricCard('New This Month', '64', Colors.orange.withOpacity(0.1), Colors.orange, themeProvider)),
        const SizedBox(width: 16),
        Expanded(child: _buildMetricCard('Average Order Value', '\$299.99', Colors.blue.withOpacity(0.1), Colors.blue, themeProvider)),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, Color bgColor, Color textColor, ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode ? Colors.black.withOpacity(0.3) : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: themeProvider.fontSize,
              color: themeProvider.textColor.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: themeProvider.fontSize + 6, // XLarge equivalent
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersRow(ThemeProvider themeProvider) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border.all(color: themeProvider.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.filter_list, size: themeProvider.fontSize + 2, color: themeProvider.textColor.withOpacity(0.6)),
              const SizedBox(width: 8),
              Text(
                'Filter',
                style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
              ),
              const SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down, size: themeProvider.fontSize + 2, color: themeProvider.textColor.withOpacity(0.6)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border.all(color: themeProvider.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: _selectedStatus,
            underline: const SizedBox(),
            dropdownColor: themeProvider.cardColor,
            items: ['All Status', 'Active', 'Inactive'].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedStatus = value!;
                _currentPage = 1;
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border.all(color: themeProvider.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                'yyyy / mm / dd',
                style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
              ),
              const SizedBox(width: 8),
              Icon(Icons.calendar_today, size: themeProvider.fontSize - 2, color: themeProvider.textColor.withOpacity(0.6)),
            ],
          ),
        ),
        const Spacer(),
        Container(
          width: 300,
          height: 40,
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border.all(color: themeProvider.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search customers...',
              hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.5), fontSize: themeProvider.fontSize),
              prefixIcon: Icon(Icons.search, color: themeProvider.textColor.withOpacity(0.5), size: themeProvider.fontSize + 2),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
            onChanged: (value) {
              setState(() {
                _currentPage = 1;
              });
            },
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border.all(color: themeProvider.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.download, size: themeProvider.fontSize + 2, color: themeProvider.textColor.withOpacity(0.6)),
              const SizedBox(width: 8),
              Text(
                'Export',
                style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerTable(ThemeProvider themeProvider) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: themeProvider.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: themeProvider.isDarkMode ? Colors.black.withOpacity(0.3) : Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildTableHeader(themeProvider),
            Expanded(
              child: ListView.builder(
                itemCount: paginatedCustomers.length,
                itemBuilder: (context, index) {
                  return _buildCustomerRow(paginatedCustomers[index], themeProvider);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableHeader(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.surfaceColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Row(
        children: [
          _buildHeaderCell('Customer ID', flex: 2, themeProvider: themeProvider),
          _buildHeaderCell('Customer Name', flex: 3, themeProvider: themeProvider),
          _buildHeaderCell('Email', flex: 3, themeProvider: themeProvider),
          _buildHeaderCell('Phone Number', flex: 2, themeProvider: themeProvider),
          _buildHeaderCell('Orders', flex: 1, themeProvider: themeProvider),
          _buildHeaderCell('Total Spent', flex: 2, themeProvider: themeProvider),
          _buildHeaderCell('Last Order', flex: 2, themeProvider: themeProvider),
          _buildHeaderCell('Status', flex: 1, themeProvider: themeProvider),
          _buildHeaderCell('Actions', flex: 1, themeProvider: themeProvider),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String title, {int flex = 1, required ThemeProvider themeProvider}) {
    return Expanded(
      flex: flex,
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: themeProvider.textColor.withOpacity(0.7),
          fontSize: themeProvider.fontSize - 2, // Small equivalent
        ),
      ),
    );
  }

  Widget _buildCustomerRow(Customer customer, ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              customer.id,
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                color: themeProvider.textColor,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: themeProvider.themeColor.withOpacity(0.1),
                  child: Text(
                    customer.initials,
                    style: TextStyle(
                      fontSize: themeProvider.fontSize - 2,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.themeColor,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  customer.name,
                  style: TextStyle(
                    fontSize: themeProvider.fontSize,
                    fontWeight: FontWeight.w500,
                    color: themeProvider.textColor,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              customer.email,
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                color: themeProvider.textColor.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              customer.phone,
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                color: themeProvider.textColor.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              customer.orders.toString(),
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                color: themeProvider.textColor,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '\$${customer.totalSpent.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                fontWeight: FontWeight.w500,
                color: themeProvider.textColor,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              customer.lastOrder,
              style: TextStyle(
                fontSize: themeProvider.fontSize - 2,
                color: themeProvider.textColor.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: customer.status == 'Active' ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                customer.status,
                style: TextStyle(
                  fontSize: themeProvider.fontSize - 2,
                  fontWeight: FontWeight.w500,
                  color: customer.status == 'Active' ? Colors.green : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_horiz),
              iconSize: themeProvider.fontSize + 2,
              color: themeProvider.textColor.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPagination(ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Showing ${(_currentPage - 1) * _itemsPerPage + 1} to ${_currentPage * _itemsPerPage > filteredCustomers.length ? filteredCustomers.length : _currentPage * _itemsPerPage} of ${filteredCustomers.length} entries',
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            color: themeProvider.textColor.withOpacity(0.6),
          ),
        ),
        Row(
          children: [
            TextButton(
              onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null,
              child: Text(
                'Previous',
                style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
              ),
            ),
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
              (index) {
                final page = index + 1;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  child: TextButton(
                    onPressed: () => setState(() => _currentPage = page),
                    style: TextButton.styleFrom(
                      backgroundColor: _currentPage == page ? themeProvider.themeColor : Colors.transparent,
                      foregroundColor: _currentPage == page ? Colors.white : themeProvider.textColor.withOpacity(0.6),
                      minimumSize: const Size(40, 40),
                    ),
                    child: Text(
                      page.toString(),
                      style: TextStyle(fontSize: themeProvider.fontSize),
                    ),
                  ),
                );
              },
            ),
            TextButton(
              onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null,
              child: Text(
                'Next',
                style: TextStyle(fontSize: themeProvider.fontSize, color: themeProvider.textColor),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
