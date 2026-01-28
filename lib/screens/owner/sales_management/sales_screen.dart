import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/sales_data.dart';
import '../../../models/product.dart';
import '../../../widgets/app_drawer.dart';
import 'add_sales_screen.dart';
import 'sales_details_screen.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Management'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showAddSalesScreen(context),
            icon: const Icon(Icons.add),
            tooltip: 'Add Sale',
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'sales'),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          final filteredSales = _getFilteredSales(appProvider.salesList);
          return Column(
            children: [
              // Search and Filter Section
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search sales by product name, customer name...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _searchQuery = '';
                                  });
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip('All', 'All'),
                          const SizedBox(width: 8),
                          _buildFilterChip('Completed', 'completed'),
                          const SizedBox(width: 8),
                          _buildFilterChip('Pending', 'pending'),
                          const SizedBox(width: 8),
                          _buildFilterChip('Cancelled', 'cancelled'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Sales Overview Cards
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildOverviewCard(
                        'Total Sales',
                        '${appProvider.salesList.length}',
                        Icons.shopping_cart,
                        Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildOverviewCard(
                        'Total Revenue',
                        '₹${_calculateTotalRevenue(appProvider.salesList).toStringAsFixed(0)}',
                        Icons.attach_money,
                        Colors.green,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Available Products Section
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Icon(Icons.inventory, color: Color(0xFF1565C0)),
                    const SizedBox(width: 8),
                    const Text(
                      'Available Products (Not Sold Out)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1565C0),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Available Products List
              Container(
                height: 120,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Consumer<AppProvider>(
                  builder: (context, appProvider, child) {
                    final availableProducts = appProvider.productList
                        .where((product) => product.status == 'available' && product.quantity > 0)
                        .toList();

                    if (availableProducts.isEmpty) {
                      return const Center(
                        child: Text(
                          'No available products',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: availableProducts.length,
                      itemBuilder: (context, index) {
                        final product = availableProducts[index];
                        return Container(
                          width: 200,
                          margin: const EdgeInsets.only(right: 12),
                          child: Card(
                            elevation: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Purpose: ${product.purpose}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Available: ${product.quantity} units',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Sales List
              Expanded(
                child: filteredSales.isEmpty
                    ? const Center(
                        child: Text(
                          'No sales found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredSales.length,
                        itemBuilder: (context, index) {
                          return _buildSalesCard(
                            context,
                            filteredSales[index],
                            appProvider,
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<SalesData> _getFilteredSales(List<SalesData> salesList) {
    List<SalesData> filtered = salesList;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((sale) {
        final query = _searchQuery.toLowerCase();
        return sale.productName.toLowerCase().contains(query) ||
            sale.customerName.toLowerCase().contains(query) ||
            sale.customerType.toLowerCase().contains(query);
      }).toList();
    }

    // Filter by status
    if (_selectedFilter != 'All') {
      filtered = filtered.where((sale) => sale.status == _selectedFilter).toList();
    }

    return filtered;
  }

  double _calculateTotalRevenue(List<SalesData> salesList) {
    return salesList.fold(0, (sum, sale) => sum + sale.totalPrice);
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = selected ? value : 'All';
        });
      },
      selectedColor: const Color(0xFF1565C0),
      checkmarkColor: Colors.white,
      backgroundColor: Colors.grey[200],
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.grey[700],
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: color,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesCard(BuildContext context, SalesData sale, AppProvider appProvider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SalesDetailsScreen(sale: sale),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      sale.productName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getSalesStatusColor(sale.status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      sale.status.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildInfoItem('Customer', sale.customerName),
                  const SizedBox(width: 16),
                  _buildInfoItem('Type', sale.customerType),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildInfoItem('Quantity', '${sale.quantity} units'),
                  const SizedBox(width: 16),
                  _buildInfoItem('Price', '₹${sale.pricePerUnit.toStringAsFixed(2)}'),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildInfoItem('Total', '₹${sale.totalPrice.toStringAsFixed(2)}'),
                  const SizedBox(width: 16),
                  _buildInfoItem('Date', 
                    '${sale.saleDate.day}/${sale.saleDate.month}/${sale.saleDate.year}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getSalesStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showAddSalesScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddSalesScreen(),
      ),
    );
  }
} 