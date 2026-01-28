import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../widgets/app_drawer.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedTimeRange = 'This Month';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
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
        title: const Text('Analytics Dashboard'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                _selectedTimeRange = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'This Week', child: Text('This Week')),
              const PopupMenuItem(value: 'This Month', child: Text('This Month')),
              const PopupMenuItem(value: 'This Quarter', child: Text('This Quarter')),
              const PopupMenuItem(value: 'This Year', child: Text('This Year')),
            ],
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_selectedTimeRange),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'analytics'),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1565C0),
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              tabs: const [
                Tab(text: 'Overview'),
                Tab(text: 'Sales'),
                Tab(text: 'Products'),
                Tab(text: 'Tasks'),
                Tab(text: 'Staff'),
                Tab(text: 'Stock'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(),
                _buildSalesTab(),
                _buildProductsTab(),
                _buildTasksTab(),
                _buildStaffTab(),
                _buildStockTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOverviewCards(appProvider),
              const SizedBox(height: 24),
              _buildRevenueChart(appProvider),
              const SizedBox(height: 24),
              _buildModulePerformanceGrid(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOverviewCards(AppProvider appProvider) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildOverviewCard(
          'Total Revenue',
          '₹${appProvider.salesData.fold(0.0, (sum, sale) => sum + sale.totalPrice).toStringAsFixed(0)}',
          Icons.attach_money,
          Colors.green,
        ),
        _buildOverviewCard(
          'Total Products',
          appProvider.productList.length.toString(),
          Icons.inventory,
          Colors.blue,
        ),
        _buildOverviewCard(
          'Active Tasks',
          appProvider.taskList.where((task) => task.status == 'ongoing').length.toString(),
          Icons.work,
          Colors.orange,
        ),
        _buildOverviewCard(
          'Active Staff',
          appProvider.staffList.where((staff) => staff.status == 'Active').length.toString(),
          Icons.people,
          Colors.purple,
        ),
      ],
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueChart(AppProvider appProvider) {
    final monthlyData = _getMonthlyRevenueData(appProvider);
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Revenue Trend',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: monthlyData.map((data) {
                  final height = (data['revenue'] / monthlyData.map((d) => d['revenue']).reduce((a, b) => a > b ? a : b)) * 150;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '₹${data['revenue'].toStringAsFixed(0)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 30,
                        height: height,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1565C0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        data['month'],
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getMonthlyRevenueData(AppProvider appProvider) {
    // Simulate monthly revenue data
    return [
      {'month': 'Jan', 'revenue': 45000},
      {'month': 'Feb', 'revenue': 52000},
      {'month': 'Mar', 'revenue': 48000},
      {'month': 'Apr', 'revenue': 61000},
      {'month': 'May', 'revenue': 55000},
      {'month': 'Jun', 'revenue': 67000},
    ];
  }

  Widget _buildModulePerformanceGrid(AppProvider appProvider) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Module Performance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2,
              children: [
                _buildModuleCard('Sales', '85%', Colors.green),
                _buildModuleCard('Production', '72%', Colors.blue),
                _buildModuleCard('Inventory', '90%', Colors.orange),
                _buildModuleCard('Staff', '88%', Colors.purple),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(String module, String performance, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              module,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              performance,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final salesData = appProvider.salesData;
        final totalRevenue = salesData.fold(0.0, (sum, sale) => sum + sale.totalPrice);
        final totalSales = salesData.length;
        final completedSales = salesData.where((sale) => sale.status == 'completed').length;
        final pendingSales = salesData.where((sale) => sale.status == 'pending').length;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSalesOverviewCards(totalRevenue, totalSales, completedSales, pendingSales),
              const SizedBox(height: 24),
              _buildTopProductsChart(appProvider),
              const SizedBox(height: 24),
              _buildSalesByCustomerType(appProvider),
              const SizedBox(height: 24),
              _buildRecentSalesList(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSalesOverviewCards(double totalRevenue, int totalSales, int completedSales, int pendingSales) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildOverviewCard('Total Revenue', '₹${totalRevenue.toStringAsFixed(0)}', Icons.attach_money, Colors.green),
        _buildOverviewCard('Total Sales', totalSales.toString(), Icons.shopping_cart, Colors.blue),
        _buildOverviewCard('Completed', completedSales.toString(), Icons.check_circle, Colors.green),
        _buildOverviewCard('Pending', pendingSales.toString(), Icons.pending, Colors.orange),
      ],
    );
  }

  Widget _buildTopProductsChart(AppProvider appProvider) {
    final productSales = <String, double>{};
    for (final sale in appProvider.salesData) {
      productSales[sale.productName] = (productSales[sale.productName] ?? 0) + sale.totalPrice;
    }
    
    final sortedProducts = productSales.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Top Selling Products',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...sortedProducts.take(5).map((product) {
              final percentage = (product.value / productSales.values.reduce((a, b) => a + b)) * 100;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(product.key),
                    ),
                    Expanded(
                      flex: 3,
                      child: LinearProgressIndicator(
                        value: percentage / 100,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('₹${product.value.toStringAsFixed(0)}'),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesByCustomerType(AppProvider appProvider) {
    final individualSales = appProvider.salesData.where((sale) => sale.customerType == 'individual').length;
    final companySales = appProvider.salesData.where((sale) => sale.customerType == 'company').length;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sales by Customer Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildCustomerTypeCard('Individual', individualSales, Colors.blue),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildCustomerTypeCard('Company', companySales, Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerTypeCard(String type, int count, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.person, size: 40, color: color),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              type,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentSalesList(AppProvider appProvider) {
    final recentSales = appProvider.salesData.take(5).toList();

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Sales',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...recentSales.map((sale) => ListTile(
              title: Text(sale.productName),
              subtitle: Text('${sale.customerName} - ${sale.customerType}'),
              trailing: Text(
                '₹${sale.totalPrice.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final products = appProvider.productList;
        final availableProducts = products.where((p) => p.status == 'available').length;
        final soldProducts = products.where((p) => p.status == 'sold').length;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProductOverviewCards(products.length, availableProducts, soldProducts),
              const SizedBox(height: 24),
              _buildProductByPurpose(appProvider),
              const SizedBox(height: 24),
              _buildProductByMaterial(appProvider),
              const SizedBox(height: 24),
              _buildProductStatusChart(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductOverviewCards(int total, int available, int sold) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildOverviewCard('Total', total.toString(), Icons.inventory, Colors.blue),
        _buildOverviewCard('Available', available.toString(), Icons.check_circle, Colors.green),
        _buildOverviewCard('Sold', sold.toString(), Icons.shopping_cart, Colors.orange),
      ],
    );
  }

  Widget _buildProductByPurpose(AppProvider appProvider) {
    final purposeCount = <String, int>{};
    for (final product in appProvider.productList) {
      purposeCount[product.purpose] = (purposeCount[product.purpose] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Products by Purpose',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...purposeCount.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(entry.key),
                  ),
                  Expanded(
                    flex: 3,
                    child: LinearProgressIndicator(
                      value: entry.value / purposeCount.values.reduce((a, b) => a + b),
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(entry.value.toString()),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildProductByMaterial(AppProvider appProvider) {
    final materialCount = <String, int>{};
    for (final product in appProvider.productList) {
      materialCount[product.material] = (materialCount[product.material] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Products by Material',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...materialCount.entries.map((entry) => ListTile(
              title: Text(entry.key),
              trailing: Text(
                entry.value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildProductStatusChart(AppProvider appProvider) {
    final statusCount = <String, int>{};
    for (final product in appProvider.productList) {
      statusCount[product.status] = (statusCount[product.status] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Product Status Distribution',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...statusCount.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(entry.key.toUpperCase()),
                  ),
                  Expanded(
                    flex: 3,
                    child: LinearProgressIndicator(
                      value: entry.value / statusCount.values.reduce((a, b) => a + b),
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(entry.value.toString()),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final tasks = appProvider.taskList;
        final ongoingTasks = tasks.where((t) => t.status == 'ongoing').length;
        final completedTasks = tasks.where((t) => t.status == 'completed').length;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTaskOverviewCards(tasks.length, ongoingTasks, completedTasks),
              const SizedBox(height: 24),
              _buildTaskProgressChart(appProvider),
              const SizedBox(height: 24),
              _buildTaskByPurpose(appProvider),
              const SizedBox(height: 24),
              _buildRecentTasksList(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTaskOverviewCards(int total, int ongoing, int completed) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildOverviewCard('Total', total.toString(), Icons.work, Colors.blue),
        _buildOverviewCard('Ongoing', ongoing.toString(), Icons.pending, Colors.orange),
        _buildOverviewCard('Completed', completed.toString(), Icons.check_circle, Colors.green),
      ],
    );
  }

  Widget _buildTaskProgressChart(AppProvider appProvider) {
    final tasks = appProvider.taskList;
    final avgProgress = tasks.isEmpty ? 0 : tasks.map((t) => t.completedPercentage).reduce((a, b) => a + b) / tasks.length;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Average Task Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: avgProgress / 100,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                    ),
                  ),
                  Text(
                    '${avgProgress.toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskByPurpose(AppProvider appProvider) {
    final purposeCount = <String, int>{};
    for (final task in appProvider.taskList) {
      purposeCount[task.purpose] = (purposeCount[task.purpose] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tasks by Purpose',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...purposeCount.entries.map((entry) => ListTile(
              title: Text(entry.key),
              trailing: Text(
                entry.value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentTasksList(AppProvider appProvider) {
    final recentTasks = appProvider.taskList.take(5).toList();

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Tasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...recentTasks.map((task) => ListTile(
              title: Text(task.purpose),
              subtitle: Text('${task.clothType} - ${task.status}'),
              trailing: Text(
                '${task.completedPercentage}%',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildStaffTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final staff = appProvider.staffList;
        final activeStaff = staff.where((s) => s.status == 'Active').length;
        final totalSalary = staff.fold(0.0, (sum, s) => sum + s.salary);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStaffOverviewCards(staff.length, activeStaff, totalSalary),
              const SizedBox(height: 24),
              _buildStaffPerformanceChart(appProvider),
              const SizedBox(height: 24),
              _buildStaffByRole(appProvider),
              const SizedBox(height: 24),
              _buildTopPerformers(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStaffOverviewCards(int total, int active, double totalSalary) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildOverviewCard('Total', total.toString(), Icons.people, Colors.blue),
        _buildOverviewCard('Active', active.toString(), Icons.check_circle, Colors.green),
        _buildOverviewCard('Salary', '₹${totalSalary.toStringAsFixed(0)}', Icons.attach_money, Colors.orange),
      ],
    );
  }

  Widget _buildStaffPerformanceChart(AppProvider appProvider) {
    final staff = appProvider.staffList;
    final avgPerformance = staff.isEmpty ? 0 : staff.map((s) => s.performance).reduce((a, b) => a + b) / staff.length;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Average Staff Performance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: avgPerformance / 100,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                    ),
                  ),
                  Text(
                    '${avgPerformance.toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStaffByRole(AppProvider appProvider) {
    final roleCount = <String, int>{};
    for (final staff in appProvider.staffList) {
      roleCount[staff.role] = (roleCount[staff.role] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Staff by Role',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...roleCount.entries.map((entry) => ListTile(
              title: Text(entry.key),
              trailing: Text(
                entry.value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPerformers(AppProvider appProvider) {
    final topPerformers = appProvider.staffList
      ..sort((a, b) => b.performance.compareTo(a.performance));

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Top Performers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...topPerformers.take(5).map((staff) => ListTile(
              title: Text(staff.name),
              subtitle: Text(staff.role),
              trailing: Text(
                '${staff.performance}%',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildStockTab() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final stock = appProvider.stockList;
        final totalValue = stock.fold(0.0, (sum, s) => sum + s.value);
        final totalQuantity = stock.fold(0.0, (sum, s) => sum + s.quantity);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStockOverviewCards(stock.length, totalQuantity, totalValue),
              const SizedBox(height: 24),
              _buildStockByType(appProvider),
              const SizedBox(height: 24),
              _buildStockValueChart(appProvider),
              const SizedBox(height: 24),
              _buildStockBySupplier(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStockOverviewCards(int total, double totalQuantity, double totalValue) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildOverviewCard('Total Items', total.toString(), Icons.inventory, Colors.blue),
        _buildOverviewCard('Total Quantity', totalQuantity.toStringAsFixed(0), Icons.scale, Colors.green),
        _buildOverviewCard('Total Value', '₹${totalValue.toStringAsFixed(0)}', Icons.attach_money, Colors.orange),
      ],
    );
  }

  Widget _buildStockByType(AppProvider appProvider) {
    final typeCount = <String, int>{};
    for (final stock in appProvider.stockList) {
      typeCount[stock.type] = (typeCount[stock.type] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stock by Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...typeCount.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(entry.key),
                  ),
                  Expanded(
                    flex: 3,
                    child: LinearProgressIndicator(
                      value: entry.value / typeCount.values.reduce((a, b) => a + b),
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1565C0)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(entry.value.toString()),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildStockValueChart(AppProvider appProvider) {
    final stockData = appProvider.stockList.map((stock) => {
      'type': stock.type,
      'value': stock.value,
    }).toList();

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stock Value by Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...stockData.map((data) => ListTile(
              title: Text(data['type'] as String),
              trailing: Text(
                '₹${(data['value'] as double).toStringAsFixed(0)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildStockBySupplier(AppProvider appProvider) {
    final supplierCount = <String, int>{};
    for (final stock in appProvider.stockList) {
      supplierCount[stock.supplier] = (supplierCount[stock.supplier] ?? 0) + 1;
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stock by Supplier',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...supplierCount.entries.map((entry) => ListTile(
              title: Text(entry.key),
              trailing: Text(
                entry.value.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
} 