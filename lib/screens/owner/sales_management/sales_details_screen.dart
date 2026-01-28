import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/sales_data.dart';
import '../../../models/product.dart';

class SalesDetailsScreen extends StatelessWidget {
  final SalesData sale;

  const SalesDetailsScreen({
    super.key,
    required this.sale,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sale Details'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sale Status Card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _getSalesStatusColor(sale.status),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        sale.status.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Sale ID: ${sale.id}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Product Information
            _buildSectionCard(
              'Product Information',
              Icons.inventory,
              [
                _buildInfoRow('Product Name', sale.productName),
                _buildInfoRow('Product ID', sale.productId),
                _buildInfoRow('Quantity Sold', '${sale.quantity} units'),
                _buildInfoRow('Price per Unit', '₹${sale.pricePerUnit.toStringAsFixed(2)}'),
                _buildInfoRow('Total Price', '₹${sale.totalPrice.toStringAsFixed(2)}'),
              ],
            ),
            const SizedBox(height: 16),

            // Customer Information
            _buildSectionCard(
              'Customer Information',
              Icons.person,
              [
                _buildInfoRow('Customer Name', sale.customerName),
                _buildInfoRow('Customer Type', sale.customerType),
                if (sale.deliveryAddress != null)
                  _buildInfoRow('Delivery Address', sale.deliveryAddress!),
              ],
            ),
            const SizedBox(height: 16),

            // Sale Information
            _buildSectionCard(
              'Sale Information',
              Icons.shopping_cart,
              [
                _buildInfoRow('Sale Date', 
                  '${sale.saleDate.day}/${sale.saleDate.month}/${sale.saleDate.year}'),
                _buildInfoRow('Sale Time', 
                  '${sale.saleDate.hour.toString().padLeft(2, '0')}:${sale.saleDate.minute.toString().padLeft(2, '0')}'),
                if (sale.paymentMethod != null)
                  _buildInfoRow('Payment Method', sale.paymentMethod!),
                _buildInfoRow('Status', sale.status),
              ],
            ),
            const SizedBox(height: 16),

            // Notes Section
            if (sale.notes != null && sale.notes!.isNotEmpty)
              _buildSectionCard(
                'Notes',
                Icons.note,
                [
                  _buildInfoRow('Additional Notes', sale.notes!),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF1565C0),
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1565C0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getSalesStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
} 