import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/cloth_stock.dart';
import '../../../widgets/app_drawer.dart';
import 'stock_details_screen.dart';
import 'add_stock_screen.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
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
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showAddStockDialog(context),
            icon: const Icon(Icons.add),
            tooltip: 'Add Stock',
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'stock'),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          final filteredStock = _getFilteredStock(appProvider.stockList);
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
                      hintText: 'Search stock by type or color...',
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
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('All'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Cotton'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Silk'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Linen'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Polyester'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Wool'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Stock Overview Cards
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildOverviewCard(
                      'Total Stock Value',
                      '₹${appProvider.totalStockValue.toStringAsFixed(0)}',
                      Icons.account_balance_wallet,
                      const Color(0xFF1565C0),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildOverviewCard(
                      'Total Items',
                      appProvider.stockList.length.toString(),
                      Icons.inventory_2,
                      const Color(0xFF388E3C),
                    ),
                  ),
                ],
              ),
            ),
            
            // Stock List
            Expanded(
              child: filteredStock.isEmpty
                  ? const Center(
                      child: Text(
                        'No stock found',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredStock.length,
                      itemBuilder: (context, index) {
                        final stock = filteredStock[index];
                        return _buildStockCard(context, stock, appProvider);
                      },
                    ),
            ),
          ],
        );
        },
      ),
    );
  }

  Widget _buildFilterChip(String filter) {
    final isSelected = _selectedFilter == filter;
    return FilterChip(
      label: Text(filter),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = filter;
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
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

  List<ClothStock> _getFilteredStock(List<ClothStock> stockList) {
    List<ClothStock> filtered = stockList;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((stock) {
        return stock.type.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               stock.color.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply type filter
    if (_selectedFilter != 'All') {
      filtered = filtered.where((stock) => stock.type == _selectedFilter).toList();
    }

    return filtered;
  }

  Widget _buildStockCard(BuildContext context, ClothStock stock, AppProvider appProvider) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StockDetailsScreen(stock: stock),
        ),
      ),
      borderRadius: BorderRadius.circular(12),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Stock Icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _getStockColor(stock.type).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(
                    Icons.inventory,
                    color: _getStockColor(stock.type),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Stock Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${stock.type} - ${stock.color}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${stock.quantity} meters',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '₹${stock.value.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF388E3C),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Actions
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getQualityColor(stock.qualityGrade).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        stock.qualityGrade,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _getQualityColor(stock.qualityGrade),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StockDetailsScreen(stock: stock),
                            ),
                          ),
                          icon: const Icon(Icons.visibility, size: 20),
                          color: Colors.grey[600],
                        ),
                        IconButton(
                          onPressed: () => _showEditStockDialog(context, stock),
                          icon: const Icon(Icons.edit, size: 20),
                          color: Colors.grey[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Additional Info
            Row(
              children: [
                Expanded(
                  child: _buildInfoItem('Supplier', stock.supplier),
                ),
                Expanded(
                  child: _buildInfoItem('Location', stock.storageLocation),
                ),
                Expanded(
                  child: _buildInfoItem('Date', '${stock.purchaseDate.day}/${stock.purchaseDate.month}/${stock.purchaseDate.year}'),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Color _getStockColor(String type) {
    switch (type) {
      case 'Cotton':
        return const Color(0xFF1565C0);
      case 'Silk':
        return const Color(0xFF388E3C);
      case 'Linen':
        return const Color(0xFFF57C00);
      case 'Polyester':
        return const Color(0xFF7B1FA2);
      case 'Wool':
        return const Color(0xFFD32F2F);
      default:
        return Colors.grey;
    }
  }

  Color _getQualityColor(String grade) {
    switch (grade) {
      case 'Premium':
        return Colors.green;
      case 'A':
        return Colors.blue;
      case 'B':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _showAddStockDialog(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddStockScreen(),
      ),
    );
  }

  void _showEditStockDialog(BuildContext context, ClothStock stock) {
    showDialog(
      context: context,
      builder: (context) => EditStockDialog(stock: stock),
    );
  }

  void _showStockDetails(BuildContext context, ClothStock stock) {
    showDialog(
      context: context,
      builder: (context) => StockDetailsDialog(stock: stock),
    );
  }
}

class AddStockDialog extends StatefulWidget {
  const AddStockDialog({super.key});

  @override
  State<AddStockDialog> createState() => _AddStockDialogState();
}

class _AddStockDialogState extends State<AddStockDialog> {
  final _formKey = GlobalKey<FormState>();
  final _typeController = TextEditingController();
  final _colorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _valueController = TextEditingController();
  final _supplierController = TextEditingController();
  final _locationController = TextEditingController();
  String _selectedQuality = 'A';

  @override
  void dispose() {
    _typeController.dispose();
    _colorController.dispose();
    _quantityController.dispose();
    _valueController.dispose();
    _supplierController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Stock'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _typeController,
                decoration: const InputDecoration(
                  labelText: 'Cloth Type',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter cloth type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _colorController,
                decoration: const InputDecoration(
                  labelText: 'Color',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter color';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Quantity (meters)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter quantity';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _valueController,
                decoration: const InputDecoration(
                  labelText: 'Value (₹)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter value';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _supplierController,
                decoration: const InputDecoration(
                  labelText: 'Supplier',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter supplier';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedQuality,
                decoration: const InputDecoration(
                  labelText: 'Quality Grade',
                  border: OutlineInputBorder(),
                ),
                items: ['Premium', 'A', 'B', 'C']
                    .map((grade) => DropdownMenuItem(value: grade, child: Text(grade)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedQuality = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Storage Location',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter storage location';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              // Add stock logic here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Stock added successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          child: const Text('Add Stock'),
        ),
      ],
    );
  }
}

class EditStockDialog extends StatefulWidget {
  final ClothStock stock;

  const EditStockDialog({super.key, required this.stock});

  @override
  State<EditStockDialog> createState() => _EditStockDialogState();
}

class _EditStockDialogState extends State<EditStockDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Stock'),
      content: const Text('Edit stock functionality coming soon!'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class StockDetailsDialog extends StatelessWidget {
  final ClothStock stock;

  const StockDetailsDialog({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('${stock.type} - ${stock.color}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Type', stock.type),
          _buildDetailRow('Color', stock.color),
          _buildDetailRow('Quantity', '${stock.quantity} meters'),
          _buildDetailRow('Value', '₹${stock.value.toStringAsFixed(0)}'),
          _buildDetailRow('Supplier', stock.supplier),
          _buildDetailRow('Quality Grade', stock.qualityGrade),
          _buildDetailRow('Storage Location', stock.storageLocation),
          _buildDetailRow('Purchase Date', '${stock.purchaseDate.day}/${stock.purchaseDate.month}/${stock.purchaseDate.year}'),
          _buildDetailRow('Status', stock.status),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
} 