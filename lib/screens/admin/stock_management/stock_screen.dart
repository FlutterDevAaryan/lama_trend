import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../widgets/app_drawer.dart';
import '../../../models/cloth_stock.dart';

class AdminStockScreen extends StatefulWidget {
  const AdminStockScreen({super.key});

  @override
  State<AdminStockScreen> createState() => _AdminStockScreenState();
}

class _AdminStockScreenState extends State<AdminStockScreen> {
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
        title: const Text('Stock Management'),
        backgroundColor: const Color(0xFF388E3C),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Implement add stock functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add stock functionality coming soon!')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'admin_stock'),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search stock...',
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
                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All', 'All'),
                      _buildFilterChip('Available', 'Available'),
                      _buildFilterChip('Low Stock', 'Low Stock'),
                      _buildFilterChip('Cotton', 'Cotton'),
                      _buildFilterChip('Silk', 'Silk'),
                      _buildFilterChip('Linen', 'Linen'),
                      _buildFilterChip('Polyester', 'Polyester'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Stock List
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, appProvider, child) {
                final filteredStock = _getFilteredStock(appProvider.stockList);
                
                if (filteredStock.isEmpty) {
                  return const Center(
                    child: Text(
                      'No stock found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredStock.length,
                  itemBuilder: (context, index) {
                    final stock = filteredStock[index];
                    return _buildStockCard(stock);
                  },
                );
              },
            ),
          ),
        ],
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
        selectedColor: const Color(0xFF388E3C).withOpacity(0.2),
        checkmarkColor: const Color(0xFF388E3C),
      ),
    );
  }

  List<ClothStock> _getFilteredStock(List<ClothStock> stockList) {
    List<ClothStock> filtered = stockList;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((stock) {
        return stock.type.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               stock.color.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               stock.supplier.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply status filter
    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'Available') {
        filtered = filtered.where((stock) => stock.status == 'Available').toList();
      } else if (_selectedFilter == 'Low Stock') {
        filtered = filtered.where((stock) => stock.quantity < 100).toList();
      } else {
        filtered = filtered.where((stock) => stock.type == _selectedFilter).toList();
      }
    }

    return filtered;
  }

  Widget _buildStockCard(ClothStock stock) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF388E3C),
          child: Icon(
            Icons.inventory,
            color: Colors.white,
          ),
        ),
        title: Text(
          '${stock.type} - ${stock.color}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quantity: ${stock.quantity} meters'),
            Text('Value: ₹${stock.value.toStringAsFixed(0)}'),
            Text('Supplier: ${stock.supplier}'),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: stock.status == 'Available' ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    stock.status,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Grade: ${stock.qualityGrade}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleStockAction(value, stock);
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

  void _handleStockAction(String action, ClothStock stock) {
    switch (action) {
      case 'edit':
        // TODO: Implement edit stock functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit stock functionality coming soon!')),
        );
        break;
      case 'view':
        // TODO: Implement view stock details functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View stock details functionality coming soon!')),
        );
        break;
      case 'delete':
        _showDeleteConfirmation(stock);
        break;
    }
  }

  void _showDeleteConfirmation(ClothStock stock) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Stock'),
        content: Text('Are you sure you want to delete ${stock.type} - ${stock.color}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteStock(stock.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${stock.type} - ${stock.color} deleted successfully')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
} 