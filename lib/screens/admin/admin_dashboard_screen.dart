import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../widgets/app_drawer.dart';
import 'people_management/people_screen.dart';
import 'stock_management/stock_screen.dart';
import 'wastage_management/wastage_screen.dart';
import 'task_management/task_screen.dart';
import 'product_management/product_screen.dart';
import 'sales_management/sales_screen.dart';
import 'leave_management/leave_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: const Color(0xFF388E3C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentScreen: 'admin_dashboard'),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF388E3C),
              Color(0xFF4CAF50),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    'Admin Dashboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'System Management & Operations',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            // Quick Stats
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Consumer<AppProvider>(
                builder: (context, appProvider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildQuickStatCard(
                          'Total Staff',
                          appProvider.staffList.length.toString(),
                          Icons.people,
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildQuickStatCard(
                          'Total Products',
                          appProvider.productList.length.toString(),
                          Icons.inventory,
                          Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildQuickStatCard(
                          'Active Tasks',
                          appProvider.taskList.where((task) => task.status == 'ongoing').length.toString(),
                          Icons.work,
                          Colors.purple,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Modules Grid
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                    children: [
                      _buildModuleCard(
                        context,
                        'People Management',
                        'Manage staff, roles, and permissions',
                        Icons.people,
                        const Color(0xFF1976D2),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminPeopleScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Stock Management',
                        'Manage inventory and materials',
                        Icons.inventory,
                        const Color(0xFF388E3C),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminStockScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Task Management',
                        'Manage production tasks and assignments',
                        Icons.work,
                        const Color(0xFFF57C00),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminTaskScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Product Management',
                        'Manage products and production',
                        Icons.category,
                        const Color(0xFF7B1FA2),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminProductScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Sales Management',
                        'Manage sales and orders',
                        Icons.shopping_cart,
                        const Color(0xFFD32F2F),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminSalesScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Wastage Management',
                        'Track and manage wastage',
                        Icons.warning,
                        const Color(0xFF795548),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminWastageScreen()),
                        ),
                      ),
                      _buildModuleCard(
                        context,
                        'Leave Management',
                        'Manage employee leave requests',
                        Icons.event_note,
                        const Color(0xFF607D8B),
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminLeaveScreen()),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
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

  Widget _buildModuleCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 48, color: color),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 