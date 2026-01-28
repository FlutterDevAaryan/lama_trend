import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../widgets/app_drawer.dart';
import '../../../models/staff.dart';

class AdminPeopleScreen extends StatefulWidget {
  const AdminPeopleScreen({super.key});

  @override
  State<AdminPeopleScreen> createState() => _AdminPeopleScreenState();
}

class _AdminPeopleScreenState extends State<AdminPeopleScreen> {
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
        title: const Text('People Management'),
        backgroundColor: const Color(0xFF388E3C),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              // TODO: Implement add staff functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add staff functionality coming soon!')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'admin_people'),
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
                    hintText: 'Search staff...',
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
                      _buildFilterChip('Active', 'Active'),
                      _buildFilterChip('Inactive', 'Inactive'),
                      _buildFilterChip('Worker', 'Worker'),
                      _buildFilterChip('Seller', 'Seller'),
                      _buildFilterChip('Supervisor', 'Supervisor'),
                      _buildFilterChip('Manager', 'Manager'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Staff List
          Expanded(
            child: Consumer<AppProvider>(
              builder: (context, appProvider, child) {
                final filteredStaff = _getFilteredStaff(appProvider.staffList);
                
                if (filteredStaff.isEmpty) {
                  return const Center(
                    child: Text(
                      'No staff found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredStaff.length,
                  itemBuilder: (context, index) {
                    final staff = filteredStaff[index];
                    return _buildStaffCard(staff);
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

  List<Staff> _getFilteredStaff(List<Staff> staffList) {
    List<Staff> filtered = staffList;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((staff) {
        return staff.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               staff.role.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               staff.phone.contains(_searchQuery);
      }).toList();
    }

    // Apply status filter
    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'Active' || _selectedFilter == 'Inactive') {
        filtered = filtered.where((staff) => staff.status == _selectedFilter).toList();
      } else {
        filtered = filtered.where((staff) => staff.role == _selectedFilter).toList();
      }
    }

    return filtered;
  }

  Widget _buildStaffCard(Staff staff) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF388E3C),
          child: Text(
            staff.name.split(' ').map((e) => e[0]).join(''),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          staff.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(staff.role),
            Text(staff.phone),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: staff.status == 'Active' ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    staff.status,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Performance: ${staff.performance}%',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleStaffAction(value, staff);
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

  void _handleStaffAction(String action, Staff staff) {
    switch (action) {
      case 'edit':
        // TODO: Implement edit staff functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit staff functionality coming soon!')),
        );
        break;
      case 'view':
        // TODO: Implement view staff details functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View staff details functionality coming soon!')),
        );
        break;
      case 'delete':
        _showDeleteConfirmation(staff);
        break;
    }
  }

  void _showDeleteConfirmation(Staff staff) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Staff'),
        content: Text('Are you sure you want to delete ${staff.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().deleteStaff(staff.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${staff.name} deleted successfully')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
} 