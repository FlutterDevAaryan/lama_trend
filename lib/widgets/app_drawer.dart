import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../screens/owner/dashboard_screen.dart';
import '../screens/owner/people_management/people_screen.dart';
import '../screens/owner/stock_management/stock_screen.dart';
import '../screens/owner/wastage_management/wastage_screen.dart';
import '../screens/owner/task_management/task_screen.dart';
import '../screens/owner/product_management/product_screen.dart';
import '../screens/owner/sales_management/sales_screen.dart';
import '../screens/owner/analytics/analytics_screen.dart';
import '../screens/owner/leave_management/leave_screen.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/people_management/people_screen.dart';
import '../screens/admin/stock_management/stock_screen.dart';
import '../screens/admin/wastage_management/wastage_screen.dart';
import '../screens/admin/task_management/task_screen.dart';
import '../screens/admin/product_management/product_screen.dart';
import '../screens/admin/sales_management/sales_screen.dart';
import '../screens/admin/leave_management/leave_screen.dart';
import '../screens/staff/staff_dashboard_screen.dart';
import '../screens/staff/leave_management/leave_screen.dart';
import '../screens/seller/seller_dashboard_screen.dart';
import '../screens/seller/leave_management/leave_screen.dart';

class AppDrawer extends StatelessWidget {
  final String currentScreen;

  const AppDrawer({
    super.key,
    required this.currentScreen,
  });

  @override
  Widget build(BuildContext context) {
    final userRole = context.watch<AppProvider>().currentUserRole;
    
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Color(0xFF1565C0),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  userRole.isEmpty ? 'User' : userRole,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _getRoleSubtitle(userRole),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ..._buildDrawerItems(context, userRole),
        ],
      ),
    );
  }

  String _getRoleSubtitle(String role) {
    switch (role) {
      case 'Owner':
        return 'Full Access';
      case 'Admin':
        return 'System Management';
      case 'Staff/Worker':
        return 'Production';
      case 'Seller':
        return 'Sales Management';
      default:
        return 'Limited Access';
    }
  }

  List<Widget> _buildDrawerItems(BuildContext context, String userRole) {
    switch (userRole) {
      case 'Owner':
        return _buildOwnerDrawerItems(context);
      case 'Admin':
        return _buildAdminDrawerItems(context);
      case 'Staff/Worker':
        return _buildStaffDrawerItems(context);
      case 'Seller':
        return _buildSellerDrawerItems(context);
      default:
        return _buildDefaultDrawerItems(context);
    }
  }

  List<Widget> _buildOwnerDrawerItems(BuildContext context) {
    return [
      _buildDrawerItem(
        context,
        icon: Icons.dashboard,
        title: 'Dashboard',
        isSelected: currentScreen == 'dashboard',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'dashboard') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const OwnerDashboardScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.people,
        title: 'People Management',
        isSelected: currentScreen == 'people',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'people') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const PeopleScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.inventory,
        title: 'Stock Management',
        isSelected: currentScreen == 'stock',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'stock') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const StockScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.work,
        title: 'Task Management',
        isSelected: currentScreen == 'tasks',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'tasks') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const TaskScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.category,
        title: 'Product Management',
        isSelected: currentScreen == 'products',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'products') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ProductScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.shopping_cart,
        title: 'Sales Management',
        isSelected: currentScreen == 'sales',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'sales') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SalesScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.warning,
        title: 'Wastage Management',
        isSelected: currentScreen == 'wastage',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'wastage') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const WastageScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.event_note,
        title: 'Leave Management',
        isSelected: currentScreen == 'Leave Management',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'Leave Management') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LeaveScreen()),
            );
          }
        },
      ),
      const Divider(),
      _buildDrawerItem(
        context,
        icon: Icons.analytics,
        title: 'Analytics',
        isSelected: currentScreen == 'analytics',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'analytics') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AnalyticsScreen()),
            );
          }
        },
      ),
      const Divider(),
      _buildDrawerItem(
        context,
        icon: Icons.logout,
        title: 'Logout',
        isSelected: false,
        onTap: () {
          Navigator.pop(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      ),
    ];
  }

  List<Widget> _buildAdminDrawerItems(BuildContext context) {
    return [
      _buildDrawerItem(
        context,
        icon: Icons.dashboard,
        title: 'Dashboard',
        isSelected: currentScreen == 'admin_dashboard',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_dashboard') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.people,
        title: 'People Management',
        isSelected: currentScreen == 'admin_people',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_people') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminPeopleScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.inventory,
        title: 'Stock Management',
        isSelected: currentScreen == 'admin_stock',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_stock') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminStockScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.work,
        title: 'Task Management',
        isSelected: currentScreen == 'admin_tasks',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_tasks') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminTaskScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.category,
        title: 'Product Management',
        isSelected: currentScreen == 'admin_products',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_products') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminProductScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.shopping_cart,
        title: 'Sales Management',
        isSelected: currentScreen == 'admin_sales',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_sales') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminSalesScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.warning,
        title: 'Wastage Management',
        isSelected: currentScreen == 'admin_wastage',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'admin_wastage') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminWastageScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.event_note,
        title: 'Leave Management',
        isSelected: currentScreen == 'Leave Management',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'Leave Management') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminLeaveScreen()),
            );
          }
        },
      ),
      const Divider(),
      _buildDrawerItem(
        context,
        icon: Icons.logout,
        title: 'Logout',
        isSelected: false,
        onTap: () {
          Navigator.pop(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      ),
    ];
  }

  List<Widget> _buildStaffDrawerItems(BuildContext context) {
    return [
      _buildDrawerItem(
        context,
        icon: Icons.dashboard,
        title: 'Dashboard',
        isSelected: currentScreen == 'staff_dashboard',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'staff_dashboard') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const StaffDashboardScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.event_note,
        title: 'Leave Management',
        isSelected: currentScreen == 'Leave Management',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'Leave Management') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const StaffLeaveScreen()),
            );
          }
        },
      ),
      const Divider(),
      _buildDrawerItem(
        context,
        icon: Icons.logout,
        title: 'Logout',
        isSelected: false,
        onTap: () {
          Navigator.pop(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      ),
    ];
  }

  List<Widget> _buildSellerDrawerItems(BuildContext context) {
    return [
      _buildDrawerItem(
        context,
        icon: Icons.dashboard,
        title: 'Sales Management',
        isSelected: currentScreen == 'seller_dashboard',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'seller_dashboard') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SellerDashboardScreen()),
            );
          }
        },
      ),
      _buildDrawerItem(
        context,
        icon: Icons.event_note,
        title: 'Leave Management',
        isSelected: currentScreen == 'Leave Management',
        onTap: () {
          Navigator.pop(context);
          if (currentScreen != 'Leave Management') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SellerLeaveScreen()),
            );
          }
        },
      ),
      const Divider(),
      _buildDrawerItem(
        context,
        icon: Icons.logout,
        title: 'Logout',
        isSelected: false,
        onTap: () {
          Navigator.pop(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      ),
    ];
  }

  List<Widget> _buildDefaultDrawerItems(BuildContext context) {
    return [
      _buildDrawerItem(
        context,
        icon: Icons.logout,
        title: 'Logout',
        isSelected: false,
        onTap: () {
          Navigator.pop(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
      ),
    ];
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? const Color(0xFF1565C0) : Colors.grey[600],
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? const Color(0xFF1565C0) : Colors.grey[800],
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: const Color(0xFF1565C0).withOpacity(0.1),
      onTap: onTap,
    );
  }
} 