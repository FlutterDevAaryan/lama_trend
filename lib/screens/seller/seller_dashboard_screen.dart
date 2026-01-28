import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../widgets/app_drawer.dart';
import '../../models/sales_data.dart';
import 'leave_management/leave_screen.dart';

class SellerDashboardScreen extends StatefulWidget {
  const SellerDashboardScreen({super.key});

  @override
  State<SellerDashboardScreen> createState() => _SellerDashboardScreenState();
}

class _SellerDashboardScreenState extends State<SellerDashboardScreen> {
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
        backgroundColor: const Color(0xFF7B1FA2),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add sale functionality coming soon!')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'seller_dashboard'),
      body: Column(
        children: [
          // Sales Overview Cards
          Container(
            padding: const EdgeInsets.all(16),
            child: Consumer<AppProvider>(
              builder: (context, appProvider, child) {
                final salesData = appProvider.salesData;
                final totalRevenue = salesData.fold(0.0, (sum, sale) => sum + sale.totalPrice);
                final totalSales = salesData.length;
                final completedSales = salesData.where((sale) => sale.status == 'completed').length;
                final pendingSales = salesData.where((sale) => sale.status == 'pending').length;

                return Row(
                  children: [
                    Expanded(
                      child: _buildSalesOverviewCard(
                        'Total Revenue',
                        '₹${totalRevenue.toStringAsFixed(0)}',
                        Icons.attach_money,
                        Colors.green,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSalesOverviewCard(
                        'Total Sales',
                        totalSales.toString(),
                        Icons.shopping_cart,
                        Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSalesOverviewCard(
                        'Completed',
                        completedSales.toString(),
                        Icons.check_circle,
                        Colors.green,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSalesOverviewCard(
                        'Pending',
                        pendingSales.toString(),
                        Icons.pending,
                        Colors.orange,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search sales...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All', 'All'),
                      _buildFilterChip('Completed', 'completed'),
                      _buildFilterChip('Pending', 'pending'),
                      _buildFilterChip('Cancelled', 'cancelled'),
                      _buildFilterChip('Individual', 'individual'),
                      _buildFilterChip('Company', 'company'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Sales List
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, appProvider, child) {
                final filteredSales = _getFilteredSales(appProvider.salesData);
                
                if (filteredSales.isEmpty) {
                  return const Center(
                    child: Text(
                      'No sales found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredSales.length,
                  itemBuilder: (context, index) {
                    final sale = filteredSales[index];
                    return _buildSalesCard(sale);
                  },
                );
              },
            ),
          ),
          // Leave Management Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.event_note, color: const Color(0xFF7B1FA2)),
                        const SizedBox(width: 8),
                        const Text(
                          'Leave Management',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Apply for leave or view your leave requests',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SellerLeaveScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B1FA2),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Manage Leave Requests'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesOverviewCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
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

  Widget _buildFilterChip(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: _selectedFilter == value,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = value;
          });
        },
        selectedColor: const Color(0xFF7B1FA2).withOpacity(0.2),
        checkmarkColor: const Color(0xFF7B1FA2),
      ),
    );
  }

  List<SalesData> _getFilteredSales(List<SalesData> salesList) {
    List<SalesData> filtered = salesList;

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((sale) {
        return sale.productName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               sale.customerName.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'individual' || _selectedFilter == 'company') {
        filtered = filtered.where((sale) => sale.customerType == _selectedFilter).toList();
      } else {
        filtered = filtered.where((sale) => sale.status == _selectedFilter).toList();
      }
    }

    return filtered;
  }

  Widget _buildSalesCard(SalesData sale) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF7B1FA2),
          child: Icon(Icons.shopping_cart, color: Colors.white),
        ),
        title: Text(
          sale.productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customer: ${sale.customerName} (${sale.customerType})'),
            Text('Quantity: ${sale.quantity} units'),
            Text('Price: ₹${sale.pricePerUnit.toStringAsFixed(0)} per unit'),
            Text('Total: ₹${sale.totalPrice.toStringAsFixed(0)}'),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: sale.status == 'completed' ? Colors.green : 
                           sale.status == 'pending' ? Colors.orange : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    sale.status.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: sale.customerType == 'individual' ? Colors.blue : Colors.purple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    sale.customerType.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleSalesAction(value, sale);
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
            const PopupMenuItem(value: 'view', child: Text('View Details')),
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }

  void _handleSalesAction(String action, SalesData sale) {
    switch (action) {
      case 'edit':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit sale functionality coming soon!')),
        );
        break;
      case 'view':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View sale details functionality coming soon!')),
        );
        break;
      case 'delete':
        _showDeleteConfirmation(sale);
        break;
    }
  }

  void _showDeleteConfirmation(SalesData sale) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Sale'),
        content: Text('Are you sure you want to delete this sale?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteSale(sale.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sale deleted successfully')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
} 