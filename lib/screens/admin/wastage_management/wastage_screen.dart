import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../widgets/app_drawer.dart';
import '../../../models/wastage.dart';

class AdminWastageScreen extends StatefulWidget {
  const AdminWastageScreen({super.key});

  @override
  State<AdminWastageScreen> createState() => _AdminWastageScreenState();
}

class _AdminWastageScreenState extends State<AdminWastageScreen> {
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
        backgroundColor: const Color(0xFF388E3C),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add wastage functionality coming soon!')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'admin_wastage'),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search wastage...',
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
                      _buildFilterChip('Recorded', 'Recorded'),
                      _buildFilterChip('Processed', 'Processed'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, appProvider, child) {
                final filteredWastage = _getFilteredWastage(appProvider.wastageList);
                
                if (filteredWastage.isEmpty) {
                  return const Center(
                    child: Text(
                      'No wastage found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredWastage.length,
                  itemBuilder: (context, index) {
                    final wastage = filteredWastage[index];
                    return _buildWastageCard(wastage);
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

  List<Wastage> _getFilteredWastage(List<Wastage> wastageList) {
    List<Wastage> filtered = wastageList;

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((wastage) {
        return wastage.clothType.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               wastage.workerName.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    if (_selectedFilter != 'All') {
      filtered = filtered.where((wastage) => wastage.status == _selectedFilter).toList();
    }

    return filtered;
  }

  Widget _buildWastageCard(Wastage wastage) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF388E3C),
          child: Icon(Icons.warning, color: Colors.white),
        ),
        title: Text(
          '${wastage.clothType} - ${wastage.clothColor}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quantity: ${wastage.quantity} kg'),
            Text('Reason: ${wastage.reason}'),
            Text('Worker: ${wastage.workerName}'),
            Text('Loss: ₹${wastage.estimatedLoss.toStringAsFixed(0)}'),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: wastage.status == 'Recorded' ? Colors.orange : Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    wastage.status.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleWastageAction(value, wastage);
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

  void _handleWastageAction(String action, Wastage wastage) {
    switch (action) {
      case 'edit':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit wastage functionality coming soon!')),
        );
        break;
      case 'view':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View wastage details functionality coming soon!')),
        );
        break;
      case 'delete':
        _showDeleteConfirmation(wastage);
        break;
    }
  }

  void _showDeleteConfirmation(Wastage wastage) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Wastage'),
        content: Text('Are you sure you want to delete this wastage record?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteWastage(wastage.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Wastage deleted successfully')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
} 