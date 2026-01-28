import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/wastage.dart';
import '../../../widgets/app_drawer.dart';

class WastageScreen extends StatefulWidget {
  const WastageScreen({super.key});

  @override
  State<WastageScreen> createState() => _WastageScreenState();
}

class _WastageScreenState extends State<WastageScreen> {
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
        title: const Text('Wastage Management'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showAddWastageDialog(context),
            icon: const Icon(Icons.add),
            tooltip: 'Add Wastage',
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'wastage'),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          final filteredWastage = _getFilteredWastage(appProvider.wastageList);
          final totalLoss = appProvider.wastageList.fold(0.0, (sum, wastage) => sum + wastage.estimatedLoss);
          final totalRecovery = appProvider.wastageList.fold(0.0, (sum, wastage) => sum + wastage.recoveryValue);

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
                      hintText: 'Search wastage by type or reason...',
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
                        _buildFilterChip('Cutting Waste'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Defect'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Quality Issue'),
                        const SizedBox(width: 8),
                        _buildFilterChip('Machine Error'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Wastage Overview Cards
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildOverviewCard(
                      'Total Loss',
                      '₹${totalLoss.toStringAsFixed(0)}',
                      Icons.trending_down,
                      Colors.red,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildOverviewCard(
                      'Recovery Value',
                      '₹${totalRecovery.toStringAsFixed(0)}',
                      Icons.trending_up,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildOverviewCard(
                      'Net Loss',
                      '₹${(totalLoss - totalRecovery).toStringAsFixed(0)}',
                      Icons.account_balance_wallet,
                      Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            
            // Wastage List
            Expanded(
              child: filteredWastage.isEmpty
                  ? const Center(
                      child: Text(
                        'No wastage entries found',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredWastage.length,
                      itemBuilder: (context, index) {
                        final wastage = filteredWastage[index];
                        return _buildWastageCard(context, wastage, appProvider);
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
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Wastage> _getFilteredWastage(List<Wastage> wastageList) {
    List<Wastage> filtered = wastageList;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((wastage) {
        return wastage.clothType.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               wastage.reason.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply reason filter
    if (_selectedFilter != 'All') {
      filtered = filtered.where((wastage) => wastage.reason == _selectedFilter).toList();
    }

    return filtered;
  }

  Widget _buildWastageCard(BuildContext context, Wastage wastage, AppProvider appProvider) {
    return Card(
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
                // Wastage Icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _getWastageColor(wastage.reason).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(
                    Icons.warning,
                    color: _getWastageColor(wastage.reason),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Wastage Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${wastage.clothType} - ${wastage.clothColor}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        wastage.reason,
                        style: TextStyle(
                          fontSize: 14,
                          color: _getWastageColor(wastage.reason),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${wastage.quantity} meters',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Financial Info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${wastage.estimatedLoss.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Recovery: ₹${wastage.recoveryValue.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => _showWastageDetails(context, wastage),
                          icon: const Icon(Icons.visibility, size: 20),
                          color: Colors.grey[600],
                        ),
                        IconButton(
                          onPressed: () => _showEditWastageDialog(context, wastage),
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
                  child: _buildInfoItem('Worker', wastage.workerName),
                ),
                Expanded(
                  child: _buildInfoItem('Date', '${wastage.date.day}/${wastage.date.month}/${wastage.date.year}'),
                ),
                Expanded(
                  child: _buildInfoItem('Status', wastage.status),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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

  Color _getWastageColor(String reason) {
    switch (reason) {
      case 'Cutting Waste':
        return Colors.orange;
      case 'Defect':
        return Colors.red;
      case 'Quality Issue':
        return Colors.purple;
      case 'Machine Error':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  void _showAddWastageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddWastageDialog(),
    );
  }

  void _showEditWastageDialog(BuildContext context, Wastage wastage) {
    showDialog(
      context: context,
      builder: (context) => EditWastageDialog(wastage: wastage),
    );
  }

  void _showWastageDetails(BuildContext context, Wastage wastage) {
    showDialog(
      context: context,
      builder: (context) => WastageDetailsDialog(wastage: wastage),
    );
  }
}

class AddWastageDialog extends StatefulWidget {
  const AddWastageDialog({super.key});

  @override
  State<AddWastageDialog> createState() => _AddWastageDialogState();
}

class _AddWastageDialogState extends State<AddWastageDialog> {
  final _formKey = GlobalKey<FormState>();
  final _clothTypeController = TextEditingController();
  final _clothColorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _estimatedLossController = TextEditingController();
  final _recoveryValueController = TextEditingController();
  final _workerNameController = TextEditingController();
  String _selectedReason = 'Cutting Waste';

  @override
  void dispose() {
    _clothTypeController.dispose();
    _clothColorController.dispose();
    _quantityController.dispose();
    _estimatedLossController.dispose();
    _recoveryValueController.dispose();
    _workerNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Wastage Entry'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _clothTypeController,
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
                controller: _clothColorController,
                decoration: const InputDecoration(
                  labelText: 'Cloth Color',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter cloth color';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Quantity Wasted (meters)',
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
              DropdownButtonFormField<String>(
                value: _selectedReason,
                decoration: const InputDecoration(
                  labelText: 'Reason for Wastage',
                  border: OutlineInputBorder(),
                ),
                items: ['Cutting Waste', 'Defect', 'Quality Issue', 'Machine Error', 'Other']
                    .map((reason) => DropdownMenuItem(value: reason, child: Text(reason)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedReason = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _estimatedLossController,
                decoration: const InputDecoration(
                  labelText: 'Estimated Loss (₹)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter estimated loss';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _recoveryValueController,
                decoration: const InputDecoration(
                  labelText: 'Recovery Value (₹)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter recovery value';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _workerNameController,
                decoration: const InputDecoration(
                  labelText: 'Worker Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter worker name';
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
              // Add wastage logic here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Wastage entry added successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          child: const Text('Add Entry'),
        ),
      ],
    );
  }
}

class EditWastageDialog extends StatefulWidget {
  final Wastage wastage;

  const EditWastageDialog({super.key, required this.wastage});

  @override
  State<EditWastageDialog> createState() => _EditWastageDialogState();
}

class _EditWastageDialogState extends State<EditWastageDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Wastage'),
      content: const Text('Edit wastage functionality coming soon!'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class WastageDetailsDialog extends StatelessWidget {
  final Wastage wastage;

  const WastageDetailsDialog({super.key, required this.wastage});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('${wastage.clothType} - ${wastage.clothColor}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Cloth Type', wastage.clothType),
          _buildDetailRow('Cloth Color', wastage.clothColor),
          _buildDetailRow('Quantity Wasted', '${wastage.quantity} meters'),
          _buildDetailRow('Reason', wastage.reason),
          _buildDetailRow('Estimated Loss', '₹${wastage.estimatedLoss.toStringAsFixed(0)}'),
          _buildDetailRow('Recovery Value', '₹${wastage.recoveryValue.toStringAsFixed(0)}'),
          _buildDetailRow('Net Loss', '₹${(wastage.estimatedLoss - wastage.recoveryValue).toStringAsFixed(0)}'),
          _buildDetailRow('Worker', wastage.workerName),
          _buildDetailRow('Date', '${wastage.date.day}/${wastage.date.month}/${wastage.date.year}'),
          _buildDetailRow('Status', wastage.status),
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