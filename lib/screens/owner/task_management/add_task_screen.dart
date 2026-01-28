import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/task.dart';
import '../../../models/staff.dart';
import '../../../models/cloth_stock.dart';
import '../../../widgets/app_drawer.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _stockIdController = TextEditingController();
  final _clothTypeController = TextEditingController();
  final _colorController = TextEditingController();
  final _materialController = TextEditingController();
  final _metersController = TextEditingController();
  final _weightController = TextEditingController();
  final _targetProductsController = TextEditingController();
  final _purposeController = TextEditingController();
  final _notesController = TextEditingController();
  
  ClothStock? _selectedStock;
  List<String> _selectedEmployees = [];
  List<Staff> _availableStaff = [];

  final List<String> _purposeOptions = [
    'Pyjamas',
    'Shorts',
    'Shirts',
    'Pants',
    'Dresses',
    'Skirts',
    'Jackets',
    'Blouses',
    'T-shirts',
    'Sarees',
    'Kurtas',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAvailableStaff();
    });
  }

  @override
  void dispose() {
    _stockIdController.dispose();
    _clothTypeController.dispose();
    _colorController.dispose();
    _materialController.dispose();
    _metersController.dispose();
    _weightController.dispose();
    _targetProductsController.dispose();
    _purposeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _loadAvailableStaff() {
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    setState(() {
      _availableStaff = appProvider.staffList.where((staff) => staff.status == 'Active').toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentScreen: 'tasks'),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stock Selection Section
              _buildSectionTitle('Stock Information'),
              const SizedBox(height: 16),
              
              // Stock Selection
              Consumer<AppProvider>(
                builder: (context, appProvider, child) {
                  return DropdownButtonFormField<ClothStock>(
                    value: _selectedStock,
                    decoration: const InputDecoration(
                      labelText: 'Select Stock *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.inventory),
                    ),
                    items: appProvider.stockList.map((stock) {
                      return DropdownMenuItem(
                        value: stock,
                        child: Text('${stock.type} - ${stock.color} (ID: ${stock.id})'),
                      );
                    }).toList(),
                    onChanged: (ClothStock? stock) {
                      setState(() {
                        _selectedStock = stock;
                        if (stock != null) {
                          _stockIdController.text = stock.id;
                          _clothTypeController.text = stock.type;
                          _colorController.text = stock.color;
                          _materialController.text = stock.materialType;
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a stock';
                      }
                      return null;
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
              
              // Stock Details (Read-only)
              if (_selectedStock != null) ...[
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _clothTypeController,
                        enabled: false,
                        decoration: const InputDecoration(
                          labelText: 'Cloth Type',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.category),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _colorController,
                        enabled: false,
                        decoration: const InputDecoration(
                          labelText: 'Color',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.palette),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _materialController,
                  enabled: false,
                  decoration: const InputDecoration(
                    labelText: 'Material',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.texture),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              
              // Task Details Section
              _buildSectionTitle('Task Details'),
              const SizedBox(height: 16),
              
              // Purpose
              DropdownButtonFormField<String>(
                value: _purposeController.text.isEmpty ? null : _purposeController.text,
                decoration: const InputDecoration(
                  labelText: 'Purpose *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),
                items: _purposeOptions.map((purpose) {
                  return DropdownMenuItem(
                    value: purpose,
                    child: Text(purpose),
                  );
                }).toList(),
                onChanged: (String? purpose) {
                  setState(() {
                    _purposeController.text = purpose ?? '';
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select purpose';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Target Products
              TextFormField(
                controller: _targetProductsController,
                decoration: const InputDecoration(
                  labelText: 'Target Products (number) *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.flag),
                  hintText: 'e.g., 100',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter target products';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Material Usage
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _metersController,
                      decoration: const InputDecoration(
                        labelText: 'Meters Used *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.straighten),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter meters used';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      decoration: const InputDecoration(
                        labelText: 'Weight Used (kg) *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.monitor_weight),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter weight used';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Employee Assignment Section
              _buildSectionTitle('Employee Assignment'),
              const SizedBox(height: 16),
              
              // Employee Selection
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Employees *',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Choose employees who will work on this task:',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _availableStaff.map((staff) {
                        final isSelected = _selectedEmployees.contains(staff.id);
                        return FilterChip(
                          label: Text(staff.name),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedEmployees.add(staff.id);
                              } else {
                                _selectedEmployees.remove(staff.id);
                              }
                            });
                          },
                          selectedColor: const Color(0xFF1565C0),
                          checkmarkColor: Colors.white,
                          backgroundColor: Colors.grey[200],
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey[700],
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Notes Section
              _buildSectionTitle('Additional Information'),
              const SizedBox(height: 16),
              
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.note),
                  hintText: 'Add any additional notes about this task...',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),
              
              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Create Task',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1565C0),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedEmployees.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one employee'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (_selectedStock == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a stock'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Create new task
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        stockId: _selectedStock!.id,
        clothType: _selectedStock!.type,
        color: _selectedStock!.color,
        material: _selectedStock!.materialType,
        metersUsed: double.parse(_metersController.text),
        weightUsed: double.parse(_weightController.text),
        targetProducts: int.parse(_targetProductsController.text),
        purpose: _purposeController.text,
        assignedEmployees: _selectedEmployees,
        startDate: DateTime.now(),
        status: 'ongoing',
        completedPercentage: 0,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      );

      // Add to provider
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      appProvider.addTask(newTask);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task created successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back
      Navigator.pop(context);
    }
  }
} 