import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/app_provider.dart';
import '../../widgets/app_drawer.dart';
import 'people_management/people_screen.dart';
import 'stock_management/stock_screen.dart';
import 'wastage_management/wastage_screen.dart';

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key});

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Owner Dashboard'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentScreen: 'dashboard'),
      body: _buildBody(),
    );
  }



  Widget _buildBody() {
    return _buildDashboard();
  }

  Widget _buildDashboard() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1565C0), Color(0xFF1976D2)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome back, Owner!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Here\'s your business overview for ${DateTime.now().month}/${DateTime.now().year}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Analytics Cards
              const Text(
                'This Month Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildAnalyticsCards(appProvider),
              const SizedBox(height: 24),

              // Quick Stats
              const Text(
                'Quick Stats',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildQuickStats(appProvider),
              const SizedBox(height: 24),

              // Charts Section
              const Text(
                'Analytics',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildCharts(appProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnalyticsCards(AppProvider appProvider) {
    final cards = [
      {
        'title': 'Total Stock Value',
        'value': '₹${appProvider.totalStockValue.toStringAsFixed(0)}',
        'icon': Icons.inventory,
        'color': const Color(0xFF1565C0),
        'trend': '+12%',
        'trendUp': true,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
      {
        'title': 'Monthly Sales',
        'value': '₹${appProvider.monthlySales.toStringAsFixed(0)}',
        'icon': Icons.trending_up,
        'color': const Color(0xFF388E3C),
        'trend': '+8%',
        'trendUp': true,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
      {
        'title': 'Net Profit',
        'value': '₹${appProvider.netProfit.toStringAsFixed(0)}',
        'icon': Icons.account_balance_wallet,
        'color': const Color(0xFFF57C00),
        'trend': '+15%',
        'trendUp': true,
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return _buildAnalyticsCard(card);
      },
    );
  }

  Widget _buildAnalyticsCard(Map<String, dynamic> card) {
    return InkWell(
      onTap: card['onTap'],
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: card['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      card['icon'],
                      color: card['color'],
                      size: 24,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        card['trendUp'] ? Icons.trending_up : Icons.trending_down,
                        color: card['trendUp'] ? Colors.green : Colors.red,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        card['trend'],
                        style: TextStyle(
                          color: card['trendUp'] ? Colors.green : Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Text(
                card['value'],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                card['title'],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(AppProvider appProvider) {
    final stats = [
      {
        'title': 'Cloth Lots in Stock',
        'value': appProvider.clothLotsInStock.toString(),
        'icon': Icons.inventory_2,
        'color': const Color(0xFF1565C0),
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
      {
        'title': 'Products Ready',
        'value': appProvider.productsReady.toString(),
        'icon': Icons.check_circle,
        'color': const Color(0xFF388E3C),
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
      {
        'title': 'Production Batches',
        'value': appProvider.productionBatches.toString(),
        'icon': Icons.factory,
        'color': const Color(0xFFF57C00),
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StockScreen())),
      },
      {
        'title': 'Present Employee',
        'value': appProvider.totalPresentEmployee.toString(),
        'icon': Icons.people,
        'color': const Color(0xFF7B1FA2),
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PeopleScreen())),
      },
      {
        'title': 'Ongoing Tasks',
        'value': appProvider.ongoingTasks.toString(),
        'icon': Icons.assignment,
        'color': const Color(0xFFD32F2F),
        'onTap': () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WastageScreen())),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.2,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return InkWell(
          onTap: stat['onTap'] as VoidCallback?,
          borderRadius: BorderRadius.circular(12),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: stat['color'] as Color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      stat['icon'] as IconData?,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          stat['value'] as String,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1),
                        Text(
                          stat['title'] as String,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCharts(AppProvider appProvider) {
    return Column(
      children: [
        // Sales vs Purchase Chart
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sales vs Purchase (Last 6 Months)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '₹${(value / 1000).toInt()}K',
                                style: const TextStyle(fontSize: 10),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                              if (value.toInt() >= 0 && value.toInt() < months.length) {
                                return Text(
                                  months[value.toInt()],
                                  style: const TextStyle(fontSize: 10),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: appProvider.salesData.asMap().entries.map((entry) {
                            return FlSpot(entry.key.toDouble(), entry.value.sales);
                          }).toList(),
                          isCurved: true,
                          color: const Color(0xFF388E3C),
                          barWidth: 3,
                          dotData: FlDotData(show: true),
                        ),
                        LineChartBarData(
                          spots: appProvider.salesData.asMap().entries.map((entry) {
                            return FlSpot(entry.key.toDouble(), entry.value.purchase);
                          }).toList(),
                          isCurved: true,
                          color: const Color(0xFF1565C0),
                          barWidth: 3,
                          dotData: FlDotData(show: true),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFF388E3C),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text('Sales'),
                    const SizedBox(width: 24),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1565C0),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text('Purchase'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Stock Levels Pie Chart
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stock Levels by Type',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(
                          value: 30,
                          title: 'Cotton\n30%',
                          color: const Color(0xFF1565C0),
                          radius: 60,
                          titleStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          value: 25,
                          title: 'Silk\n25%',
                          color: const Color(0xFF388E3C),
                          radius: 60,
                          titleStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          value: 20,
                          title: 'Linen\n20%',
                          color: const Color(0xFFF57C00),
                          radius: 60,
                          titleStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          value: 15,
                          title: 'Polyester\n15%',
                          color: const Color(0xFF7B1FA2),
                          radius: 60,
                          titleStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          value: 10,
                          title: 'Wool\n10%',
                          color: const Color(0xFFD32F2F),
                          radius: 60,
                          titleStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                      centerSpaceRadius: 40,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


} 