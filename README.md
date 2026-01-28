# Lama Trend - Smart Textile Business Management System

A comprehensive Flutter demo application showcasing a complete textile business management system with modern UI/UX design.

## 🎯 Overview

Lama Trend is a demonstration application designed to showcase the power and comprehensiveness of a textile business management system. This demo focuses on the Owner's perspective while maintaining the ability to demonstrate other user roles.

## ✨ Features

### 🏠 Dashboard
- **Analytics Overview**: Total stock value, monthly sales, net profit, and active orders
- **Quick Stats**: Cloth lots in stock, products ready, pending orders, and active workers
- **Interactive Charts**: Sales vs Purchase trends and stock levels by type
- **Real-time Data**: Live updates with sample business data

### 👥 People Management
- **Staff Directory**: Complete employee management with search and filtering
- **Role-based Views**: Worker, Seller, Supervisor, and Manager roles
- **Performance Tracking**: Individual performance metrics and analytics
- **Add/Edit Staff**: Comprehensive staff management forms

### 📦 Stock Management
- **Inventory Tracking**: Complete cloth stock management system
- **Stock Analytics**: Value calculations and stock movement history
- **Supplier Management**: Track suppliers and purchase details
- **Quality Control**: Grade-based quality tracking (Premium, A, B, C)

### ⚠️ Wastage Management
- **Wastage Tracking**: Monitor and record production wastage
- **Cost Analysis**: Calculate estimated losses and recovery values
- **Reason Classification**: Categorize wastage by type (Cutting Waste, Defect, etc.)
- **Worker Accountability**: Track wastage by individual workers

### 🎨 User Interface
- **Modern Design**: Material Design 3 with custom theming
- **Responsive Layout**: Works seamlessly on phones and tablets
- **Professional Colors**: Business-grade color scheme
- **Smooth Animations**: Subtle animations for better UX

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.7.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Chrome (for web development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd lama_trend
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For web
   flutter run -d chrome
   
   # For Android
   flutter run -d android
   
   # For iOS
   flutter run -d ios
   ```

## 📱 Application Flow

### 1. Splash Screen
- Beautiful gradient background with Lama Trend branding
- Loading animation with progress indicator
- Auto-navigation to login after 3 seconds

### 2. Login Screen
- Professional login form with validation
- Demo Mode button for easy access
- "Demo App - Use Demo Mode" message for regular login

### 3. User Demo Screen
- Role selection interface with 6 user types:
  - 👑 Owner (Full Access)
  - 🛡️ Admin (System Management)
  - 👷 Staff/Worker (Production)
  - 🛍️ Seller (Sales Management)
  - 📊 Manager (Reports & Analytics)
  - 🔧 Supervisor (Quality Control)

### 4. Owner Dashboard
- **Navigation**: Bottom navigation with 5 main sections
- **Drawer Menu**: Complete module access and settings
- **Analytics Cards**: Key business metrics with trend indicators
- **Interactive Charts**: Sales trends and stock distribution

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                 # Application entry point
├── models/                   # Data models
│   ├── staff.dart           # Staff/Employee model
│   ├── cloth_stock.dart     # Inventory model
│   ├── wastage.dart         # Wastage tracking model
│   └── sales_data.dart      # Sales analytics model
├── providers/               # State management
│   └── app_provider.dart    # Main app state provider
├── screens/                 # UI screens
│   ├── splash_screen.dart   # Loading screen
│   ├── login_screen.dart    # Authentication screen
│   ├── user_demo_screen.dart # Role selection screen
│   └── owner/              # Owner-specific screens
│       ├── dashboard_screen.dart
│       ├── people_management/
│       ├── stock_management/
│       └── wastage_management/
├── styles/                  # Styling
│   └── app_styles.dart     # Centralized styles
└── utils/                   # Utility functions
```

### State Management
- **Provider Pattern**: Centralized state management
- **Sample Data**: Comprehensive demo data for all modules
- **Real-time Updates**: Live data updates across screens

### Dependencies
- `flutter`: Core Flutter framework
- `provider`: State management
- `fl_chart`: Interactive charts and analytics
- `google_fonts`: Custom typography
- `shared_preferences`: Local data persistence
- `intl`: Internationalization support

## 🎨 Design System

### Color Palette
- **Primary**: #1565C0 (Blue)
- **Secondary**: #388E3C (Green)
- **Accent**: #F57C00 (Orange)
- **Background**: #F5F5F5 (Light Gray)

### Typography
- **Font Family**: Inter (Google Fonts)
- **Weights**: Regular, Medium, SemiBold, Bold
- **Responsive**: Scales appropriately across devices

### Components
- **Cards**: Elevated cards with rounded corners
- **Buttons**: Consistent button styling with hover effects
- **Forms**: Clean input fields with validation
- **Charts**: Interactive data visualization

## 📊 Sample Data

The application includes comprehensive sample data:

### Staff Data
- 5 employees with different roles
- Performance metrics and salary information
- Contact details and skills

### Stock Data
- 5 different cloth types (Cotton, Silk, Linen, Polyester, Wool)
- Quantity, value, and supplier information
- Quality grades and storage locations

### Wastage Data
- Multiple wastage entries with different reasons
- Cost calculations and recovery values
- Worker accountability tracking

### Sales Data
- 6 months of sales and purchase data
- Profit calculations and order tracking
- Trend analysis for business insights

## 🔧 Customization

### Adding New Features
1. Create new models in `lib/models/`
2. Add state management in `lib/providers/app_provider.dart`
3. Create UI screens in appropriate directories
4. Update navigation and routing

### Styling Changes
- Modify `lib/styles/app_styles.dart` for global changes
- Use consistent spacing and color variables
- Follow Material Design guidelines

### Data Management
- Update sample data in `AppProvider._initializeSampleData()`
- Add new CRUD operations as needed
- Implement proper validation and error handling

## 🚀 Deployment

### Web Deployment
```bash
flutter build web
# Deploy the build/web directory to your hosting service
```

### Mobile Deployment
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📝 Demo Instructions

1. **Launch the app** and wait for the splash screen
2. **Click "Demo Mode"** on the login screen
3. **Select "Owner"** from the user roles
4. **Explore the dashboard** with analytics and charts
5. **Navigate through modules** using bottom navigation:
   - People Management
   - Stock Management
   - Wastage Management
6. **Try interactive features** like search, filtering, and forms
7. **View sample data** in all modules

## 🤝 Contributing

This is a demo application showcasing textile business management capabilities. For production use, consider:

- Implementing proper authentication
- Adding database integration
- Enhancing security features
- Adding more user roles and permissions
- Implementing real-time data synchronization

## 📄 License

This project is created for demonstration purposes. Feel free to use and modify as needed.

## 📞 Support

For questions or support regarding this demo application, please refer to the documentation or create an issue in the repository.

---

**Lama Trend** - Smart Textile Business Management System Demo
*Empowering textile businesses with comprehensive management solutions*
