import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../widgets/app_drawer.dart';
import '../../models/task.dart';
import '../../models/product.dart';
import 'leave_management/leave_screen.dart';

class StaffDashboardScreen extends StatefulWidget {
  const StaffDashboardScreen({super.key});

  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Dashboard'),
        backgroundColor: const Color(0xFFF57C00),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentScreen: 'staff_dashboard'),
      body: Column(
        children: [
          Container(
            color: const Color(0xFFF57C00),
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              tabs: const [
                Tab(text: 'Tasks'),
                Tab(text: 'My Products'),
                Tab(text: 'Profile'),
                Tab(text: 'Leave Management'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTasksTab(),
                _buildProductsTab(),
                _buildProfileTab(),
                _buildLeaveManagementTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final assignedTasks = appProvider.taskList.where((task) => 
          task.assignedEmployees.contains('1') // Assuming current staff ID is '1'
        ).toList();

        return Column(
          children: [
            // Task Overview Cards
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildTaskOverviewCard(
                      'Total Tasks',
                      assignedTasks.length.toString(),
                      Icons.work,
                      Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTaskOverviewCard(
                      'Ongoing',
                      assignedTasks.where((task) => task.status == 'ongoing').length.toString(),
                      Icons.pending,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTaskOverviewCard(
                      'Completed',
                      assignedTasks.where((task) => task.status == 'completed').length.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            // Tasks List
            Expanded(
              child: assignedTasks.isEmpty
                  ? const Center(
                      child: Text(
                        'No tasks assigned',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: assignedTasks.length,
                      itemBuilder: (context, index) {
                        final task = assignedTasks[index];
                        return _buildTaskCard(task);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaskOverviewCard(String title, String value, IconData icon, Color color) {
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

  Widget _buildTaskCard(Task task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFF57C00),
          child: Icon(Icons.work, color: Colors.white),
        ),
        title: Text(
          task.purpose,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${task.clothType} - ${task.color}'),
            Text('Progress: ${task.completedPercentage}%'),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: task.completedPercentage / 100,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF57C00)),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: task.status == 'completed' ? Colors.green : 
                           task.status == 'ongoing' ? Colors.orange : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    task.status.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleTaskAction(value, task);
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'update', child: Text('Update Progress')),
            const PopupMenuItem(value: 'view', child: Text('View Details')),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        // Get products that were made from tasks assigned to this staff
        final myProducts = appProvider.productList.where((product) {
          // This is a simplified logic - in real app, you'd track which staff made which products
          return product.productionDate.isAfter(DateTime.now().subtract(const Duration(days: 30)));
        }).toList();

        return Column(
          children: [
            // Products Overview Cards
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildProductOverviewCard(
                      'Total Products',
                      myProducts.length.toString(),
                      Icons.inventory,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildProductOverviewCard(
                      'This Month',
                      myProducts.where((product) => 
                        product.productionDate.isAfter(DateTime.now().subtract(const Duration(days: 30)))
                      ).length.toString(),
                      Icons.calendar_today,
                      Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            // Products List
            Expanded(
              child: myProducts.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: myProducts.length,
                      itemBuilder: (context, index) {
                        final product = myProducts[index];
                        return _buildProductCard(product);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProductOverviewCard(String title, String value, IconData icon, Color color) {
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

  Widget _buildProductCard(Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFF57C00),
          child: Icon(Icons.inventory, color: Colors.white),
        ),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${product.clothType} - ${product.color}'),
            Text('Quantity: ${product.quantity} units'),
            Text('Production Date: ${_formatDate(product.productionDate)}'),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: product.status == 'available' ? Colors.green : 
                           product.status == 'sold' ? Colors.red : Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    product.status.toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        // Get current staff (assuming ID '1' for demo)
        final currentStaff = appProvider.staffList.firstWhere(
          (staff) => staff.id == '1',
          orElse: () => appProvider.staffList.first,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Profile Header
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFFF57C00),
                        child: Text(
                          currentStaff.name.split(' ').map((e) => e[0]).join(''),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        currentStaff.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        currentStaff.role,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                          color: currentStaff.status == 'Active' ? Colors.green : Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          currentStaff.status,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Profile Details
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Profile Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildProfileDetail('Phone', currentStaff.phone),
                      _buildProfileDetail('Address', currentStaff.address),
                      _buildProfileDetail('Salary', '₹${currentStaff.salary.toStringAsFixed(0)}'),
                      _buildProfileDetail('Performance', '${currentStaff.performance}%'),
                      _buildProfileDetail('Skills', currentStaff.skills),
                      _buildProfileDetail('Join Date', _formatDate(currentStaff.joinDate)),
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

  Widget _buildProfileDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildLeaveManagementTab() {
    return const StaffLeaveScreen();
  }

  void _handleTaskAction(String action, Task task) {
    switch (action) {
      case 'update':
        _showUpdateProgressDialog(task);
        break;
      case 'view':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View task details functionality coming soon!')),
        );
        break;
    }
  }

  void _showUpdateProgressDialog(Task task) {
    int currentProgress = task.completedPercentage;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Task Progress'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Current Progress: $currentProgress%'),
            const SizedBox(height: 16),
            Slider(
              value: currentProgress.toDouble(),
              min: 0,
              max: 100,
              divisions: 20,
              label: '$currentProgress%',
              onChanged: (value) {
                setState(() {
                  currentProgress = value.round();
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AppProvider>().updateTaskProgress(task.id, currentProgress);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Task progress updated to $currentProgress%')),
              );
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
} 