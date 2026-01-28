import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import '../../../providers/app_provider.dart';
import '../../../models/cloth_stock.dart';
import '../../../widgets/app_drawer.dart';

class AddStockScreen extends StatefulWidget {
  const AddStockScreen({super.key});

  @override
  State<AddStockScreen> createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _typeController = TextEditingController();
  final _colorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _valueController = TextEditingController();
  final _supplierController = TextEditingController();
  final _locationController = TextEditingController();
  final _materialTypeController = TextEditingController();
  final _weightController = TextEditingController();
  
  String _selectedQuality = 'A';
  String _selectedGrade = 'Premium';
  List<File> _selectedImages = [];
  List<File> _selectedVideos = [];
  List<VideoPlayerController> _videoControllers = [];
  
  // Initialize image pickers with error handling
  late final ImagePicker _imagePicker;
  late final ImagePicker _videoPicker;
  bool _imagePickerAvailable = true;

  final List<String> _qualityGrades = ['Premium', 'A', 'B', 'C'];
  final List<String> _materialGrades = ['Premium', 'Grade A', 'Grade B', 'Grade C', 'Standard'];

  @override
  void initState() {
    super.initState();
    try {
      _imagePicker = ImagePicker();
      _videoPicker = ImagePicker();
    } catch (e) {
      _imagePickerAvailable = false;
      print('Image picker not available: $e');
    }
  }

  @override
  void dispose() {
    _typeController.dispose();
    _colorController.dispose();
    _quantityController.dispose();
    _valueController.dispose();
    _supplierController.dispose();
    _locationController.dispose();
    _materialTypeController.dispose();
    _weightController.dispose();
    
    // Dispose video controllers
    for (var controller in _videoControllers) {
      controller.pause();
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Stock'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(currentScreen: 'stock'),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Media Section
              _buildMediaSection(),
              const SizedBox(height: 24),
              
              // Basic Information Section
              _buildSectionTitle('Basic Information'),
              const SizedBox(height: 16),
              
              // Cloth Type
              TextFormField(
                controller: _typeController,
                decoration: const InputDecoration(
                  labelText: 'Cloth Type *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter cloth type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Material Type
              TextFormField(
                controller: _materialTypeController,
                decoration: const InputDecoration(
                  labelText: 'Material Type *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.texture),
                  hintText: 'e.g., Cotton, Silk, Polyester, Wool',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter material type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Color
              TextFormField(
                controller: _colorController,
                decoration: const InputDecoration(
                  labelText: 'Color *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.palette),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter color';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Quantity and Value Row
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _quantityController,
                      decoration: const InputDecoration(
                        labelText: 'Quantity (meters) *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.straighten),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter quantity';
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
                      controller: _valueController,
                      decoration: const InputDecoration(
                        labelText: 'Value (₹) *',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.currency_rupee),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter value';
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
              const SizedBox(height: 16),
              
              // Weight
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(
                  labelText: 'Weight (kg) *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor_weight),
                  hintText: 'e.g., 2.5',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter weight';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // Quality and Grade Section
              _buildSectionTitle('Quality & Grade'),
              const SizedBox(height: 16),
              
              // Quality Grade
              DropdownButtonFormField<String>(
                value: _selectedQuality,
                decoration: const InputDecoration(
                  labelText: 'Quality Grade *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.star),
                ),
                items: _qualityGrades
                    .map((grade) => DropdownMenuItem(value: grade, child: Text(grade)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedQuality = value!;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select quality grade';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Material Grade
              DropdownButtonFormField<String>(
                value: _selectedGrade,
                decoration: const InputDecoration(
                  labelText: 'Material Grade *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.grade),
                ),
                items: _materialGrades
                    .map((grade) => DropdownMenuItem(value: grade, child: Text(grade)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedGrade = value!;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select material grade';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              
              // Additional Information Section
              _buildSectionTitle('Additional Information'),
              const SizedBox(height: 16),
              
              // Supplier
              TextFormField(
                controller: _supplierController,
                decoration: const InputDecoration(
                  labelText: 'Supplier *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter supplier';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Storage Location
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Storage Location *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter storage location';
                  }
                  return null;
                },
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
                    'Add Stock',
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

  Widget _buildMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Media (Photos & Videos)'),
        const SizedBox(height: 8),
        Text(
          'Add photos and videos to better document your stock items',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 16),
        
        // Media Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _imagePickerAvailable ? () => _pickImage(ImageSource.camera) : null,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Camera'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _imagePickerAvailable ? const Color(0xFF1565C0) : Colors.grey,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _imagePickerAvailable ? () => _pickImage(ImageSource.gallery) : null,
                icon: const Icon(Icons.photo_library),
                label: const Text('Gallery'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _imagePickerAvailable ? const Color(0xFF1565C0) : Colors.grey,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _imagePickerAvailable ? () => _pickVideo(ImageSource.camera) : null,
                icon: const Icon(Icons.videocam),
                label: const Text('Video'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _imagePickerAvailable ? const Color(0xFF1565C0) : Colors.grey,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
        
        // Show message if image picker is not available
        if (!_imagePickerAvailable) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.warning, color: Colors.orange[700], size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Media capture is not available on this device. You can still add stock information.',
                    style: TextStyle(
                      color: Colors.orange[700],
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        
        // Optional: Skip media button
        if (_imagePickerAvailable && _selectedImages.isEmpty && _selectedVideos.isEmpty) ...[
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('You can add media later by editing the stock item.'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              child: const Text(
                'Skip media (optional)',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
        
        const SizedBox(height: 16),
        
        // Display Selected Images
        if (_selectedImages.isNotEmpty) ...[
          const Text(
            'Selected Photos:',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _selectedImages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _selectedImages[index],
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () => _removeImage(index),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
        
        // Display Selected Videos
        if (_selectedVideos.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text(
            'Selected Videos:',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _selectedVideos.length,
              itemBuilder: (context, index) {
                final isInitialized = index < _videoControllers.length && 
                                    _videoControllers[index].value.isInitialized;
                
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 120,
                          height: 120,
                          child: isInitialized
                              ? AspectRatio(
                                  aspectRatio: _videoControllers[index].value.aspectRatio,
                                  child: VideoPlayer(_videoControllers[index]),
                                )
                              : Container(
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.video_file, size: 40),
                                ),
                        ),
                      ),
                      if (isInitialized)
                        Positioned(
                          bottom: 4,
                          left: 4,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_videoControllers[index].value.isPlaying) {
                                  _videoControllers[index].pause();
                                } else {
                                  _videoControllers[index].play();
                                }
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.7),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _videoControllers[index].value.isPlaying 
                                    ? Icons.pause 
                                    : Icons.play_arrow,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () => _removeVideo(index),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    if (!_imagePickerAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Media capture is not available on this device.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Check and request permissions
      bool hasPermission = await _checkAndRequestPermission(source);
      if (!hasPermission) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Permission denied. Please grant camera/gallery permission in app settings.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
        return;
      }

      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      // Hide loading indicator
      Navigator.pop(context);
      
      if (image != null) {
        setState(() {
          _selectedImages.add(File(image.path));
        });
      }
    } catch (e) {
      // Hide loading indicator
      Navigator.pop(context);
      
      String errorMessage = 'Error picking image';
      if (e.toString().contains('permission')) {
        errorMessage = 'Camera/Gallery permission denied. Please grant permission in app settings.';
      } else if (e.toString().contains('connection')) {
        errorMessage = 'Unable to access camera/gallery. Please try again.';
      } else {
        errorMessage = 'Error picking image: ${e.toString()}';
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  Future<void> _pickVideo(ImageSource source) async {
    if (!_imagePickerAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Media capture is not available on this device.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Check and request permissions
      bool hasPermission = await _checkAndRequestPermission(source);
      if (!hasPermission) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Permission denied. Please grant camera permission in app settings.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 4),
          ),
        );
        return;
      }

      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      final XFile? video = await _videoPicker.pickVideo(
        source: source,
        maxDuration: const Duration(minutes: 5),
      );
      
      // Hide loading indicator
      Navigator.pop(context);
      
      if (video != null) {
        setState(() {
          _selectedVideos.add(File(video.path));
        });
        
        // Initialize video controller
        final controller = VideoPlayerController.file(File(video.path));
        _videoControllers.add(controller);
        
        try {
          await controller.initialize();
          setState(() {});
        } catch (e) {
          // If video initialization fails, remove it from the list
          setState(() {
            _selectedVideos.removeLast();
            _videoControllers.removeLast();
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error initializing video: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Hide loading indicator
      Navigator.pop(context);
      
      String errorMessage = 'Error picking video';
      if (e.toString().contains('permission')) {
        errorMessage = 'Camera permission denied. Please grant permission in app settings.';
      } else if (e.toString().contains('connection')) {
        errorMessage = 'Unable to access camera. Please try again.';
      } else {
        errorMessage = 'Error picking video: ${e.toString()}';
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  Future<bool> _checkAndRequestPermission(ImageSource source) async {
    if (source == ImageSource.camera) {
      // Check camera permission
      PermissionStatus status = await Permission.camera.status;
      if (status.isDenied) {
        status = await Permission.camera.request();
      }
      
      if (status.isPermanentlyDenied) {
        // Show dialog to open app settings
        bool shouldOpenSettings = await _showPermissionDialog(
          'Camera Permission Required',
          'Camera permission is required to take photos and videos. Please enable it in app settings.',
        );
        if (shouldOpenSettings) {
          await openAppSettings();
        }
        return false;
      }
      
      return status.isGranted;
    } else if (source == ImageSource.gallery) {
      // Check storage permission
      PermissionStatus status = await Permission.storage.status;
      if (status.isDenied) {
        status = await Permission.storage.request();
      }
      
      if (status.isPermanentlyDenied) {
        // Show dialog to open app settings
        bool shouldOpenSettings = await _showPermissionDialog(
          'Storage Permission Required',
          'Storage permission is required to access photos from gallery. Please enable it in app settings.',
        );
        if (shouldOpenSettings) {
          await openAppSettings();
        }
        return false;
      }
      
      return status.isGranted;
    }
    return false;
  }

  Future<bool> _showPermissionDialog(String title, String message) async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    ) ?? false;
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  void _removeVideo(int index) {
    if (index < _videoControllers.length) {
      _videoControllers[index].pause();
      _videoControllers[index].dispose();
      _videoControllers.removeAt(index);
    }
    setState(() {
      _selectedVideos.removeAt(index);
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Create new stock item
      final newStock = ClothStock(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: _typeController.text,
        color: _colorController.text,
        quantity: double.parse(_quantityController.text),
        value: double.parse(_valueController.text),
        supplier: _supplierController.text,
        qualityGrade: _selectedQuality,
        storageLocation: _locationController.text,
        purchaseDate: DateTime.now(),
        status: 'Available',
        materialType: _materialTypeController.text,
        materialGrade: _selectedGrade,
        weight: double.parse(_weightController.text),
        mediaUrls: _selectedImages.isNotEmpty || _selectedVideos.isNotEmpty
            ? [
                ..._selectedImages.map((file) => file.path),
                ..._selectedVideos.map((file) => file.path),
              ]
            : null,
      );

      // Add to provider
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      appProvider.addStock(newStock);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Stock added successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back
      Navigator.pop(context);
    }
  }
} 