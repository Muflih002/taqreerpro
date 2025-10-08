import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/main.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedPeriod = 'Last 30 Days';
  String selectedCategory = 'All Categories';

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: Column(
            children: [
              Container(
                height: 70,margin: EdgeInsets.only(top: 20,right: 20,left: 20),
                padding: EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: themeProvider.cardColor,
                  boxShadow: [
                  BoxShadow(
                    color: themeProvider.isDarkMode
                        ? Colors.black.withOpacity(0.3)
                        : Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: Offset(0, 0),
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
                  border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
                ),
                child: Row(
                  children: [
                    Text(
                      'Dashboard',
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
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMetricsCards(themeProvider),
                      SizedBox(height: 24),
                      _buildFilterRow(themeProvider),
                      SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: _buildSalesOverview(themeProvider),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            flex: 1,
                            child: _buildSalesByCategory(themeProvider),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      _buildTopProducts(themeProvider),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetricsCards(ThemeProvider themeProvider) {
    return Row(
      children: [
        Expanded(child: _buildMetricCard('Total Sales', '\$124,567', '+12.5%', kSuccessColor, themeProvider)),
        SizedBox(width: 16),
        Expanded(child: _buildMetricCard('Total Orders', '1,234', '+8.3%', kSuccessColor, themeProvider)),
        SizedBox(width: 16),
        Expanded(child: _buildMetricCard('Average Order', '\$101', '+5.2%', kSuccessColor, themeProvider)),
        SizedBox(width: 16),
        Expanded(child: _buildMetricCard('Active Customers', '856', '+15.7%', kSuccessColor, themeProvider)),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, String change, Color changeColor, ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 2),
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
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: themeProvider.fontSize + 12,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.trending_up,
                size: themeProvider.fontSize,
                color: changeColor,
              ),
              SizedBox(width: 4),
              Text(
                change,
                style: TextStyle(
                  fontSize: themeProvider.fontSize,
                  color: changeColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow(ThemeProvider themeProvider) {
    return SizedBox(height: 50,
      child: Row(
        children: [
          _buildDropdown(selectedPeriod, ['Last 30 Days', 'Last 7 Days', 'Last 90 Days'], (value) {
            setState(() {
              selectedPeriod = value!;
            });
          }, themeProvider),
          SizedBox(width: 16),
          _buildDropdown(selectedCategory, ['All Categories', 'Electronics', 'Clothing', 'Food', 'Books'], (value) {
            setState(() {
              selectedCategory = value!;
            });
          }, themeProvider),
          Spacer(),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.download, size: themeProvider.fontSize),
            label: Text('Export Report', style: TextStyle(fontSize: themeProvider.fontSize)),
            style: ElevatedButton.styleFrom(
              backgroundColor: themeProvider.themeColor,
              foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> items, Function(String?) onChanged, ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: themeProvider.borderColor),
      ),
      child: DropdownButton<String>(
        value: value,
        onChanged: onChanged,
        underline: SizedBox(),
        icon: Icon(
          Icons.keyboard_arrow_down, 
          size: themeProvider.fontSize + 2,
          color: themeProvider.textColor,
        ),
        dropdownColor: themeProvider.cardColor,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: TextStyle(
                fontSize: themeProvider.fontSize,
                color: themeProvider.textColor,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSalesOverview(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sales Overview',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 300,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  drawHorizontalLine: true,
                  getDrawingVerticalLine: (value) => FlLine(
                    color: themeProvider.borderColor,
                    strokeWidth: 1,
                  ),
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: themeProvider.borderColor,
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const titles = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                        if (value.toInt() < titles.length) {
                          return Text(
                            titles[value.toInt()],
                            style: TextStyle(
                              fontSize: themeProvider.fontSize - 2,
                              color: themeProvider.textColor.withOpacity(0.6),
                            ),
                          );
                        }
                        return Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}',
                          style: TextStyle(
                            fontSize: themeProvider.fontSize - 2,
                            color: themeProvider.textColor.withOpacity(0.6),
                          ),
                        );
                      },
                    ),
                  ),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: themeProvider.borderColor),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 4000),
                      FlSpot(1, 3000),
                      FlSpot(2, 5000),
                      FlSpot(3, 4500),
                      FlSpot(4, 6000),
                      FlSpot(5, 5500),
                    ],
                    isCurved: true,
                    color: themeProvider.themeColor,
                    barWidth: 3,
                    belowBarData: BarAreaData(
                      show: true,
                      color: themeProvider.themeColor.withOpacity(0.1),
                    ),
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: themeProvider.themeColor,
                          strokeWidth: 2,
                          strokeColor: themeProvider.cardColor,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesByCategory(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sales by Category',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 60,
                sections: [
                  PieChartSectionData(
                    color: themeProvider.themeColor,
                    value: 35,
                    title: '',
                    radius: 50,
                  ),
                  PieChartSectionData(
                    color: kInfoColor,
                    value: 25,
                    title: '',
                    radius: 50,
                  ),
                  PieChartSectionData(
                    color: kWarningColor,
                    value: 20,
                    title: '',
                    radius: 50,
                  ),
                  PieChartSectionData(
                    color: kErrorColor,
                    value: 20,
                    title: '',
                    radius: 50,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          _buildLegend(themeProvider),
        ],
      ),
    );
  }

  Widget _buildLegend(ThemeProvider themeProvider) {
    return Column(
      children: [
        _buildLegendItem('Electronics', themeProvider.themeColor, themeProvider),
        _buildLegendItem('Clothing', kInfoColor, themeProvider),
        _buildLegendItem('Food', kWarningColor, themeProvider),
        _buildLegendItem('Books', kErrorColor, themeProvider),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color, ThemeProvider themeProvider) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: themeProvider.fontSize - 2,
              color: themeProvider.textColor.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProducts(ThemeProvider themeProvider) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
                ? Colors.black.withOpacity(0.3) 
                : Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Products',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 4,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          SizedBox(height: 20),
          _buildProductTable(themeProvider),
        ],
      ),
    );
  }

  Widget _buildProductTable(ThemeProvider themeProvider) {
    final products = [
      {'name': 'Wireless Headphones', 'units': '234', 'revenue': '\$12,450', 'growth': '+23%', 'positive': true},
      {'name': 'Smart Watch', 'units': '187', 'revenue': '\$9,350', 'growth': '-5%', 'positive': false},
      {'name': 'Laptop Bag', 'units': '156', 'revenue': '\$7,800', 'growth': '+12%', 'positive': true},
      {'name': 'Sunglasses', 'units': '134', 'revenue': '\$6,700', 'growth': '+8%', 'positive': true},
      {'name': 'Running Shoes', 'units': '123', 'revenue': '\$6,150', 'growth': '+15%', 'positive': true},
    ];

    return Table(
      children: [
        TableRow(
          children: [
            _buildTableHeader('Product Name', themeProvider),
            _buildTableHeader('Units Sold', themeProvider),
            _buildTableHeader('Revenue', themeProvider),
            _buildTableHeader('Growth', themeProvider),
          ],
        ),
        ...products.map((product) => TableRow(
          children: [
            _buildTableCell(product['name']! as String, themeProvider),
            _buildTableCell(product['units']! as String, themeProvider),
            _buildTableCell(product['revenue']! as String, themeProvider),
            _buildTableCell(
              product['growth']! as String,
              themeProvider,
              color: product['positive'] as bool ? kSuccessColor : kErrorColor,
            ),
          ],
        )),
      ],
    );
  }

  Widget _buildTableHeader(String text, ThemeProvider themeProvider) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: themeProvider.fontSize,
          fontWeight: FontWeight.w600,
          color: themeProvider.textColor.withOpacity(0.6),
        ),
      ),
    );
  }

  Widget _buildTableCell(String text, ThemeProvider themeProvider, {Color? color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: themeProvider.fontSize,
          color: color ?? themeProvider.textColor,
          fontWeight: color != null ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
    );
  }
}