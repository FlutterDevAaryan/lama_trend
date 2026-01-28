import 'package:flutter/material.dart';
import '../../../models/leave_request.dart';

class AdminLeaveDetailsScreen extends StatelessWidget {
  final LeaveRequest leaveRequest;

  const AdminLeaveDetailsScreen({
    Key? key,
    required this.leaveRequest,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Details'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            _buildStatusCard(),
            const SizedBox(height: 16),
            
            // Employee Information
            _buildSectionCard(
              'Employee Information',
              [
                _buildInfoRow('Name', leaveRequest.employeeName),
                _buildInfoRow('Employee ID', leaveRequest.employeeId),
              ],
            ),
            const SizedBox(height: 16),
            
            // Leave Information
            _buildSectionCard(
              'Leave Information',
              [
                _buildInfoRow('Leave Type', leaveRequest.leaveTypeDisplay),
                _buildInfoRow('Start Date', _formatDate(leaveRequest.startDate)),
                _buildInfoRow('End Date', _formatDate(leaveRequest.endDate)),
                _buildInfoRow('Number of Days', '${leaveRequest.numberOfDays} days'),
                _buildInfoRow('Reason', leaveRequest.reason),
              ],
            ),
            const SizedBox(height: 16),
            
            // Application Details
            _buildSectionCard(
              'Application Details',
              [
                _buildInfoRow('Applied Date', _formatDate(leaveRequest.appliedDate)),
                _buildInfoRow('Status', leaveRequest.statusDisplay),
              ],
            ),
            
            // Approval Details (if approved/rejected)
            if (leaveRequest.status != 'pending') ...[
              const SizedBox(height: 16),
              _buildSectionCard(
                'Approval Details',
                [
                  _buildInfoRow('Approved By', leaveRequest.approvedBy ?? 'N/A'),
                  _buildInfoRow('Approval Date', 
                      leaveRequest.approvedDate != null 
                          ? _formatDate(leaveRequest.approvedDate!)
                          : 'N/A'),
                  if (leaveRequest.notes != null)
                    _buildInfoRow('Notes', leaveRequest.notes!),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    Color statusColor;
    IconData statusIcon;
    
    switch (leaveRequest.status) {
      case 'pending':
        statusColor = Colors.orange;
        statusIcon = Icons.pending;
        break;
      case 'approved':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help;
    }

    return Card(
      color: statusColor.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              statusIcon,
              color: statusColor,
              size: 48,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status: ${leaveRequest.statusDisplay}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    leaveRequest.leaveTypeDisplay,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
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

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

