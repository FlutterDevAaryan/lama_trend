import 'package:flutter/material.dart';
import '../models/staff.dart';
import '../models/cloth_stock.dart';
import '../models/wastage.dart';
import '../models/sales_data.dart';
import '../models/task.dart';
import '../models/product.dart';
import '../models/leave_request.dart';

class AppProvider extends ChangeNotifier {
  // Sample data
  List<Staff> _staffList = [];
  List<ClothStock> _stockList = [];
  List<Wastage> _wastageList = [];
  List<SalesData> _salesData = [];
  List<Task> _taskList = [];
  List<Product> _productList = [];
  List<LeaveRequest> _leaveRequests = [];
  String _currentUserRole = '';

  // Getters
  List<Staff> get staffList => _staffList;
  List<ClothStock> get stockList => _stockList;
  List<Wastage> get wastageList => _wastageList;
  List<SalesData> get salesData => _salesData;
  List<SalesData> get salesList => _salesData; // Alias for sales management
  List<Task> get taskList => _taskList;
  List<Product> get productList => _productList;
  List<LeaveRequest> get leaveRequests => _leaveRequests;
  String get currentUserRole => _currentUserRole;

  // Dashboard analytics
  double get totalStockValue => _stockList.fold(0, (sum, stock) => sum + stock.value);
  double get monthlySales => 185000;
  double get netProfit => 45000;

  int get clothLotsInStock => _stockList.length;
  int get productsReady => _productList.where((product) => product.status == 'available').length;
  int get productionBatches => 12;
  int get workersActive => _staffList.where((staff) => staff.status == 'Active').length;
  int get totalPresentEmployee => _staffList.where((staff) => staff.status == 'Active').length;
  int get ongoingTasks => _taskList.where((task) => task.status == 'ongoing').length;
  int get completedTasks => _taskList.where((task) => task.status == 'completed').length;

  AppProvider() {
    _initializeSampleData();
  }

  void setCurrentUserRole(String role) {
    _currentUserRole = role;
    notifyListeners();
  }

  void _initializeSampleData() {
    // Sample Staff Data
    _staffList = [
      Staff(
        id: '1',
        name: 'Rajesh Kumar',
        role: 'Worker',
        phone: '+91 98765 43210',
        address: 'Mumbai, Maharashtra',
        salary: 15000,
        performance: 92,
        status: 'Active',
        skills: 'Cutting, Stitching, Quality Control',
        joinDate: DateTime(2023, 1, 15),
      ),
      Staff(
        id: '2',
        name: 'Priya Sharma',
        role: 'Seller',
        phone: '+91 98765 43211',
        address: 'Delhi, NCR',
        salary: 18000,
        performance: 87,
        status: 'Active',
        skills: 'Sales, Customer Relations, Inventory',
        joinDate: DateTime(2023, 2, 10),
      ),
      Staff(
        id: '3',
        name: 'Amit Patel',
        role: 'Supervisor',
        phone: '+91 98765 43212',
        address: 'Ahmedabad, Gujarat',
        salary: 25000,
        performance: 95,
        status: 'Active',
        skills: 'Production Management, Quality Control',
        joinDate: DateTime(2022, 11, 5),
      ),
      Staff(
        id: '4',
        name: 'Sneha Reddy',
        role: 'Worker',
        phone: '+91 98765 43213',
        address: 'Hyderabad, Telangana',
        salary: 14000,
        performance: 89,
        status: 'Active',
        skills: 'Dyeing, Finishing',
        joinDate: DateTime(2023, 3, 20),
      ),
      Staff(
        id: '5',
        name: 'Vikram Singh',
        role: 'Manager',
        phone: '+91 98765 43214',
        address: 'Pune, Maharashtra',
        salary: 35000,
        performance: 91,
        status: 'Active',
        skills: 'Operations, Team Management, Analytics',
        joinDate: DateTime(2022, 8, 15),
      ),
    ];

    // Sample Stock Data
    _stockList = [
      ClothStock(
        id: '1',
        type: 'Cotton',
        color: 'White',
        quantity: 450,
        value: 15000,
        supplier: 'ABC Textiles',
        qualityGrade: 'A',
        materialType: 'Cotton',
        materialGrade: 'Premium',
        weight: 225.0,
        storageLocation: 'Warehouse A',
        purchaseDate: DateTime(2024, 1, 10),
        status: 'Available',
      ),
      ClothStock(
        id: '2',
        type: 'Silk',
        color: 'Blue',
        quantity: 200,
        value: 25000,
        materialType: 'Silk',
        materialGrade: 'Premium',
        supplier: 'XYZ Fabrics',
        qualityGrade: 'Premium',
        weight: 100.0,
        storageLocation: 'Warehouse B',
        purchaseDate: DateTime(2024, 1, 15),
        status: 'Available',
      ),
      ClothStock(
        id: '3',
        type: 'Linen',
        color: 'Beige',
        quantity: 300,
        value: 18000,
        materialType: 'Linen',
        materialGrade: 'Premium',
        supplier: 'DEF Mills',
        qualityGrade: 'A',
        weight: 150.0,
        storageLocation: 'Warehouse A',
        purchaseDate: DateTime(2024, 1, 20),
        status: 'Available',
      ),
      ClothStock(
        id: '4',
        type: 'Polyester',
        color: 'Black',
        quantity: 500,
        value: 12000,
        materialType: 'Polyester',
        materialGrade: 'Premium',
        supplier: 'GHI Industries',
        qualityGrade: 'B',
        weight: 250.0,
        storageLocation: 'Warehouse C',
        purchaseDate: DateTime(2024, 1, 25),
        status: 'Available',
      ),
      ClothStock(
        id: '5',
        type: 'Wool',
        color: 'Gray',
        quantity: 150,
        value: 30000,
        materialType: 'Wool',
        materialGrade: 'Premium',
        supplier: 'JKL Wool Mills',
        qualityGrade: 'Premium',
        weight: 75.0,
        storageLocation: 'Warehouse B',
        purchaseDate: DateTime(2024, 1, 30),
        status: 'Available',
      ),
    ];

    // Sample Wastage Data
    _wastageList = [
      Wastage(
        id: '1',
        clothType: 'Cotton',
        clothColor: 'White',
        quantity: 5.5,
        reason: 'Cutting Waste',
        estimatedLoss: 183.33,
        recoveryValue: 50.0,
        workerName: 'Rajesh Kumar',
        date: DateTime.now(),
        status: 'Recorded',
      ),
      Wastage(
        id: '2',
        clothType: 'Silk',
        clothColor: 'Blue',
        quantity: 2.0,
        reason: 'Defect',
        estimatedLoss: 250.0,
        recoveryValue: 0.0,
        workerName: 'Amit Patel',
        date: DateTime.now().subtract(const Duration(days: 1)),
        status: 'Recorded',
      ),
    ];

    // Sample Sales Data
    _salesData = [
      SalesData(
        id: '1',
        sales: 40000.0,
        purchase: 0.0,
        productId: '1',
        productName: 'Cotton Pyjamas Set',
        customerName: 'Rajesh Textiles',
        customerType: 'company',
        quantity: 50,
        pricePerUnit: 800.0,
        totalPrice: 40000.0,
        saleDate: DateTime.now().subtract(const Duration(days: 5)),
        status: 'completed',
        notes: 'Bulk order for retail store',
        paymentMethod: 'bank_transfer',
        deliveryAddress: 'Mumbai, Maharashtra',
      ),
      SalesData(
        id: '2',
        sales: 2400.0,
        purchase: 0.0,
        productId: '2',
        productName: 'Silk Shirts Collection',
        customerName: 'Priya Sharma',
        customerType: 'individual',
        quantity: 2,
        pricePerUnit: 1200.0,
        totalPrice: 2400.0,
        saleDate: DateTime.now().subtract(const Duration(days: 2)),
        status: 'completed',
        notes: 'Personal order',
        paymentMethod: 'upi',
        deliveryAddress: 'Delhi, NCR',
      ),
      SalesData(
        id: '3',
        sales: 18000.0,
        purchase: 0.0,
        productId: '3',
        productName: 'Linen Shorts',
        customerName: 'Fashion Hub',
        customerType: 'company',
        quantity: 30,
        pricePerUnit: 600.0,
        totalPrice: 18000.0,
        saleDate: DateTime.now().subtract(const Duration(days: 1)),
        status: 'pending',
        notes: 'Wholesale order',
        paymentMethod: 'card',
        deliveryAddress: 'Bangalore, Karnataka',
      ),
    ];

    // Sample Task Data
    _taskList = [
      Task(
        id: '1',
        stockId: '1',
        clothType: 'Cotton',
        color: 'White',
        material: 'Cotton',
        metersUsed: 50.0,
        weightUsed: 25.0,
        targetProducts: 100,
        purpose: 'Pyjamas',
        assignedEmployees: ['1', '3'],
        startDate: DateTime.now().subtract(const Duration(days: 2)),
        status: 'ongoing',
        completedPercentage: 65,
        notes: 'Production in progress',
      ),
      Task(
        id: '2',
        stockId: '2',
        clothType: 'Silk',
        color: 'Blue',
        material: 'Silk',
        metersUsed: 30.0,
        weightUsed: 15.0,
        targetProducts: 50,
        purpose: 'Shirts',
        assignedEmployees: ['2', '4'],
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        status: 'ongoing',
        completedPercentage: 40,
        notes: 'Quality check in progress',
      ),
      Task(
        id: '3',
        stockId: '3',
        clothType: 'Linen',
        color: 'Beige',
        material: 'Linen',
        metersUsed: 40.0,
        weightUsed: 20.0,
        targetProducts: 80,
        purpose: 'Shorts',
        assignedEmployees: ['1', '5'],
        startDate: DateTime.now().subtract(const Duration(days: 1)),
        status: 'ongoing',
        completedPercentage: 25,
        notes: 'Cutting phase completed',
      ),
    ];

    // Sample Product Data
    _productList = [
      Product(
        id: '1',
        name: 'Cotton Pyjamas Set',
        clothType: 'Cotton',
        color: 'White',
        material: 'Cotton',
        quantity: 200,
        weight: 50.0,
        purpose: 'Pyjamas',
        productionDate: DateTime.now().subtract(const Duration(days: 5)),
        status: 'available',
        notes: 'Comfortable cotton pyjamas for daily wear',
      ),
      Product(
        id: '2',
        name: 'Silk Shirts Collection',
        clothType: 'Silk',
        color: 'Blue',
        material: 'Silk',
        quantity: 150,
        weight: 30.0,
        purpose: 'Shirts',
        productionDate: DateTime.now().subtract(const Duration(days: 3)),
        status: 'available',
        notes: 'Premium silk shirts for formal occasions',
      ),
      Product(
        id: '3',
        name: 'Linen Shorts',
        clothType: 'Linen',
        color: 'Beige',
        material: 'Linen',
        quantity: 180,
        weight: 40.0,
        purpose: 'Shorts',
        productionDate: DateTime.now().subtract(const Duration(days: 2)),
        status: 'available',
        notes: 'Comfortable linen shorts for casual wear',
      ),
      Product(
        id: '4',
        name: 'Polyester T-Shirts',
        clothType: 'Polyester',
        color: 'Black',
        material: 'Polyester',
        quantity: 300,
        weight: 75.0,
        purpose: 'T-Shirts',
        productionDate: DateTime.now().subtract(const Duration(days: 1)),
        status: 'available',
        notes: 'Durable polyester t-shirts for everyday use',
      ),
    ];

    // Sample Leave Request Data
    _leaveRequests = [
      LeaveRequest(
        id: '1',
        employeeId: '1',
        employeeName: 'Rajesh Kumar',
        leaveType: 'sick',
        startDate: DateTime.now().add(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 3)),
        reason: 'Not feeling well, need rest',
        status: 'pending',
        appliedDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      LeaveRequest(
        id: '2',
        employeeId: '2',
        employeeName: 'Priya Sharma',
        leaveType: 'casual',
        startDate: DateTime.now().add(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 5)),
        reason: 'Personal work',
        status: 'approved',
        appliedDate: DateTime.now().subtract(const Duration(days: 1)),
        approvedBy: 'Owner',
        approvedDate: DateTime.now().subtract(const Duration(hours: 12)),
        notes: 'Approved for personal work',
      ),
      LeaveRequest(
        id: '3',
        employeeId: '4',
        employeeName: 'Sneha Reddy',
        leaveType: 'annual',
        startDate: DateTime.now().add(const Duration(days: 10)),
        endDate: DateTime.now().add(const Duration(days: 15)),
        reason: 'Family vacation',
        status: 'pending',
        appliedDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      LeaveRequest(
        id: '4',
        employeeId: '1',
        employeeName: 'Rajesh Kumar',
        leaveType: 'casual',
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        endDate: DateTime.now().subtract(const Duration(days: 5)),
        reason: 'Doctor appointment',
        status: 'approved',
        appliedDate: DateTime.now().subtract(const Duration(days: 6)),
        approvedBy: 'Admin',
        approvedDate: DateTime.now().subtract(const Duration(days: 5)),
        notes: 'Approved for medical appointment',
      ),
    ];
  }

  // Staff Management
  void addStaff(Staff staff) {
    _staffList.add(staff);
    notifyListeners();
  }

  void updateStaff(Staff staff) {
    final index = _staffList.indexWhere((s) => s.id == staff.id);
    if (index != -1) {
      _staffList[index] = staff;
      notifyListeners();
    }
  }

  void deleteStaff(String id) {
    _staffList.removeWhere((staff) => staff.id == id);
    notifyListeners();
  }

  // Stock Management
  void addStock(ClothStock stock) {
    _stockList.add(stock);
    notifyListeners();
  }

  void updateStock(ClothStock stock) {
    final index = _stockList.indexWhere((s) => s.id == stock.id);
    if (index != -1) {
      _stockList[index] = stock;
      notifyListeners();
    }
  }

  void deleteStock(String id) {
    _stockList.removeWhere((stock) => stock.id == id);
    notifyListeners();
  }

  // Wastage Management
  void addWastage(Wastage wastage) {
    _wastageList.add(wastage);
    notifyListeners();
  }

  void updateWastage(Wastage wastage) {
    final index = _wastageList.indexWhere((w) => w.id == wastage.id);
    if (index != -1) {
      _wastageList[index] = wastage;
      notifyListeners();
    }
  }

  void deleteWastage(String id) {
    _wastageList.removeWhere((wastage) => wastage.id == id);
    notifyListeners();
  }

  // Task Management
  void addTask(Task task) {
    _taskList.add(task);
    notifyListeners();
  }

  void updateTask(Task task) {
    final index = _taskList.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _taskList[index] = task;
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _taskList.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void updateTaskProgress(String taskId, int completedPercentage) {
    final index = _taskList.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      final task = _taskList[index];
      final updatedTask = task.copyWith(
        completedPercentage: completedPercentage,
        status: completedPercentage >= 100 ? 'completed' : 'ongoing',
        endDate: completedPercentage >= 100 ? DateTime.now() : null,
      );
      _taskList[index] = updatedTask;
      notifyListeners();
    }
  }

  // Product Management
  void addProduct(Product product) {
    _productList.add(product);
    notifyListeners();
  }

  void updateProduct(Product product) {
    final index = _productList.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _productList[index] = product;
      notifyListeners();
    }
  }

  void deleteProduct(String id) {
    _productList.removeWhere((product) => product.id == id);
    notifyListeners();
  }

  // Sales Management
  void addSale(SalesData sale) {
    _salesData.add(sale);
    notifyListeners();
  }

  void updateSale(SalesData sale) {
    final index = _salesData.indexWhere((s) => s.id == sale.id);
    if (index != -1) {
      _salesData[index] = sale;
      notifyListeners();
    }
  }

  void deleteSale(String id) {
    _salesData.removeWhere((sale) => sale.id == id);
    notifyListeners();
  }

  // Leave Management
  void addLeaveRequest(LeaveRequest leaveRequest) {
    _leaveRequests.add(leaveRequest);
    notifyListeners();
  }

  void updateLeaveRequest(LeaveRequest leaveRequest) {
    final index = _leaveRequests.indexWhere((l) => l.id == leaveRequest.id);
    if (index != -1) {
      _leaveRequests[index] = leaveRequest;
      notifyListeners();
    }
  }

  void deleteLeaveRequest(String id) {
    _leaveRequests.removeWhere((leaveRequest) => leaveRequest.id == id);
    notifyListeners();
  }

  void approveLeaveRequest(String id, String approvedBy, String? notes) {
    final index = _leaveRequests.indexWhere((l) => l.id == id);
    if (index != -1) {
      final leaveRequest = _leaveRequests[index];
      final updatedLeaveRequest = leaveRequest.copyWith(
        status: 'approved',
        approvedBy: approvedBy,
        approvedDate: DateTime.now(),
        notes: notes,
      );
      _leaveRequests[index] = updatedLeaveRequest;
      notifyListeners();
    }
  }

  void rejectLeaveRequest(String id, String approvedBy, String? notes) {
    final index = _leaveRequests.indexWhere((l) => l.id == id);
    if (index != -1) {
      final leaveRequest = _leaveRequests[index];
      final updatedLeaveRequest = leaveRequest.copyWith(
        status: 'rejected',
        approvedBy: approvedBy,
        approvedDate: DateTime.now(),
        notes: notes,
      );
      _leaveRequests[index] = updatedLeaveRequest;
      notifyListeners();
    }
  }

  List<LeaveRequest> getLeaveRequestsByEmployee(String employeeId) {
    return _leaveRequests.where((l) => l.employeeId == employeeId).toList();
  }

  List<LeaveRequest> getPendingLeaveRequests() {
    return _leaveRequests.where((l) => l.status == 'pending').toList();
  }
} 