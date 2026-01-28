import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/leave_request.dart';
import '../../../widgets/app_drawer.dart';
import 'leave_details_screen.dart';
import 'apply_leave_screen.dart';

class SellerLeaveScreen extends StatefulWidget {
  const SellerLeaveScreen({Key? key}) : super(key: key);

  @override
  State<SellerLeaveScreen> createState() => _SellerLeaveScreenState();
}

class _SellerLeaveScreenState extends State<SellerLeaveScreen> {
  String _selectedFilter = 'All';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Leave Requests'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showApplyLeaveScreen(),
            tooltip: 'Apply for Leave',
          ),
        ],
      ),
      drawer: const AppDrawer(currentScreen: 'Leave Management'),
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          // For demo purposes, we'll show leave requests for seller ID '2'
          final myLeaveRequests = appProvider.getLeaveRequestsByEmployee('2');
          final filteredRequests = _getFilteredRequests(myLeaveRequests);
          
          return Column(
            children: [
              // Overview Cards
              _buildOverviewCards(myLeaveRequests),
              
              // Search and Filters
              _buildSearchAndFilters(),
              
              // Leave Requests List
              Expanded(
                child: filteredRequests.isEmpty
                    ? const Center(
                        child: Text(
                          'No leave requests found',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredRequests.length,
                        itemBuilder: (context, index) {
                          return _buildLeaveRequestCard(
                            context,
                            filteredRequests[index],
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOverviewCards(List<LeaveRequest> leaveRequests) {
    final totalRequests = leaveRequests.length;
    final pendingRequests = leaveRequests.where((l) => l.status == 'pending').length;
    final approvedRequests = leaveRequests.where((l) => l.status == 'approved').length;
    final rejectedRequests = leaveRequests.where((l) => l.status == 'rejected').length;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildOverviewCard(
              'Total Requests',
              totalRequests.toString(),
              Icons.list_alt,
              Colors.purple,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildOverviewCard(
              'Pending',
              pendingRequests.toString(),
              Icons.pending,
              Colors.orange,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildOverviewCard(
              'Approved',
              approvedRequests.toString(),
              Icons.check_circle,
              Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildOverviewCard(
              'Rejected',
              rejectedRequests.toString(),
              Icons.cancel,
              Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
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

  Widget _buildSearchAndFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Search Bar
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search by leave type or reason...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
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
                _buildFilterChip('All'),
                _buildFilterChip('Pending'),
                _buildFilterChip('Approved'),
                _buildFilterChip('Rejected'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String filter) {
    final isSelected = _selectedFilter == filter;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(filter),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = filter;
          });
        },
        selectedColor: Colors.purple.withOpacity(0.2),
        checkmarkColor: Colors.purple,
      ),
    );
  }

  List<LeaveRequest> _getFilteredRequests(List<LeaveRequest> requests) {
    var filtered = requests;

    // Apply status filter
    if (_selectedFilter != 'All') {
      filtered = filtered.where((l) => l.status == _selectedFilter.toLowerCase()).toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((l) =>
          l.leaveType.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          l.reason.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    return filtered;
  }

  Widget _buildLeaveRequestCard(
    BuildContext context,
    LeaveRequest leaveRequest,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(leaveRequest.status),
          child: Icon(
            _getStatusIcon(leaveRequest.status),
            color: Colors.white,
          ),
        ),
        title: Text(
          leaveRequest.leaveTypeDisplay,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${leaveRequest.numberOfDays} days'),
            Text(
              '${_formatDate(leaveRequest.startDate)} - ${_formatDate(leaveRequest.endDate)}',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'Status: ${leaveRequest.statusDisplay}',
              style: TextStyle(
                color: _getStatusColor(leaveRequest.status),
                fontWeight: FontWeight.bold,
              ),
            ),
            if (leaveRequest.notes != null)
              Text(
                'Notes: ${leaveRequest.notes}',
                style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
              ),
          ],
        ),
        onTap: () => _showLeaveDetails(leaveRequest),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.pending;
      case 'approved':
        return Icons.check;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showLeaveDetails(LeaveRequest leaveRequest) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SellerLeaveDetailsScreen(leaveRequest: leaveRequest),
      ),
    );
  }

  void _showApplyLeaveScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SellerApplyLeaveScreen(),
      ),
    );
  }
}

