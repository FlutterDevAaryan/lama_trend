import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'owner/dashboard_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import 'staff/staff_dashboard_screen.dart';
import 'seller/seller_dashboard_screen.dart';

class UserDemoScreen extends StatelessWidget {
  const UserDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userRoles = [
      {
        'icon': '👑',
        'title': 'Owner',
        'subtitle': 'Full Access',
        'description': 'Complete business management with all modules access',
        'color': const Color(0xFF1565C0),
      },
      {
        'icon': '🛡️',
        'title': 'Admin',
        'subtitle': 'System Management',
        'description': 'User management, system settings, and configurations',
        'color': const Color(0xFF388E3C),
      },
      {
        'icon': '👷',
        'title': 'Staff/Worker',
        'subtitle': 'Production',
        'description': 'Production tracking, task management, and reporting',
        'color': const Color(0xFFF57C00),
      },
      {
        'icon': '🛍️',
        'title': 'Seller',
        'subtitle': 'Sales Management',
        'description': 'Sales tracking, customer management, and orders',
        'color': const Color(0xFF7B1FA2),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Demo'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'DEMO',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1565C0),
              Color(0xFF1976D2),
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
                    'Choose User Role',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Select a user role to explore the interface',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // User Roles Grid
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
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: userRoles.length,
                    itemBuilder: (context, index) {
                      final role = userRoles[index];
                      return _buildUserRoleCard(context, role);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserRoleCard(BuildContext context, Map<String, dynamic> role) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          if (role['title'] == 'Owner') {
            context.read<AppProvider>().setCurrentUserRole('Owner');
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const OwnerDashboardScreen(),
              ),
            );
          } else if (role['title'] == 'Admin') {
            context.read<AppProvider>().setCurrentUserRole('Admin');
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const AdminDashboardScreen(),
              ),
            );
          } else if (role['title'] == 'Staff/Worker') {
            context.read<AppProvider>().setCurrentUserRole('Staff/Worker');
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const StaffDashboardScreen(),
              ),
            );
          } else if (role['title'] == 'Seller') {
            context.read<AppProvider>().setCurrentUserRole('Seller');
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const SellerDashboardScreen(),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${role['title']} interface coming soon!'),
                backgroundColor: role['color'],
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                role['color'].withOpacity(0.1),
                role['color'].withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                Text(
                  role['icon'],
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(height: 12),
                
                // Title
                Text(
                  role['title'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: role['color'],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                
                // Subtitle
                Text(
                  role['subtitle'],
                  style: TextStyle(
                    fontSize: 14,
                    color: role['color'].withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                
                // Description
                Text(
                  role['description'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3,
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